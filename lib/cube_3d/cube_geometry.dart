import 'dart:math';

import 'package:flutter_scene/scene.dart';
import 'package:vector_math/vector_math.dart';

/// A cube with rounded edges and corners, centered on the origin.
MeshGeometry roundedCube({
  required double size,
  required double radius,
  int segments = 5,
}) {
  final half = size / 2;
  final inner = half - radius;
  // Spaced so that the rounded part is divided into equal angles.
  final samples = [
    for (var i = 0; i <= segments; i++)
      -inner - radius * tan(pi / 4 * (1 - i / segments)),
    for (var i = 0; i <= segments; i++)
      inner + radius * tan(pi / 4 * i / segments),
  ];

  final builder = GeometryBuilder();
  for (var axis = 0; axis < 3; axis++) {
    for (final sign in const [-1.0, 1.0]) {
      final outward = Vector3.zero()..[axis] = sign;
      final grid = [
        for (final v in samples)
          [
            for (final u in samples)
              () {
                final onBox = Vector3.zero()
                  ..[axis] = sign * half
                  ..[(axis + 1) % 3] = u
                  ..[(axis + 2) % 3] = v;
                final core = Vector3(
                  onBox.x.clamp(-inner, inner),
                  onBox.y.clamp(-inner, inner),
                  onBox.z.clamp(-inner, inner),
                );
                final normal = (onBox - core)..normalize();
                builder.normal(normal);
                return builder.addVertex(core + normal * radius);
              }(),
          ],
      ];
      for (var v = 0; v < samples.length - 1; v++) {
        for (var u = 0; u < samples.length - 1; u++) {
          builder.addQuad(
            grid[v][u],
            grid[v][u + 1],
            grid[v + 1][u + 1],
            grid[v + 1][u],
            outwardHint: outward,
          );
        }
      }
    }
  }
  return builder.build();
}

/// A tile with rounded corners and a soft top edge. It lies on the XZ plane
/// and faces +Y.
MeshGeometry stickerTile({
  required double size,
  required double cornerRadius,
  required double height,
  required double bevel,
  int cornerSegments = 8,
  int bevelSegments = 4,
}) {
  final inner = size / 2 - cornerRadius;
  // Corner centers with the direction the tile's outline has there.
  final outline = [
    for (var corner = 0; corner < 4; corner++)
      for (var i = 0; i <= cornerSegments; i++)
        () {
          final angle = pi / 2 * (corner + i / cornerSegments);
          final middle = pi / 2 * corner + pi / 4;
          return (
            center: Vector3(
              inner * cos(middle).sign,
              0,
              inner * sin(middle).sign,
            ),
            out: Vector3(cos(angle), 0, sin(angle)),
          );
        }(),
  ];

  final builder = GeometryBuilder(deduplicate: false);
  List<int> ring(double inset, double y, double tilt) => [
    for (final point in outline)
      () {
        builder.normal(point.out * cos(tilt) + Vector3(0, sin(tilt), 0));
        return builder.addVertex(
          point.center + point.out * (cornerRadius - inset) + Vector3(0, y, 0),
        );
      }(),
  ];

  final rings = [
    ring(0, 0, 0),
    for (var i = 0; i <= bevelSegments; i++)
      () {
        final tilt = pi / 2 * i / bevelSegments;
        return ring(
          bevel * (1 - cos(tilt)),
          height - bevel + bevel * sin(tilt),
          tilt,
        );
      }(),
  ];

  final count = outline.length;
  for (var r = 0; r < rings.length - 1; r++) {
    for (var i = 0; i < count; i++) {
      final next = (i + 1) % count;
      builder.addQuad(
        rings[r][i],
        rings[r][next],
        rings[r + 1][next],
        rings[r + 1][i],
        outwardHint: outline[i].out + outline[next].out + Vector3(0, 0.01, 0),
      );
    }
  }

  final up = Vector3(0, 1, 0);
  builder.normal(up);
  final center = builder.addVertex(Vector3(0, height, 0));
  for (var i = 0; i < count; i++) {
    builder.addTriangle(
      center,
      rings.last[i],
      rings.last[(i + 1) % count],
      outwardHint: up,
    );
  }
  return builder.build();
}
