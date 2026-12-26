import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cube/cube_cubit.dart';
import 'celebration.dart';

/// Celebrates when the cube of the nearest [CubeCubit] gets solved.
class SolvedCelebration extends StatefulWidget {
  const SolvedCelebration({super.key, required this.child});

  final Widget child;

  @override
  State<SolvedCelebration> createState() => _SolvedCelebrationState();
}

class _SolvedCelebrationState extends State<SolvedCelebration> {
  /// Whether there is something to solve: turning a solved cube and turning it
  /// back is nothing to celebrate.
  late bool _isMixed;
  bool _isSolved = false;

  @override
  void initState() {
    super.initState();
    _isMixed = _startsMixed(context.read<CubeCubit>().state);
  }

  /// A scrambled or loaded cube has no turns to undo.
  bool _startsMixed(CubeState state) =>
      state.history.isEmpty && !state.cube.isSolved;

  void _onCubeChanged(BuildContext context, CubeState state) {
    if (_startsMixed(state)) _isMixed = true;
    final isSolved = state.cube.isSolved;
    // Resetting the cube also solves it, but leaves no history.
    final isReached = isSolved && _isMixed && state.history.isNotEmpty;
    if (isSolved) _isMixed = false;
    if (isReached || !isSolved) setState(() => _isSolved = isReached);
  }

  @override
  Widget build(BuildContext context) => BlocListener<CubeCubit, CubeState>(
    listenWhen: (previous, state) => previous.cube != state.cube,
    listener: _onCubeChanged,
    child: Celebration(isReached: _isSolved, child: widget.child),
  );
}
