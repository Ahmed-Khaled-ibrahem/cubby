import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import 'solution_state.dart';

/// Steps through a solution on the cube held by a [CubeCubit].
///
/// A half turn is played as two quarter turns with a pause between them, so
/// both can be seen.
class SolutionCubit extends Cubit<SolutionState> {
  SolutionCubit(this._cube, this.turns, {this.stops = const {}})
    : _start = _cube.state.cube,
      super(const SolutionState()) {
    for (final turn in turns) {
      _stepStarts.add(_stepStarts.last + turn.quarters.abs());
    }
    _subscription = _cube.stream.listen(_onCubeChanged);
  }

  /// Time to copy a step before the next one plays.
  static const _stepPause = Duration(milliseconds: 700);

  /// Time between the two quarters of a half turn.
  static const _quarterPause = Duration(milliseconds: 600);

  /// How long the count of a half turn stays after its second quarter.
  static const _countPause = Duration(milliseconds: 450);

  final CubeCubit _cube;
  final Cube _start;
  final List<LayerTurn> turns;

  /// Positions where playing stops.
  final Set<int> stops;
  late final StreamSubscription<CubeState> _subscription;
  Timer? _timer;

  /// Quarter turns made before each step, and at the end of the solution.
  final List<int> _stepStarts = [0];

  /// Quarter turns made so far. Each one lands in the cube's undo history.
  int _made = 0;

  /// The value of [_made] that ends the step in progress, or null at rest.
  int? _target;

  bool get isFinished => state.position == turns.length;

  void next() {
    _stopPlaying();
    if (_cube.state.isBusy) return;
    _endStep();
    _playStep();
  }

  void previous() {
    _stopPlaying();
    if (_cube.state.isBusy) return;
    _endStep();
    if (!state.hasStarted) return;
    final step = state.quartersDone > 0 ? state.position : state.position - 1;
    emit(state.copyWith(isGoingBack: true));
    _moveTo(_stepStarts[step]);
  }

  void startOver() {
    _timer?.cancel();
    _stopPlaying();
    _target = null;
    _cube.load(_start);
  }

  /// Starts playing, or stops once the step in progress has ended.
  void togglePlaying() {
    if (state.isPlaying) return _stopPlaying();
    if (isFinished) return;
    emit(state.copyWith(isPlaying: true));
    if (_target == null) _playStep();
  }

  void _stopPlaying() {
    if (state.isPlaying) emit(state.copyWith(isPlaying: false));
  }

  void _playStep() {
    if (!isFinished) _moveTo(_stepStarts[state.position + 1]);
  }

  void _moveTo(int target) {
    _timer?.cancel();
    _target = target;
    _turnQuarter();
  }

  void _turnQuarter() {
    if (_made > _target!) return _cube.undo();
    final turn = turns[state.position];
    _cube.play(turn.withQuarters(turn.quarters.sign));
  }

  void _onCubeChanged(CubeState cube) {
    if (cube.isBusy || cube.history.length == _made) return;
    _made = cube.history.length;
    final target = _target;
    if (target != null && _made != target) {
      emit(_stateAtRest(isGoingBack: state.isGoingBack));
      _schedule(_quarterPause, _turnQuarter);
    } else if (target != null && !state.isGoingBack && state.quartersDone > 0) {
      emit(
        SolutionState(
          position: state.position,
          quartersDone: state.quartersDone + 1,
          isPlaying: state.isPlaying,
        ),
      );
      _schedule(_countPause, _endStep);
    } else {
      _endStep();
    }
  }

  void _endStep() {
    _timer?.cancel();
    _target = null;
    final rest = _stateAtRest();
    final keepPlaying =
        state.isPlaying &&
        rest.position < turns.length &&
        !stops.contains(rest.position);
    emit(rest.copyWith(isPlaying: keepPlaying));
    if (!keepPlaying) return;
    _schedule(_stepPause, () {
      if (state.isPlaying) _playStep();
    });
  }

  SolutionState _stateAtRest({bool isGoingBack = false}) {
    final position = _stepStarts.lastIndexWhere((start) => start <= _made);
    return SolutionState(
      position: position,
      quartersDone: _made - _stepStarts[position],
      isPlaying: state.isPlaying,
      isGoingBack: isGoingBack,
    );
  }

  void _schedule(Duration delay, void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    _subscription.cancel();
    return super.close();
  }
}
