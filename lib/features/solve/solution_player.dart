import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/step_text.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/cube_texts.dart';
import '../../l10n/generated/app_localizations.dart';
import 'solution_controls.dart';
import 'solution_cube.dart';
import 'solution_cubit.dart';
import 'turn_strip.dart';

/// Plays [turns] on [cube] one by one, naming each.
class SolutionPlayer extends StatelessWidget {
  const SolutionPlayer({super.key, required this.cube, required this.turns});

  final Cube cube;
  final List<LayerTurn> turns;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CubeCubit(cube)),
        BlocProvider(create: (context) => SolutionCubit(context.read(), turns)),
      ],
      child: Column(
        children: [
          const Expanded(child: SolutionCube()),
          Builder(builder: _buildStep),
          const Padding(padding: EdgeInsets.all(16), child: SolutionControls()),
        ],
      ),
    );
  }

  Widget _buildStep(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final position = context.watch<SolutionCubit>().state.position;
    final isOver = position == turns.length;
    return Column(
      spacing: 12,
      children: [
        StepText(
          label: l10n.stepOf(isOver ? position : position + 1, turns.length),
          text: isOver ? l10n.solved : l10n.turn(turns[position]),
        ),
        TurnStrip(turns: turns, position: position),
      ],
    );
  }
}
