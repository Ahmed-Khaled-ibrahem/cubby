import 'dart:math';
import 'dart:ui' show Offset;

import 'package:flutter_scene/scene.dart';
import 'package:vector_math/vector_math.dart';

import 'layer_drag.dart';

/// Finds the layer that a finger pressing at [press] and moving by [travel]
/// wants to turn, or null when the press missed the cube.
LayerDrag? pickLayer({
  required Offset press,
  required Offset travel,
  required Camera camera,
  required Size2D viewSize,
  required Matrix4 orbit,
}) {
  const half = 1.5;
  final ray = camera.screenPointToRay(Vector2(press.dx, press.dy), viewSize);
  final toCube = orbit.transposed();
  final origin = toCube.transformed3(ray.origin);
  final direction = toCube.transformed3(ray.direction);

  // Where the ray enters the cube.
  var enter = double.negativeInfinity;
  var exit = double.infinity;
  var faceAxis = 0;
  for (var axis = 0; axis < 3; axis++) {
    if (direction[axis].abs() < 1e-9) {
      if (origin[axis].abs() > half) return null;
      continue;
    }
    final a = (-half - origin[axis]) / direction[axis];
    final b = (half - origin[axis]) / direction[axis];
    if (min(a, b) > enter) {
      enter = min(a, b);
      faceAxis = axis;
    }
    exit = min(exit, max(a, b));
  }
  if (enter > exit || enter < 0) return null;
  final hit = origin + direction * enter;
  final normal = Vector3.zero()..[faceAxis] = hit[faceAxis].sign;

  Offset? project(Vector3 point) {
    final screen = camera.worldToScreen(orbit.transformed3(point), viewSize);
    return screen == null ? null : Offset(screen.x, screen.y);
  }

  final start = project(hit);
  if (start == null) return null;

  LayerDrag? best;
  var bestMatch = 0.0;
  for (final tangentAxis in [(faceAxis + 1) % 3, (faceAxis + 2) % 3]) {
    final tangent = Vector3.zero()..[tangentAxis] = 1;
    final end = project(hit + tangent);
    if (end == null) continue;
    final onScreen = end - start;
    if (onScreen.distance < 1) continue;
    final unit = onScreen / onScreen.distance;
    final match = (travel.dx * unit.dx + travel.dy * unit.dy).abs();
    if (match <= bestMatch) continue;
    bestMatch = match;

    final turnAxis = 3 - faceAxis - tangentAxis;
    final layer = (hit[turnAxis] + half).floor().clamp(0, 2) - 1;
    // A face seen at a sharp angle would otherwise turn far too fast.
    final pixelsPerUnit = max(onScreen.distance, viewSize.height / 14);
    best = LayerDrag(
      axis: turnAxis,
      layer: layer,
      origin: press + travel,
      radiansPerPixel:
          unit * (normal.cross(tangent)[turnAxis] / (pixelsPerUnit * half)),
    );
  }
  return best;
}
