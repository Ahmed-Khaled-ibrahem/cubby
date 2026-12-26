import 'package:flutter_bloc/flutter_bloc.dart';

import 'cube.dart';

enum TurnKind { play, undo, scramble }

class QueuedTurn {
  const QueuedTurn(this.turn, this.kind);

  final LayerTurn turn;
  final TurnKind kind;
}

class CubeState {
  const CubeState({
    required this.cube,
    this.queue = const [],
    this.history = const [],
  });

  final Cube cube;

  /// Turns waiting to be animated. [cube] does not include them yet.
  final List<QueuedTurn> queue;

  /// Turns that can be undone, oldest first.
  final List<LayerTurn> history;

  bool get isBusy => queue.isNotEmpty;

  bool get isScrambling => queue.any((q) => q.kind == TurnKind.scramble);

  bool get canUndo => _historyAfterQueue.isNotEmpty;

  List<LayerTurn> get _historyAfterQueue => queue.fold(history, _historyAfter);
}

List<LayerTurn> _historyAfter(List<LayerTurn> history, QueuedTurn queued) =>
    switch (queued.kind) {
      TurnKind.play => [...history, queued.turn],
      TurnKind.undo => history.sublist(0, history.length - 1),
      TurnKind.scramble => const [],
    };

/// Owns the cube and the turns still to be played on it.
///
/// The 3D view animates the first turn of [CubeState.queue], then calls
/// [completeTurn].
class CubeCubit extends Cubit<CubeState> {
  CubeCubit([Cube? cube]) : super(CubeState(cube: cube ?? Cube.solved));

  void play(LayerTurn turn) => _enqueue([QueuedTurn(turn, TurnKind.play)]);

  void scramble() {
    if (state.isBusy) return;
    _enqueue([
      for (final turn in randomScramble()) QueuedTurn(turn, TurnKind.scramble),
    ]);
  }

  void undo() {
    final history = state._historyAfterQueue;
    if (history.isEmpty) return;
    _enqueue([QueuedTurn(history.last.inverse, TurnKind.undo)]);
  }

  void reset() => load(Cube.solved);

  /// Replaces the cube, dropping queued turns and the undo history.
  void load(Cube cube) => emit(CubeState(cube: cube));

  /// Applies the first queued turn, once its animation has ended.
  void completeTurn() {
    if (!state.isBusy) return;
    final queued = state.queue.first;
    emit(
      CubeState(
        cube: state.cube.turned(queued.turn),
        queue: state.queue.sublist(1),
        history: _historyAfter(state.history, queued),
      ),
    );
  }

  /// Applies a turn the user has already made with a finger.
  void commitDraggedTurn(LayerTurn turn) {
    emit(
      CubeState(
        cube: state.cube.turned(turn),
        queue: state.queue,
        history: [...state.history, turn],
      ),
    );
  }

  void _enqueue(List<QueuedTurn> turns) => emit(
    CubeState(
      cube: state.cube,
      queue: [...state.queue, ...turns],
      history: state.history,
    ),
  );
}
