import 'dart:async';
import 'dart:isolate';
import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cube/beginner/beginner_solver.dart';
import '../../cube/beginner/lesson_stage.dart';
import '../../cube/beginner/lesson_step.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import 'practice_state.dart';

/// Follows the user's own turns towards the goal of [stage], and points out the
/// next turn when asked.
class PracticeCubit extends Cubit<PracticeState> {
  PracticeCubit(this._cube, this.stage) : super(const PracticeState()) {
    _subscription = _cube.stream.listen(_onCubeChanged);
  }

  final CubeCubit _cube;
  final LessonStage stage;
  late final StreamSubscription<CubeState> _subscription;

  /// The hinted turns still to make, each with the step it belongs to.
  List<(LessonStep, LayerTurn)> _plan = const [];
  int _historyLength = 0;

  void toggleHints() {
    if (state.isDone) return;
    if (state.showsHints) {
      _plan = const [];
      emit(const PracticeState());
    } else {
      emit(const PracticeState(showsHints: true));
      _makePlan();
    }
  }

  /// Takes back the user's last turn, and any turn of the whole cube that a hint
  /// made after it.
  void undo() {
    final history = _cube.state.history;
    if (_cube.state.isBusy || history.isEmpty) return;
    final last = history.lastIndexWhere((turn) => !turn.isWholeCube);
    for (var i = history.length; i > max(last, 0); i--) {
      _cube.undo();
    }
  }

  void startAgain() {
    _plan = const [];
    _historyLength = 0;
    emit(const PracticeState());
    _cube.load(randomCubeFor(stage));
  }

  void _onCubeChanged(CubeState cube) {
    final length = cube.history.length;
    if (cube.isBusy || state.isDone || length == _historyLength) return;
    final isNewTurn = length == _historyLength + 1;
    _historyLength = length;
    if (stage.isDoneOn(cube.cube)) {
      _plan = const [];
      emit(const PracticeState(isDone: true));
    } else if (state.showsHints) {
      if (isNewTurn && _follows(cube.history.last)) {
        _showNextTurn();
      } else {
        _makePlan();
      }
    }
  }

  /// Whether [made] is on the way of the plan. Updates what is left of it.
  bool _follows(LayerTurn made) {
    if (_plan.isEmpty) return false;
    final (step, planned) = _plan.first;
    if (made.axis != planned.axis || made.layer != planned.layer) return false;
    // A half turn may be made in two parts, and a wrong way be turned back.
    final left = (planned.quarters - made.quarters) % 4;
    _plan = [
      if (left != 0) (step, planned.withQuarters(left == 3 ? -1 : left)),
      ..._plan.skip(1),
    ];
    return _plan.isNotEmpty;
  }

  Future<void> _makePlan() async {
    // The old turn is wrong by now. Its text stays, so the screen won't flicker.
    _plan = const [];
    emit(PracticeState(showsHints: true, step: state.step));
    final cube = _cube.state.cube;
    final stage = this.stage;
    final steps = await Isolate.run(() => solveLikeBeginner(cube, last: stage));
    // The cube may have been turned again in the meantime.
    if (isClosed || !state.showsHints || _cube.state.cube != cube) return;
    _plan = [
      for (final step in steps)
        for (final turn in step.turns) (step, turn),
    ];
    _showNextTurn();
  }

  void _showNextTurn() {
    final (step, turn) = _plan.first;
    emit(PracticeState(showsHints: true, step: step, turn: turn));
    // Fingers can only turn layers, so the app turns the whole cube.
    if (turn.isWholeCube) _cube.play(turn);
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
