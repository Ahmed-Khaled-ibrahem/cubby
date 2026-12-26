import 'dart:math';
import 'dart:ui';

import 'package:flutter_scene/scene.dart';
import 'package:vector_math/vector_math.dart' as vm;

import '../cube/cube.dart';
import 'cube_look.dart';
import 'cube_model.dart';
import 'layer_drag.dart';
import 'layer_picker.dart';
import 'turn_arrow.dart';

/// Everything that is drawn: the cube, its lighting and the camera.
class CubeStage {
  CubeStage._(this._cube, CubeLook look) : _model = CubeModel(look) {
    _model.showStickers(_cube);
    _pivot
      ..add(_model.root)
      ..add(_arrow.node);
    scene
      ..add(_pivot)
      ..environmentIntensity = 0.9
      ..directionalLight = DirectionalLight(
        direction: vm.Vector3(-0.45, -0.9, -0.8),
        intensity: 2.2,
        castsShadow: true,
        shadowMaxDistance: 30,
        shadowCascadeCount: 1,
      );
  }

  /// Fails when the phone can't run the 3D engine.
  static Future<CubeStage> load(Cube cube, CubeLook look) async {
    await Scene.initializeStaticResources();
    return CubeStage._(cube, look);
  }

  final Scene scene = Scene();
  final PerspectiveCamera camera = PerspectiveCamera(
    fovRadiansY: 32 * vm.degrees2Radians,
  );

  /// Carries the viewing angle for the cube and the arrow around it.
  final Node _pivot = Node(name: 'pivot');
  final TurnArrow _arrow = TurnArrow();
  CubeModel _model;
  Cube _cube;
  Size _size = Size.zero;

  void dispose() => scene.dispose();

  set look(CubeLook look) {
    _pivot.remove(_model.root);
    _model = CubeModel(look)..showStickers(_cube);
    _pivot.add(_model.root);
  }

  set orbit(vm.Matrix4 value) => _pivot.localTransform = value;

  /// The turn that an arrow points out, if any.
  set hint(LayerTurn? turn) => _arrow.show(turn);

  /// Keeps the whole cube visible whatever the shape of the view.
  set size(Size value) {
    _size = value;
    final aspect = value.width / max(value.height, 1);
    camera.position = vm.Vector3(0, 0, 11 / min(aspect, 1));
  }

  void showCube(Cube cube) {
    _cube = cube;
    _model.showStickers(cube);
  }

  void turnLayer(int axis, int? layer, double angle) =>
      _model.turnLayer(axis, layer, angle);

  /// The index of the sticker at [position], or null beside the cube.
  int? stickerAt(Offset position, vm.Matrix4 orbit) => hitCube(
    position: position,
    camera: camera,
    viewSize: _size.toSize2D(),
    orbit: orbit,
  )?.facelet;

  /// See [pickLayer].
  LayerDrag? pick(Offset press, Offset travel, vm.Matrix4 orbit) => pickLayer(
    press: press,
    travel: travel,
    camera: camera,
    viewSize: _size.toSize2D(),
    orbit: orbit,
  );
}
