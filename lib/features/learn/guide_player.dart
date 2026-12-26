import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/step_text.dart';
import '../../cube/beginner/lesson_step.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import '../solve/solution_controls.dart';
import '../solve/solution_cube.dart';
import '../solve/solution_cubit.dart';
import '../solve/turn_strip.dart';
import 'lesson_texts.dart';

/// Plays [steps] on [cube] and explains each one. Playing stops after every
/// step, to leave time to read the next.
class GuidePlayer extends StatelessWidget {
  GuidePlayer({
    super.key,
    required this.cube,
    required this.steps,
    this.showStages = false,
  });

  final Cube cube;
  final List<LessonStep> steps;

  /// Whether to say which stage a step belongs to.
  final bool showStages;

  /// Turns made before each step, and at the end.
  late final List<int> _starts = steps.fold([
    0,
  ], (starts, step) => [...starts, starts.last + step.turns.length]);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CubeCubit(cube)),
        BlocProvider(
          create: (context) => SolutionCubit(context.read(), [
            for (final step in steps) ...step.turns,
          ], stops: _starts.toSet()),
        ),
      ],
      child: Column(
        children: [
          const Expanded(child: SolutionCube()),
          Builder(builder: _buildStep),
          const Padding(padding: EdgeInsets.all(12), child: SolutionControls()),
        ],
      ),
    );
  }

  Widget _buildStep(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final position = context.watch<SolutionCubit>().state.position;
    final index = _starts.lastIndexWhere((start) => start <= position);
    final step = index < steps.length ? steps[index] : null;
    final number = l10n.stepOf(
      step == null ? steps.length : index + 1,
      steps.length,
    );
    return Column(
      spacing: 8,
      children: [
        // Keeps the cube from jumping when a text needs another line.
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 100),
          child: StepText(
            label: step == null || !showStages
                ? number
                : '${l10n.stageTitle(step.stage)} · $number',
            text: step == null ? l10n.guideDone : l10n.stepText(step),
          ),
        ),
        SizedBox(
          height: 44,
          child: step == null
              ? null
              : TurnStrip(
                  key: ValueKey(index),
                  turns: step.turns,
                  position: position - _starts[index],
                ),
        ),
      ],
    );
  }
}
