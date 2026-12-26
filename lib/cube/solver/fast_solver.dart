import 'dart:isolate';

import 'package:cuber/cuber.dart' as cuber;

import '../cube.dart';
import 'cube_problem.dart';

/// Finds a short solution, of about 20 turns or fewer.
///
/// The only place that knows about the `cuber` package.
abstract final class FastSolver {
  /// Longer searches rarely save more than one turn.
  static const _searchTime = Duration(seconds: 2);

  /// What is wrong with a completely painted [cube], or null if it can be
  /// solved.
  static CubeProblem? check(Cube cube) {
    if (CubeFace.values.any((color) => cube.count(color) != 9)) {
      return CubeProblem.colorCount;
    }
    if (cube.isSolved) return CubeProblem.alreadySolved;
    final parsed = cuber.Cube.tryFrom(_definition(cube));
    return switch (parsed?.verify()) {
      cuber.CubeStatus.ok => null,
      cuber.CubeStatus.twistedEdge => CubeProblem.flippedEdge,
      cuber.CubeStatus.twistedCorner => CubeProblem.twistedCorner,
      cuber.CubeStatus.parityError => CubeProblem.swappedPieces,
      _ => CubeProblem.impossiblePiece,
    };
  }

  /// Solves a [cube] that passed [check]. Returns null if no solution was
  /// found in time.
  static Future<List<LayerTurn>?> solve(Cube cube) async {
    final definition = _definition(cube);
    final moves = await Isolate.run(() => _search(definition));
    return moves?.map(LayerTurn.parse).toList();
  }

  static List<String>? _search(String definition) {
    final solution = cuber.Cube.from(definition)
        // By default it settles for any solution of 20 turns, even if the cube
        // is only a few turns from solved.
        .solveBest(targetLength: 0, timeout: _searchTime);
    if (solution == null) return null;
    return [for (final move in solution.algorithm.moves) '$move'];
  }

  static String _definition(Cube cube) =>
      cube.stickers.map((color) => color!.name.toUpperCase()).join();
}
