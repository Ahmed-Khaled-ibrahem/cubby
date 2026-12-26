import '../cube/cube.dart';
import '../cube/solver/cube_problem.dart';
import 'generated/app_localizations.dart';

/// Wording for the things that come out of the cube model.
extension CubeTexts on AppLocalizations {
  String colorName(CubeFace color) => switch (color) {
    CubeFace.u => colorWhite,
    CubeFace.r => colorRed,
    CubeFace.f => colorGreen,
    CubeFace.d => colorYellow,
    CubeFace.l => colorOrange,
    CubeFace.b => colorBlue,
  };

  String problem(CubeProblem problem) => switch (problem) {
    CubeProblem.colorCount => problemColorCount,
    CubeProblem.impossiblePiece => problemImpossiblePiece,
    CubeProblem.flippedEdge => problemFlippedEdge,
    CubeProblem.twistedCorner => problemTwistedCorner,
    CubeProblem.swappedPieces => problemSwappedPieces,
    CubeProblem.alreadySolved => problemAlreadySolved,
    CubeProblem.noSolution => problemNoSolution,
  };

  String sideName(CubeFace face) => switch (face) {
    CubeFace.u => sideU,
    CubeFace.r => sideR,
    CubeFace.f => sideF,
    CubeFace.d => sideD,
    CubeFace.l => sideL,
    CubeFace.b => sideB,
  };

  /// Describes a turn in plain words.
  String turn(LayerTurn turn) {
    final quarters = turn.clockwiseQuarters;
    final face = turn.face;
    if (face == null) {
      if (turn.axis != 1) return turnCubeOver;
      return switch (quarters) {
        1 => turnCubeLeft,
        2 => turnCubeAround,
        _ => turnCubeRight,
      };
    }
    final side = sideName(face);
    return switch (quarters) {
      1 => turnClockwise(side),
      2 => turnHalf(side),
      _ => turnCounterclockwise(side),
    };
  }
}

/// The usual notation for a turn, such as `R`, `R'` or `R2`.
String turnNotation(LayerTurn turn) {
  final letter = turn.face?.name.toUpperCase() ?? 'xyz'[turn.axis];
  final suffix = switch (turn.clockwiseQuarters) {
    1 => '',
    2 => '2',
    _ => "'",
  };
  return '$letter$suffix';
}
