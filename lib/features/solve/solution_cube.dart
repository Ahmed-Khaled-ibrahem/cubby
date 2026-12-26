import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../celebration/solved_celebration.dart';
import 'solution_cubit.dart';
import 'solution_state.dart';
import 'solve_cube_view.dart';

/// The cube of the nearest [SolutionCubit], pointing out the next turn.
class SolutionCube extends StatelessWidget {
  const SolutionCube({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SolutionCubit>().state;
    final turns = context.read<SolutionCubit>().turns;
    final isTurning = context.select((CubeCubit cube) => cube.state.isBusy);
    final turn = state.position < turns.length ? turns[state.position] : null;
    return SolvedCelebration(
      child: SolveCubeView(
        hint: isTurning ? null : _hint(turn, state),
        turnCount: _turnCount(turn, state, isTurning: isTurning),
      ),
    );
  }

  /// What is left to turn of the current step.
  LayerTurn? _hint(LayerTurn? turn, SolutionState state) {
    if (turn == null || state.isGoingBack) return null;
    final left = turn.quarters.abs() - state.quartersDone;
    return left == 0 ? null : turn.withQuarters(turn.quarters.sign * left);
  }

  /// The quarter turns the step needs, then a count of them as they are made.
  int? _turnCount(
    LayerTurn? turn,
    SolutionState state, {
    required bool isTurning,
  }) {
    if (turn == null || state.isGoingBack) return null;
    if (isTurning) return state.quartersDone + 1;
    return state.quartersDone == 0 ? turn.quarters.abs() : state.quartersDone;
  }
}
