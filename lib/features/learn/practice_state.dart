import '../../cube/beginner/lesson_step.dart';
import '../../cube/cube.dart';

class PracticeState {
  const PracticeState({
    this.isDone = false,
    this.showsHints = false,
    this.step,
    this.turn,
  });

  /// Whether the goal of the lesson has been reached.
  final bool isDone;
  final bool showsHints;

  /// What to do next, if hints are shown.
  final LessonStep? step;

  /// The turn to make now for [step].
  final LayerTurn? turn;
}
