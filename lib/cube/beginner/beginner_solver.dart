import 'dart:math';

import '../cube.dart';
import 'first_layers.dart';
import 'held_cube.dart';
import 'last_layer.dart';
import 'lesson_stage.dart';
import 'lesson_step.dart';
import 'step_recorder.dart';

/// Solves [cube] layer by layer up to and including [last], the way a beginner
/// is taught. Much longer than a fast solution, but every step has a reason.
///
/// The cube must be possible to solve.
List<LessonStep> solveLikeBeginner(
  Cube cube, {
  LessonStage last = LessonStage.finish,
}) {
  final recorder = StepRecorder(cube);
  if (last.isDoneOn(cube)) return const [];
  final hold = cube.turnToWhiteDown;
  if (hold != null) recorder.makeTurns(StepKind.holdWhiteDown, [hold]);
  for (final stage in LessonStage.values.take(last.index + 1)) {
    recorder.stage = stage;
    switch (stage) {
      case LessonStage.whiteCross:
        solveWhiteCross(recorder);
      case LessonStage.whiteCorners:
        solveWhiteCorners(recorder);
      case LessonStage.middleEdges:
        solveMiddleEdges(recorder);
      case LessonStage.yellowCross:
        solveYellowCross(recorder);
      case LessonStage.yellowEdges:
        solveYellowEdges(recorder);
      case LessonStage.yellowCorners:
        solveYellowCorners(recorder);
      case LessonStage.finish:
        solveLastCorners(recorder);
    }
  }
  return recorder.steps;
}

/// A random cube on which [stage] is the next thing to do, held with white at
/// the bottom.
Cube randomCubeFor(LessonStage stage, {Random? random}) {
  while (true) {
    var cube = randomScramble(random: random)
        .fold(Cube.solved, (cube, turn) => cube.turned(turn))
        .heldWhiteDown;
    if (stage != LessonStage.whiteCross) {
      final before = LessonStage.values[stage.index - 1];
      cube = solveLikeBeginner(cube, last: before)
          .expand((step) => step.turns)
          .fold(cube, (cube, turn) => cube.turned(turn));
    }
    // Earlier stages sometimes finish this one by luck.
    if (!stage.isDoneOn(cube)) return cube;
  }
}
