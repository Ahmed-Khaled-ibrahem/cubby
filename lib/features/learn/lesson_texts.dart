import '../../cube/beginner/lesson_stage.dart';
import '../../cube/beginner/lesson_step.dart';
import '../../l10n/cube_texts.dart';
import '../../l10n/generated/app_localizations.dart';
import 'lesson.dart';

/// Wording for the lessons.
extension LessonTexts on AppLocalizations {
  String lessonTitle(Lesson lesson) => switch (lesson) {
    Lesson.basics => lessonBasics,
    Lesson.whiteCross => lessonWhiteCross,
    Lesson.whiteCorners => lessonWhiteCorners,
    Lesson.middleEdges => lessonMiddleEdges,
    Lesson.yellowCross => lessonYellowCross,
    Lesson.yellowEdges => lessonYellowEdges,
    Lesson.yellowCorners => lessonYellowCorners,
    Lesson.finish => lessonFinish,
  };

  String stageTitle(LessonStage stage) =>
      lessonTitle(Lesson.values.firstWhere((lesson) => lesson.stage == stage));

  String lessonGoal(Lesson lesson) => switch (lesson) {
    Lesson.basics => goalBasics,
    Lesson.whiteCross => goalWhiteCross,
    Lesson.whiteCorners => goalWhiteCorners,
    Lesson.middleEdges => goalMiddleEdges,
    Lesson.yellowCross => goalYellowCross,
    Lesson.yellowEdges => goalYellowEdges,
    Lesson.yellowCorners => goalYellowCorners,
    Lesson.finish => goalFinish,
  };

  String lessonMethod(Lesson lesson) => switch (lesson) {
    Lesson.basics => methodBasics,
    Lesson.whiteCross => methodWhiteCross,
    Lesson.whiteCorners => methodWhiteCorners,
    Lesson.middleEdges => methodMiddleEdges,
    Lesson.yellowCross => methodYellowCross,
    Lesson.yellowEdges => methodYellowEdges,
    Lesson.yellowCorners => methodYellowCorners,
    Lesson.finish => methodFinish,
  };

  String stepText(LessonStep step) => switch (step.kind) {
    StepKind.holdWhiteDown => stepHoldWhiteDown,
    StepKind.holdFront => stepHoldFront(colorName(step.color!).toLowerCase()),
    StepKind.liftEdge => stepLiftEdge,
    StepKind.matchEdge => stepMatchEdge,
    StepKind.dropEdge => stepDropEdge,
    StepKind.cornerAbove => stepCornerAbove,
    StepKind.cornerRight => stepCornerRight,
    StepKind.cornerFront => stepCornerFront,
    StepKind.cornerTop => stepCornerTop,
    StepKind.cornerOut => stepCornerOut,
    StepKind.edgeAbove => stepEdgeAbove,
    StepKind.edgeRight => stepEdgeRight,
    StepKind.edgeLeft => stepEdgeLeft,
    StepKind.edgeOut => stepEdgeOut,
    StepKind.crossLine => stepCrossLine,
    StepKind.crossCorner => stepCrossCorner,
    StepKind.crossTurns => stepCrossTurns,
    StepKind.matchTop => stepMatchTop,
    StepKind.swapEdges => stepSwapEdges,
    StepKind.cycleCorners => stepCycleCorners,
    StepKind.twistCorner => stepTwistCorner,
    StepKind.nextCorner => stepNextCorner,
    StepKind.lastTurn => stepLastTurn,
  };
}
