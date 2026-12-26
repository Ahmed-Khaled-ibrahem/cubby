import 'dart:math';
import 'dart:ui' show Offset;

import 'package:flutter_scene/scene.dart';
import 'package:vector_math/vector_math.dart';

import '../cube/cube.dart';
import 'layer_drag.dart';

/// Half the width of the cube, which is three cubies wide.
const _half = 1.5;

/// Where a finger touches the cube, in the cube's own coordinates.
class CubeHit {
  const CubeHit(this.point, this.faceAxis);

  final Vector3 point;

  /// The axis that the touched face looks along.
  final int faceAxis;

  int get faceSide => point[faceAxis].sign.toInt();

  /// The layer, from -1 to 1, that was touched along [axis].
  int layerAlong(int axis) => (point[axis] + _half).floor().clamp(0, 2) - 1;

  /// The index in [Facelet.all] of the touched sticker.
  int get facelet {
    int normalAlong(int axis) => axis == faceAxis ? faceSide : 0;
    return Facelet.indexAt(
      (layerAlong(0), layerAlong(1), layerAlong(2)),
      (normalAlong(0), normalAlong(1), normalAlong(2)),
    );
  }
}

/// Finds where the cube is touched at [position], or null when it is missed.
CubeHit? hitCube({
  required Offset position,
  required Camera camera,
  required Size2D viewSize,
  required Matrix4 orbit,
}) {
  final ray = camera.screenPointToRay(
    Vector2(position.dx, position.dy),
    viewSize,
  );
  final toCube = orbit.transposed();
  final origin = toCube.transformed3(ray.origin);
  final direction = toCube.transformed3(ray.direction);

  // Where the ray enters the cube.
  var enter = double.negativeInfinity;
  var exit = double.infinity;
  var faceAxis = 0;
  for (var axis = 0; axis < 3; axis++) {
    if (direction[axis].abs() < 1e-9) {
      if (origin[axis].abs() > _half) return null;
      continue;
    }
    final a = (-_half - origin[axis]) / direction[axis];
    final b = (_half - origin[axis]) / direction[axis];
    if (min(a, b) > enter) {
      enter = min(a, b);
      faceAxis = axis;
    }
    exit = min(exit, max(a, b));
  }
  if (enter > exit || enter < 0) return null;
  return CubeHit(origin + direction * enter, faceAxis);
}

/// Finds the layer that a finger pressing at [press] and moving by [travel]
/// wants to turn, or null when the press missed the cube.
LayerDrag? pickLayer({
  required Offset press,
  required Offset travel,
  required Camera camera,
  required Size2D viewSize,
  required Matrix4 orbit,
}) {
  final hit = hitCube(
    position: press,
    camera: camera,
    viewSize: viewSize,
    orbit: orbit,
  );
  if (hit == null) return null;
  final CubeHit(:point, :faceAxis) = hit;
  final normal = Vector3.zero()..[faceAxis] = hit.faceSide.toDouble();

  Offset? project(Vector3 cubePoint) {
    final screen = camera.worldToScreen(
      orbit.transformed3(cubePoint),
      viewSize,
    );
    return screen == null ? null : Offset(screen.x, screen.y);
  }

  final start = project(point);
  if (start == null) return null;

  LayerDrag? best;
  var bestMatch = 0.0;
  for (final tangentAxis in [(faceAxis + 1) % 3, (faceAxis + 2) % 3]) {
    final tangent = Vector3.zero()..[tangentAxis] = 1;
    final end = project(point + tangent);
    if (end == null) continue;
    final onScreen = end - start;
    if (onScreen.distance < 1) continue;
    final unit = onScreen / onScreen.distance;
    final match = (travel.dx * unit.dx + travel.dy * unit.dy).abs();
    if (match <= bestMatch) continue;
    bestMatch = match;

    final turnAxis = 3 - faceAxis - tangentAxis;
    // A face seen at a sharp angle would otherwise turn far too fast.
    final pixelsPerUnit = max(onScreen.distance, viewSize.height / 14);
    best = LayerDrag(
      axis: turnAxis,
      layer: hit.layerAlong(turnAxis),
      origin: press + travel,
      radiansPerPixel:
          unit * (normal.cross(tangent)[turnAxis] / (pixelsPerUnit * _half)),
    );
  }
  return best;
}
