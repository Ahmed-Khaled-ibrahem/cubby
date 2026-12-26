import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/cube_texts.dart';
import '../../l10n/generated/app_localizations.dart';
import 'solution_controls.dart';
import 'solution_cubit.dart';
import 'solution_state.dart';
import 'solve_cube_view.dart';
import 'turn_strip.dart';

/// Plays a solution step by step, so it can be copied onto a real cube.
class SolutionScreen extends StatelessWidget {
  const SolutionScreen({super.key, required this.cube, required this.turns});

  final Cube cube;
  final List<LayerTurn> turns;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CubeCubit(cube)),
        BlocProvider(create: (context) => SolutionCubit(context.read(), turns)),
      ],
      child: CubeBackdrop(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text(AppLocalizations.of(context).solutionTitle),
          ),
          body: SafeArea(child: _SolutionView(turns)),
        ),
      ),
    );
  }
}

class _SolutionView extends StatelessWidget {
  const _SolutionView(this.turns);

  final List<LayerTurn> turns;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SolutionCubit>().state;
    final position = state.position;
    final isTurning = context.select((CubeCubit cube) => cube.state.isBusy);
    final current = position < turns.length ? turns[position] : null;
    return Column(
      children: [
        Expanded(
          child: SolveCubeView(
            hint: isTurning ? null : _hint(current, state),
            turnCount: _turnCount(current, state, isTurning: isTurning),
          ),
        ),
        _StepText(turn: current, position: position, total: turns.length),
        const SizedBox(height: 12),
        TurnStrip(turns: turns, position: position),
        const Padding(padding: EdgeInsets.all(16), child: SolutionControls()),
      ],
    );
  }

  /// What is left to turn of the current step.
  LayerTurn? _hint(LayerTurn? turn, SolutionState state) {
    if (turn == null || state.isGoingBack) return null;
    final left = turn.quarters.abs() - state.quartersDone;
    if (left == 0) return null;
    return LayerTurn(turn.axis, turn.layer, turn.quarters.sign * left);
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

class _StepText extends StatelessWidget {
  const _StepText({
    required this.turn,
    required this.position,
    required this.total,
  });

  /// The turn to make now, or null once the cube is solved.
  final LayerTurn? turn;
  final int position;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final styles = Theme.of(context).textTheme;
    final turn = this.turn;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        spacing: 4,
        children: [
          Text(
            l10n.stepOf(turn == null ? total : position + 1, total),
            style: styles.labelLarge,
          ),
          Text(
            turn == null
                ? l10n.solved
                : l10n.turn(turn.face!, turn.clockwiseQuarters),
            textAlign: TextAlign.center,
            style: styles.titleMedium,
          ),
        ],
      ),
    );
  }
}
