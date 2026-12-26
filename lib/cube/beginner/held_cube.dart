import '../cube.dart';

/// The four sides around the cube, each followed by the one to its right.
const aroundSides = [CubeFace.f, CubeFace.r, CubeFace.b, CubeFace.l];

CubeFace sideAt(int index) => aroundSides[index % 4];

/// Looks at a cube by position, the way it is held right now.
///
/// Here a [CubeFace] can mean two things: a place, such as the top, or a color,
/// named after its place on a solved cube with white on top.
extension HeldCube on Cube {
  static const _normals = {
    CubeFace.u: (0, 1, 0),
    CubeFace.d: (0, -1, 0),
    CubeFace.r: (1, 0, 0),
    CubeFace.l: (-1, 0, 0),
    CubeFace.f: (0, 0, 1),
    CubeFace.b: (0, 0, -1),
  };

  CubeFace centerOf(CubeFace side) => stickers[Facelet.firstOf(side) + 4]!;

  /// The color that the piece between [side] and one or two [others] shows on
  /// [side].
  CubeFace? colorOn(CubeFace side, List<CubeFace> others) {
    var (x, y, z) = _normals[side]!;
    for (final other in others) {
      final (dx, dy, dz) = _normals[other]!;
      (x, y, z) = (x + dx, y + dy, z + dz);
    }
    return stickers[Facelet.indexAt((x, y, z), _normals[side]!)];
  }

  /// The colors of the piece between [sides], in the same order.
  List<CubeFace?> piece(List<CubeFace> sides) => [
    for (final side in sides)
      colorOn(side, [
        for (final other in sides)
          if (other != side) other,
      ]),
  ];

  /// Whether the piece between [sides] matches their centers.
  bool isSolvedAt(List<CubeFace> sides) {
    final colors = piece(sides);
    for (final (i, side) in sides.indexed) {
      if (colors[i] != centerOf(side)) return false;
    }
    return true;
  }

  /// Whether the piece between [sides] belongs there, even if it is twisted.
  bool isPlacedAt(List<CubeFace> sides) {
    final colors = piece(sides);
    return sides.every((side) => colors.contains(centerOf(side)));
  }

  /// Turns the whole cube so that the white center is at the bottom.
  LayerTurn? get turnToWhiteDown {
    final side = CubeFace.values.firstWhere((s) => centerOf(s) == CubeFace.u);
    final notation = switch (side) {
      CubeFace.d => null,
      CubeFace.u => 'z2',
      CubeFace.f => "x'",
      CubeFace.b => 'x',
      CubeFace.r => 'z',
      CubeFace.l => "z'",
    };
    return notation == null ? null : LayerTurn.parse(notation);
  }

  Cube get heldWhiteDown {
    final turn = turnToWhiteDown;
    return turn == null ? this : turned(turn);
  }
}
