class SolutionState {
  const SolutionState({
    this.position = 0,
    this.quartersDone = 0,
    this.isPlaying = false,
    this.isGoingBack = false,
  });

  /// How many steps have been completed.
  final int position;

  /// Quarter turns already made of the step at [position].
  final int quartersDone;
  final bool isPlaying;

  /// Whether a step is being undone.
  final bool isGoingBack;

  bool get hasStarted => position > 0 || quartersDone > 0;

  SolutionState copyWith({bool? isPlaying, bool? isGoingBack}) => SolutionState(
    position: position,
    quartersDone: quartersDone,
    isPlaying: isPlaying ?? this.isPlaying,
    isGoingBack: isGoingBack ?? this.isGoingBack,
  );
}
