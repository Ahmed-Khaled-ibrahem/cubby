import 'dart:math';
import 'dart:ui' show Color;

import 'package:flutter_scene/scene.dart';
import 'package:vector_math/vector_math.dart';

import '../cube/cube.dart';

/// Arrows curving around a layer, showing which way to turn it.
///
/// They run outside the cube, so one can be seen whichever side the layer is
/// on.
class TurnArrow {
  TurnArrow() {
    final material = UnlitMaterial()
      ..setBaseColor(const Color(0xFF12B5E5).toRgba());
    node
      ..mesh = Mesh(turnArrowGeometry().build(), material)
      ..shadowCastingMode = ShadowCastingMode.off
      ..visible = false;
  }

  final Node node = Node(name: 'turn arrow');

  void show(LayerTurn? turn) {
    node.visible = turn != null;
    if (turn == null) return;
    // The geometry circles +Y in the direction of a positive turn.
    final toAxis = switch (turn.axis) {
      0 => Matrix4.rotationZ(-pi / 2),
      1 => Matrix4.identity(),
      _ => Matrix4.rotationX(pi / 2),
    };
    final offset = Vector3.zero()..[turn.axis] = (turn.layer ?? 0).toDouble();
    node.localTransform =
        Matrix4.translation(offset) *
                toAxis *
                Matrix4.rotationX(turn.quarters < 0 ? pi : 0)
            as Matrix4;
  }
}

/// Two opposite arrows around the Y axis, pointing the way a positive turn
/// goes.
GeometryBuilder turnArrowGeometry() {
  const radius = 2.45;
  const thickness = 0.06;
  const headThickness = 0.17;
  const sweep = 125 * pi / 180;
  const headSweep = 13 * pi / 180;
  const shaftSegments = 28;

  // The arrow's thickness at each angle, from tail to tip.
  final profile = [
    (0.0, 0.001),
    for (var i = 0; i <= shaftSegments; i++)
      ((sweep - headSweep) * i / shaftSegments, thickness),
    (sweep - headSweep, headThickness),
    (sweep, 0.001),
  ];

  final builder = GeometryBuilder(deduplicate: false);
  for (final start in const [0.0, pi]) {
    _addTube(builder, [
      for (final (angle, thickness) in profile) (start + angle, thickness),
    ], radius);
  }
  return builder;
}

/// Adds a tube that circles the Y axis at [radius], with a varying thickness.
void _addTube(
  GeometryBuilder builder,
  List<(double angle, double thickness)> profile,
  double radius,
) {
  const sides = 10;
  Vector3 outward(double angle, double side) =>
      Vector3(cos(angle), 0, -sin(angle)) * cos(side) +
      Vector3(0, sin(side), 0);

  final rings = [
    for (final (angle, thickness) in profile)
      [
        for (var i = 0; i < sides; i++)
          builder.addVertex(
            outward(angle, 0) * radius +
                outward(angle, 2 * pi * i / sides) * thickness,
          ),
      ],
  ];
  for (var r = 0; r < rings.length - 1; r++) {
    // A step in thickness at one angle is a flat ring facing the tail.
    final (angle, _) = profile[r];
    final isStep = profile[r + 1].$1 == angle;
    final backward = Vector3(sin(angle), 0, cos(angle));
    for (var i = 0; i < sides; i++) {
      final next = (i + 1) % sides;
      builder.addQuad(
        rings[r][i],
        rings[r][next],
        rings[r + 1][next],
        rings[r + 1][i],
        outwardHint: isStep
            ? backward
            : outward(angle, 2 * pi * (i + 0.5) / sides),
      );
    }
  }
}
