import '../../cube/cube.dart';
import '../../cube/scan/lab_color.dart';

/// Typical sticker colors, for sides that haven't been scanned yet.
final _typicalColors = {
  CubeFace.u: LabColor.fromRgb(225, 228, 225),
  CubeFace.r: LabColor.fromRgb(185, 30, 45),
  CubeFace.f: LabColor.fromRgb(20, 145, 75),
  CubeFace.d: LabColor.fromRgb(225, 205, 40),
  CubeFace.l: LabColor.fromRgb(235, 95, 30),
  CubeFace.b: LabColor.fromRgb(20, 70, 165),
};

/// How far the same middle can drift between two pictures. Kept small, because
/// in warm light a dark blue gets close to green.
const _sameMiddle = 6;

/// Lighting shifts hues, but not further than this.
const _sameHue = 55;

/// Colors weaker than this look gray.
const _grayChroma = 8;

/// The side that [middle] clearly belongs to instead of [expected], if any.
///
/// Cubes and lighting differ too much to insist on an exact color. So this
/// only objects if the middle matches one of the [scanned] sides, is far closer
/// to another side's typical color, or has the wrong hue.
CubeFace? otherSide(
  LabColor middle, {
  required CubeFace expected,
  required Map<CubeFace, LabColor> scanned,
}) {
  for (final MapEntry(key: face, value: color) in scanned.entries) {
    if (face != expected && middle.distanceTo(color) < _sameMiddle) return face;
  }
  double distance(CubeFace face) => middle.distanceTo(_typicalColors[face]!);
  final nearest = CubeFace.values
      .where((face) => face != expected)
      .reduce((a, b) => distance(a) <= distance(b) ? a : b);

  // White has no hue of its own.
  final hasRightHue =
      expected == CubeFace.u ||
      middle.chroma > _grayChroma &&
          middle.hueDifferenceTo(_typicalColors[expected]!) < _sameHue;
  if (!hasRightHue) return nearest;

  // Weak light makes every color look closer to white, and scanned sides have
  // been compared already.
  final isComparable = nearest != CubeFace.u && !scanned.containsKey(nearest);
  return isComparable && distance(nearest) * 2 < distance(expected)
      ? nearest
      : null;
}
