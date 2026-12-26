import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scene/scene.dart' hide Material;
import 'package:material_ui/material_ui.dart';

import '../core/feedback_style.dart';
import '../cube/cube.dart';
import '../cube/cube_cubit.dart';
import '../l10n/generated/app_localizations.dart';
import 'cube_look.dart';
import 'cube_stage.dart';
import 'orbit_controller.dart';
import 'turn_player.dart';

/// The interactive 3D cube, driven by the nearest [CubeCubit].
///
/// Dragging a layer turns it, dragging anywhere else orbits the cube, and a
/// double tap brings back the starting angle.
class CubeView extends StatefulWidget {
  const CubeView({
    super.key,
    this.look = CubeLook.glossy,
    this.turnSpeed = 1,
    this.feedback = const FeedbackStyle(),
    this.idleSpin = false,
    this.canTurnLayers = true,
    this.seenFromBelow = false,
    this.hint,
    this.onStickerTap,
  });

  final CubeLook look;

  /// How many times faster than normal queued turns play.
  final double turnSpeed;
  final FeedbackStyle feedback;

  /// Whether the cube slowly spins while nobody touches it.
  final bool idleSpin;

  /// Whether a finger can turn layers. If not, dragging always orbits.
  final bool canTurnLayers;

  /// Whether the bottom shows at first, instead of the top.
  final bool seenFromBelow;

  /// A turn to point out with an arrow.
  final LayerTurn? hint;

  /// Called with the index in [Facelet.all] of a tapped sticker.
  final ValueChanged<int>? onStickerTap;

  @override
  State<CubeView> createState() => _CubeViewState();
}

class _CubeViewState extends State<CubeView> {
  final SceneViewController _view = SceneViewController();
  late final OrbitController _orbit = OrbitController(
    fromBelow: widget.seenFromBelow,
  );

  // Both stay null until the engine is ready, or if the phone can't run it.
  CubeStage? _stage;
  TurnPlayer? _player;
  bool _failed = false;

  Size _size = Size.zero;
  Offset? _pressPosition;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateIdleSpin();
  }

  @override
  void didUpdateWidget(CubeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.look != oldWidget.look) _stage?.look = widget.look;
    _updateIdleSpin();
    _configurePlayer();
    _stage?.hint = widget.hint;
    _view.requestFrame();
  }

  @override
  void dispose() {
    _stage?.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final cubit = context.read<CubeCubit>();
    try {
      final stage = await CubeStage.load(cubit.state.cube, widget.look);
      if (!mounted) return stage.dispose();
      // Settings may have changed while the engine was starting.
      stage
        ..look = widget.look
        ..hint = widget.hint
        ..showCube(cubit.state.cube);
      setState(() {
        _stage = stage;
        _player = TurnPlayer(cubit, stage);
      });
      _configurePlayer();
      _applyOrbit();
    } catch (error, stack) {
      FlutterError.reportError(
        FlutterErrorDetails(exception: error, stack: stack),
      );
      if (mounted) setState(() => _failed = true);
    }
  }

  void _configurePlayer() => _player
    ?..speed = widget.turnSpeed
    ..feedback = widget.feedback;

  void _updateIdleSpin() => _orbit.idleSpin =
      widget.idleSpin && !MediaQuery.disableAnimationsOf(context);

  void _onTick(Duration _, double rawDelta) {
    // The first frame after a pause can report a long gap.
    final delta = min(rawDelta, 1 / 30);
    final orbiting = _orbit.tick(delta);
    if (orbiting) _applyOrbit();
    final turning = _player?.tick(delta) ?? false;
    if (orbiting || turning) _view.requestFrame();
  }

  void _applyOrbit() {
    _stage?.orbit = _orbit.rotation;
    _view.requestFrame();
  }

  // ---- Gestures ----

  /// Radians the cube orbits per pixel of finger travel.
  double get _orbitPerPixel => 3.6 / max(_size.shortestSide, 1);

  void _onPanStart(DragStartDetails details) {
    final player = _player!;
    _orbit.hold();
    player.finishDrag();
    _pressPosition = widget.canTurnLayers && player.canDrag
        ? details.localPosition
        : null;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final player = _player!;
    final press = _pressPosition;
    if (press != null) {
      final travel = details.localPosition - press;
      if (travel.distance < 6) return;
      _pressPosition = null;
      player.startDrag(_stage!.pick(press, travel, _orbit.rotation));
    }

    if (player.isDragging) {
      player.dragTo(details.localPosition);
      _view.requestFrame();
    } else {
      _orbit.rotateBy(details.delta * _orbitPerPixel);
      _applyOrbit();
    }
  }

  void _onPanEnd(DragEndDetails details) =>
      _release(details.velocity.pixelsPerSecond);

  void _onPanCancel() => _release(Offset.zero);

  void _release(Offset velocity) {
    final player = _player!;
    _pressPosition = null;
    _orbit.release(player.isDragging ? Offset.zero : velocity * _orbitPerPixel);
    player.releaseDrag(velocity);
    _view.requestFrame();
  }

  void _onTapUp(TapUpDetails details) {
    final sticker = _stage!.stickerAt(details.localPosition, _orbit.rotation);
    if (sticker != null) widget.onStickerTap!(sticker);
  }

  void _onDoubleTap() {
    _orbit.returnHome();
    _view.requestFrame();
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) {
      return Center(
        child: Text(
          AppLocalizations.of(context).cubeUnavailable,
          textAlign: TextAlign.center,
        ),
      );
    }
    final stage = _stage;
    if (stage == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return BlocListener<CubeCubit, CubeState>(
      listener: (_, state) {
        _player!.onCubeChanged(state);
        _view.requestFrame();
      },
      // Follow the finger almost at once. The default waits for 36 pixels, over
      // half a cubie.
      child: MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(gestureSettings: const DeviceGestureSettings(touchSlop: 4)),
        child: LayoutBuilder(
          builder: (context, constraints) {
            stage.size = _size = constraints.biggest;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              // Pick the layer under the point first touched.
              dragStartBehavior: DragStartBehavior.down,
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              onPanCancel: _onPanCancel,
              onTapUp: widget.onStickerTap == null ? null : _onTapUp,
              // Waiting for a second tap would delay every sticker tap.
              onDoubleTap: widget.onStickerTap == null ? _onDoubleTap : null,
              child: SceneView(
                stage.scene,
                camera: stage.camera,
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
