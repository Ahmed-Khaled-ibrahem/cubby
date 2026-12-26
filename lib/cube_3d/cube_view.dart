import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scene/scene.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vector_math/vector_math.dart' as vm;

import '../cube/cube.dart';
import '../cube/cube_cubit.dart';
import 'cube_model.dart';
import 'layer_drag.dart';
import 'layer_picker.dart';
import 'orbit_controller.dart';

/// The interactive 3D cube, driven by the nearest [CubeCubit].
///
/// Dragging a layer turns it, dragging anywhere else orbits the cube, and a
/// double tap brings back the starting angle.
class CubeView extends StatefulWidget {
  const CubeView({super.key});

  @override
  State<CubeView> createState() => _CubeViewState();
}

class _CubeViewState extends State<CubeView> {
  static const _secondsPerQuarter = 0.28;
  static const _secondsPerScrambleQuarter = 0.085;

  final SceneViewController _view = SceneViewController();
  final PerspectiveCamera _camera = PerspectiveCamera(
    fovRadiansY: 32 * vm.degrees2Radians,
    position: vm.Vector3(0, 0, 11),
  );
  late final CubeCubit _cubit = context.read<CubeCubit>();

  // Both stay null until the engine is ready, or if the phone can't run it.
  Scene? _scene;
  CubeModel? _model;
  Object? _error;
  Size _size = Size.zero;

  final OrbitController _orbit = OrbitController();
  Offset? _pressPosition;
  LayerDrag? _drag;
  double _queuedTurnTime = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _scene?.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      await Scene.initializeStaticResources();
      if (!mounted) return;
      final model = CubeModel()..showStickers(_cubit.state.cube);
      final scene = Scene()
        ..add(model.root)
        ..environmentIntensity = 0.9
        ..directionalLight = DirectionalLight(
          direction: vm.Vector3(-0.45, -0.9, -0.8),
          intensity: 2.2,
          castsShadow: true,
          shadowMaxDistance: 20,
          shadowCascadeCount: 1,
        );
      setState(() {
        _scene = scene;
        _model = model;
      });
      _applyOrbit();
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(exception: error, stack: stack),
      );
      if (mounted) setState(() => _error = error);
    }
  }

  // ---- Animation ----

  void _onTick(Duration _, double rawDelta) {
    // The first frame after a pause can report a long gap.
    final delta = min(rawDelta, 1 / 30);
    final orbiting = _orbit.tick(delta);
    if (orbiting) _applyOrbit();
    final turning = _tickTurn(delta);
    if (orbiting || turning) _view.requestFrame();
  }

  bool _tickTurn(double delta) {
    final model = _model;
    if (model == null) return false;

    final drag = _drag;
    if (drag != null) {
      if (!drag.released) return false;
      if (drag.settle(delta)) {
        _finishDrag();
      } else {
        model.turnLayer(drag.axis, drag.layer, drag.angle);
      }
      return true;
    }

    final queue = _cubit.state.queue;
    if (queue.isEmpty) return false;
    final QueuedTurn(:turn, :kind) = queue.first;
    final duration =
        (kind == TurnKind.scramble
            ? _secondsPerScrambleQuarter
            : _secondsPerQuarter) *
        sqrt(turn.quarters.abs());
    _queuedTurnTime += delta;
    final progress = min(_queuedTurnTime / duration, 1.0);
    if (progress < 1) {
      final eased = Curves.easeInOutCubic.transform(progress);
      model.turnLayer(turn.axis, turn.layer, eased * turn.quarters * pi / 2);
    } else {
      _queuedTurnTime = 0;
      model.turnLayer(turn.axis, turn.layer, 0);
      _cubit.completeTurn();
      model.showStickers(_cubit.state.cube);
      if (kind != TurnKind.scramble) HapticFeedback.lightImpact();
    }
    return true;
  }

  void _finishDrag() {
    final drag = _drag!;
    _drag = null;
    _model!.turnLayer(drag.axis, drag.layer, 0);
    if (drag.targetQuarters % 4 == 0) return;
    _cubit.commitDraggedTurn(
      LayerTurn(drag.axis, drag.layer, drag.targetQuarters),
    );
    _model!.showStickers(_cubit.state.cube);
    HapticFeedback.lightImpact();
  }

  void _onCubeChanged(CubeState state) {
    // A reset can cut a turn short, so put every layer back in place.
    if (state.queue.isEmpty && _drag == null) {
      _queuedTurnTime = 0;
      for (var layer = -1; layer <= 1; layer++) {
        _model?.turnLayer(0, layer, 0);
      }
    }
    _model?.showStickers(state.cube);
    _view.requestFrame();
  }

  // ---- Gestures ----

  void _applyOrbit() {
    _model?.root.localTransform = _orbit.rotation;
    _view.requestFrame();
  }

  /// Radians the cube orbits per pixel of finger travel.
  double get _orbitPerPixel => 3.6 / max(_size.shortestSide, 1);

  void _onPanStart(DragStartDetails details) {
    _orbit.stop();
    if (_drag != null) _finishDrag();
    _pressPosition = _cubit.state.isBusy ? null : details.localPosition;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final press = _pressPosition;
    if (press != null) {
      final travel = details.localPosition - press;
      if (travel.distance < 6) return;
      _pressPosition = null;
      _drag = pickLayer(
        press: press,
        travel: travel,
        camera: _camera,
        viewSize: _size.toSize2D(),
        orbit: _orbit.rotation,
      );
    }

    final drag = _drag;
    if (drag != null && !drag.released) {
      drag.moveTo(details.localPosition);
      _model?.turnLayer(drag.axis, drag.layer, drag.angle);
      _view.requestFrame();
      return;
    }

    _orbit.rotateBy(details.delta * _orbitPerPixel);
    _applyOrbit();
  }

  void _onPanEnd(DragEndDetails details) {
    _pressPosition = null;
    final velocity = details.velocity.pixelsPerSecond;
    final drag = _drag;
    if (drag != null) {
      drag.release(velocity);
    } else {
      _orbit.fling(velocity * _orbitPerPixel);
    }
    _view.requestFrame();
  }

  void _onPanCancel() {
    _pressPosition = null;
    _drag?.release(Offset.zero);
    _view.requestFrame();
  }

  void _onDoubleTap() {
    _orbit.returnHome();
    _view.requestFrame();
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return const Center(child: Icon(Icons.error_outline, size: 48));
    }
    final scene = _scene;
    if (scene == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return BlocListener<CubeCubit, CubeState>(
      listener: (_, state) => _onCubeChanged(state),
      // Follow the finger almost at once. The default waits for 36 pixels, over
      // half a cubie.
      child: MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(gestureSettings: const DeviceGestureSettings(touchSlop: 4)),
        child: LayoutBuilder(
          builder: (context, constraints) {
            _size = constraints.biggest;
            // Keep the whole cube visible whatever the shape of the view.
            final aspect = _size.width / max(_size.height, 1);
            _camera.position = vm.Vector3(0, 0, 11 / min(aspect, 1));
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              // Pick the layer under the point first touched.
              dragStartBehavior: DragStartBehavior.down,
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              onPanCancel: _onPanCancel,
              onDoubleTap: _onDoubleTap,
              child: SceneView(
                scene,
                camera: _camera,
                controller: _view,
                renderMode: SceneRenderMode.onDemand,
                settleFrames: 3,
                onTick: _onTick,
              ),
            );
          },
        ),
      ),
    );
  }
}
