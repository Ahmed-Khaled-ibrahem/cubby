import 'dart:math';

import 'package:flutter_scene/scene.dart';
import 'package:material_ui/material_ui.dart' show Color;
import 'package:vector_math/vector_math.dart';

import '../cube/cube.dart';
import 'cube_geometry.dart';

const Map<CubeFace, Color> stickerColors = {
  CubeFace.u: Color(0xFFF4F5F7),
  CubeFace.r: Color(0xFFD0142C),
  CubeFace.f: Color(0xFF0B9B4A),
  CubeFace.d: Color(0xFFFFD000),
  CubeFace.l: Color(0xFFFF6A00),
  CubeFace.b: Color(0xFF0B51C5),
};

/// The scene nodes of the cube.
///
/// Nodes stay in fixed slots. A turn rotates a layer's nodes while it plays;
/// when it ends the nodes go back and the stickers are recolored, so rounding
/// errors never build up.
///
/// Create it only after `Scene.initializeStaticResources` has completed.
class CubeModel {
  CubeModel() {
    final bodyGeometry = roundedCube(size: 0.985, radius: 0.1);
    final body = PhysicallyBasedMaterial()
      ..setBaseColor(const Color(0xFF15161A).toRgba())
      ..metallicFactor = 0
      ..roughnessFactor = 0.42;
    final tile = stickerTile(
      size: 0.84,
      cornerRadius: 0.15,
      height: 0.035,
      bevel: 0.028,
    );

    for (var x = -1; x <= 1; x++) {
      for (var y = -1; y <= 1; y++) {
        for (var z = -1; z <= 1; z++) {
          final position = (x, y, z);
          final node = Node(
            localTransform: Matrix4.translation(_vector(position)),
            mesh: Mesh(bodyGeometry, body),
          );
          _slots[position] = node;
          root.add(node);
        }
      }
    }

    for (final facelet in Facelet.all) {
      final normal = _vector(facelet.normal);
      final mesh = Mesh(tile, _materials[CubeFace.u]!);
      _slots[facelet.position]!.add(
        Node(
          localTransform: Matrix4.compose(
            normal * (0.985 / 2 - 0.002),
            _fromUpTo(facelet.normal),
            Vector3.all(1),
          ),
          mesh: mesh,
        ),
      );
      _stickers.add(mesh);
    }
  }

  final Node root = Node(name: 'cube');
  final Map<GridVector, Node> _slots = {};
  final List<Mesh> _stickers = [];

  final Map<CubeFace, PhysicallyBasedMaterial> _materials = {
    for (final MapEntry(key: face, value: color) in stickerColors.entries)
      face: PhysicallyBasedMaterial()
        ..setBaseColor(color.toRgba())
        ..metallicFactor = 0
        ..roughnessFactor = 0.24,
  };

  void showStickers(Cube cube) {
    for (final (i, mesh) in _stickers.indexed) {
      mesh.primitives.first.material = _materials[cube.stickers[i]]!;
    }
  }

  /// Shows one layer turned by [angle] radians.
  void turnLayer(int axis, int layer, double angle) {
    final rotation = Matrix4.identity()
      ..rotate(Vector3.zero()..[axis] = 1, angle);
    for (final MapEntry(key: position, value: node) in _slots.entries) {
      if (position[axis] != layer) continue;
      node.localTransform =
          rotation * Matrix4.translation(_vector(position)) as Matrix4;
    }
  }

  static Vector3 _vector(GridVector v) =>
      Vector3(v.$1.toDouble(), v.$2.toDouble(), v.$3.toDouble());

  static Quaternion _fromUpTo(GridVector normal) => switch (normal) {
    (0, 1, 0) => Quaternion.identity(),
    (0, -1, 0) => Quaternion.axisAngle(Vector3(1, 0, 0), pi),
    (1, 0, 0) => Quaternion.axisAngle(Vector3(0, 0, 1), -pi / 2),
    (-1, 0, 0) => Quaternion.axisAngle(Vector3(0, 0, 1), pi / 2),
    (0, 0, 1) => Quaternion.axisAngle(Vector3(1, 0, 0), pi / 2),
    _ => Quaternion.axisAngle(Vector3(1, 0, 0), -pi / 2),
  };
}
