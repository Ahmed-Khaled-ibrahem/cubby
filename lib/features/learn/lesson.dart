import '../../cube/beginner/lesson_stage.dart';

/// The lessons in order: one about the cube itself, then one for each stage.
///
/// Saved by name, so renaming one loses its progress.
enum Lesson {
  basics(null),
  whiteCross(LessonStage.whiteCross),
  whiteCorners(LessonStage.whiteCorners),
  middleEdges(LessonStage.middleEdges),
  yellowCross(LessonStage.yellowCross),
  yellowEdges(LessonStage.yellowEdges),
  yellowCorners(LessonStage.yellowCorners),
  finish(LessonStage.finish);

  const Lesson(this.stage);

  final LessonStage? stage;

  Lesson? get next => index + 1 < values.length ? values[index + 1] : null;
}
