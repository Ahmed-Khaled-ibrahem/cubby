import '../../cube/cube.dart';
import '../../cube/scan/lab_color.dart';

/// Typical sticker colors in a photo. Only used to notice a wrong side: the
/// cube itself is read by comparing its stickers with each other.
final _typicalColors = {
  CubeFace.u: LabColor.fromRgb(225, 228, 225),
  CubeFace.r: LabColor.fromRgb(185, 30, 45),
  CubeFace.f: LabColor.fromRgb(20, 145, 75),
  CubeFace.d: LabColor.fromRgb(225, 205, 40),
  CubeFace.l: LabColor.fromRgb(235, 95, 30),
  CubeFace.b: LabColor.fromRgb(20, 70, 165),
};

/// The color that [sample] is clearly closer to than to [expected], if any.
CubeFace? otherColor(LabColor sample, CubeFace expected) {
  double distance(CubeFace color) => sample.distanceTo(_typicalColors[color]!);
  final nearest = CubeFace.values.reduce(
    (a, b) => distance(a) <= distance(b) ? a : b,
  );
  // Warm light and logos shift colors, so leave some room for doubt.
  return distance(nearest) * 1.6 < distance(expected) ? nearest : null;
}
