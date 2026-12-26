import '../cube.dart';
import '../solver/cube_problem.dart';
import '../solver/fast_solver.dart';

/// Repairs a scanned cube whose sides were photographed the wrong way up.
///
/// If the cube can't exist as it is, tries every way of rotating its sides and
/// returns a possible cube that rotates the fewest. Returns [cube] unchanged
/// if there is none, which means that some colors were misread.
Cube straightenFaces(Cube cube) {
  if (_isPossible(cube)) return cube;
  final faces = [
    for (final face in CubeFace.values) _rotations(cube, Facelet.firstOf(face)),
  ];
  Cube? best;
  var fewest = faces.length + 1;
  for (var code = 1; code < 4096; code++) {
    // Two bits per side: how many quarters it is rotated.
    final quarters = [for (var f = 0; f < 6; f++) (code >> (2 * f)) & 3];
    final rotated = quarters.where((q) => q != 0).length;
    if (rotated >= fewest) continue;
    final candidate = Cube([
      for (var f = 0; f < 6; f++) ...faces[f][quarters[f]],
    ]);
    if (!_isPossible(candidate)) continue;
    best = candidate;
    fewest = rotated;
  }
  return best ?? cube;
}

bool _isPossible(Cube cube) => switch (FastSolver.check(cube)) {
  null || CubeProblem.alreadySolved => true,
  _ => false,
};

/// The nine stickers starting at [first], rotated by 0 to 3 quarters.
List<List<CubeFace?>> _rotations(Cube cube, int first) {
  final result = [cube.stickers.sublist(first, first + 9)];
  for (var i = 0; i < 3; i++) {
    final last = result.last;
    result.add([
      for (var row = 0; row < 3; row++)
        for (var col = 0; col < 3; col++) last[(2 - col) * 3 + row],
    ]);
  }
  return result;
}
