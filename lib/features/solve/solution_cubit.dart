import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';

class SolutionState {
  const SolutionState({this.position = 0, this.isPlaying = false});

  /// How many turns have been made.
  final int position;
  final bool isPlaying;
}

/// Steps through a solution on the cube held by a [CubeCubit].
class SolutionCubit extends Cubit<SolutionState> {
  SolutionCubit(this._cube, this.turns)
    : _start = _cube.state.cube,
      super(const SolutionState()) {
    _subscription = _cube.stream.listen(_onCubeChanged);
  }

  /// Time to copy a turn before the next one plays.
  static const _pause = Duration(milliseconds: 700);

  final CubeCubit _cube;
  final Cube _start;
  final List<LayerTurn> turns;
  late final StreamSubscription<CubeState> _subscription;
  Timer? _nextTurn;

  bool get isFinished => state.position == turns.length;

  void next() {
    _pausePlaying();
    _playNext();
  }

  void previous() {
    _pausePlaying();
    if (!_cube.state.isBusy) _cube.undo();
  }

  void startOver() {
    _pausePlaying();
    _cube.load(_start);
  }

  void togglePlaying() {
    if (state.isPlaying) return _pausePlaying();
    if (isFinished) return;
    emit(SolutionState(position: state.position, isPlaying: true));
    _playNext();
  }

  void _playNext() {
    if (_cube.state.isBusy || isFinished) return;
    _cube.play(turns[state.position]);
  }

  void _pausePlaying() {
    _nextTurn?.cancel();
    if (state.isPlaying) emit(SolutionState(position: state.position));
  }

  void _onCubeChanged(CubeState cube) {
    // Every turn of the solution lands in the undo history.
    final position = cube.history.length;
    if (cube.isBusy || position == state.position) return;
    final keepPlaying = state.isPlaying && position < turns.length;
    emit(SolutionState(position: position, isPlaying: keepPlaying));
    if (keepPlaying) _nextTurn = Timer(_pause, _playNext);
  }

  @override
  Future<void> close() {
    _nextTurn?.cancel();
    _subscription.cancel();
    return super.close();
  }
}
