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

  /// Describes a turn of [face] in plain words.
  String turn(CubeFace face, int clockwiseQuarters) {
    final side = sideName(face);
    return switch (clockwiseQuarters) {
      1 => turnClockwise(side),
      2 => turnHalf(side),
      _ => turnCounterclockwise(side),
    };
  }
}

/// The usual notation for a face turn, such as `R`, `R'` or `R2`.
String turnNotation(CubeFace face, int clockwiseQuarters) {
  final suffix = switch (clockwiseQuarters) {
    1 => '',
    2 => '2',
    _ => "'",
  };
  return '${face.name.toUpperCase()}$suffix';
}
