import '../cube.dart';
import 'held_cube.dart';

/// The stages of solving a cube layer by layer, in order. The cube is held with
/// white at the bottom.
enum LessonStage {
  whiteCross,
  whiteCorners,
  middleEdges,
  yellowCross,
  yellowEdges,
  yellowCorners,
  finish;

  /// Whether [cube] has this stage and all earlier ones done, however it is
  /// held.
  bool isDoneOn(Cube cube) {
    final held = cube.heldWhiteDown;
    return values.take(index + 1).every((stage) => stage._isMetBy(held));
  }

  bool _isMetBy(Cube cube) {
    const top = CubeFace.u;
    const bottom = CubeFace.d;
    bool everySide(bool Function(CubeFace side, CubeFace right) test) =>
        [for (var i = 0; i < 4; i++) test(sideAt(i), sideAt(i + 1))]
            .every((isMet) => isMet);

    return switch (this) {
      whiteCross => everySide((side, _) => cube.isSolvedAt([bottom, side])),
      whiteCorners => everySide(
        (side, right) => cube.isSolvedAt([bottom, side, right]),
      ),
      middleEdges => everySide((side, right) => cube.isSolvedAt([side, right])),
      yellowCross => everySide(
        (side, _) => cube.colorOn(top, [side]) == cube.centerOf(top),
      ),
      yellowEdges => everySide((side, _) => cube.isSolvedAt([top, side])),
      yellowCorners => everySide(
        (side, right) => cube.isPlacedAt([top, side, right]),
      ),
      finish => cube.isSolved,
    };
  }

  /// What the cube looks like after this stage. Stickers that don't matter yet
  /// are unknown.
  Cube get goal {
    final solved = Cube.solved.heldWhiteDown;
    return Cube([
      for (final (i, facelet) in Facelet.all.indexed)
        _matters(facelet) ? solved.stickers[i] : null,
    ]);
  }

  bool _matters(Facelet facelet) {
    final (x, y, z) = facelet.position;
    final isCorner = x != 0 && y != 0 && z != 0;
    final isCenter = x.abs() + y.abs() + z.abs() == 1;
    if (isCenter) return true;
    if (y == -1) return !isCorner || index >= whiteCorners.index;
    if (y == 0) return index >= middleEdges.index;
    if (isCorner) return index >= yellowCorners.index;
    final isOnTop = facelet.normal == (0, 1, 0);
    return index >= (isOnTop ? yellowCross : yellowEdges).index;
  }
}
