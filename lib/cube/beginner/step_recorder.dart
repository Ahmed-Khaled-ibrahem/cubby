import '../cube.dart';
import 'held_cube.dart';
import 'lesson_stage.dart';
import 'lesson_step.dart';

/// A cube being solved, and the steps made so far.
class StepRecorder {
  StepRecorder(this.cube);

  Cube cube;
  LessonStage stage = LessonStage.whiteCross;
  final List<LessonStep> steps = [];

  /// Makes the turns in [notation], such as `R U R'`.
  void make(StepKind kind, String notation) =>
      _add(kind, notation.split(' ').map(LayerTurn.parse).toList());

  void makeTurns(StepKind kind, List<LayerTurn> turns) => _add(kind, turns);

  /// Turns the top so that what is above side number [from] comes above side
  /// number [to].
  void turnTop(StepKind kind, {required int from, int to = 0}) {
    final quarters = (from - to) % 4;
    if (quarters != 0) make(kind, _turn('U', quarters));
  }

  /// Turns the whole cube so that side number [index] comes to the front.
  void holdFront(int index) {
    final quarters = index % 4;
    if (quarters == 0) return;
    final color = cube.centerOf(sideAt(index));
    final turn = LayerTurn.parse(_turn('y', quarters));
    _add(StepKind.holdFront, [turn], color: color);
  }

  static String _turn(String letter, int quarters) =>
      '$letter${const {1: '', 2: '2', 3: "'"}[quarters]}';

  void _add(StepKind kind, List<LayerTurn> turns, {CubeFace? color}) {
    cube = turns.fold(cube, (cube, turn) => cube.turned(turn));
    steps.add(LessonStep(stage, kind, turns, color: color));
  }
}
