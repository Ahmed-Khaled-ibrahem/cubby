import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/step_text.dart';
import '../../cube/beginner/beginner_solver.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import '../celebration/celebration.dart';
import '../settings/preferred_cube_view.dart';
import 'lesson.dart';
import 'lesson_texts.dart';
import 'practice_cubit.dart';
import 'practice_state.dart';
import 'progress_cubit.dart';

/// Where the user does the lesson's stage with their own fingers.
class PracticeView extends StatelessWidget {
  const PracticeView({super.key, required this.lesson, required this.onNext});

  final Lesson lesson;

  /// Opens the next lesson. Null after the last one.
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final stage = lesson.stage!;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CubeCubit(randomCubeFor(stage))),
        BlocProvider(create: (context) => PracticeCubit(context.read(), stage)),
      ],
      child: BlocConsumer<PracticeCubit, PracticeState>(
        listenWhen: (_, state) => state.isDone,
        listener: (context, _) =>
            context.read<ProgressCubit>().markDone(lesson),
        builder: (context, state) => Column(
          children: [
            Expanded(
              child: Celebration(
                isReached: state.isDone,
                child: PreferredCubeView(
                  canTurnLayers: !state.isDone,
                  hint: state.turn,
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 100),
              child: _text(context, state),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: state.isDone ? _doneButtons(context) : const _Tools(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _text(BuildContext context, PracticeState state) {
    final l10n = AppLocalizations.of(context);
    final step = state.step;
    if (state.isDone) {
      return StepText(label: l10n.lessonTitle(lesson), text: l10n.practiceDone);
    }
    return step == null
        ? StepText(label: l10n.yourTurn, text: l10n.lessonGoal(lesson))
        : StepText(label: l10n.hint, text: l10n.stepText(step));
  }

  Widget _doneButtons(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: context.read<PracticeCubit>().startAgain,
            child: Text(l10n.anotherCube),
          ),
        ),
        if (onNext != null)
          Expanded(
            child: FilledButton(
              onPressed: onNext,
              child: Text(l10n.nextLesson),
            ),
          ),
      ],
    );
  }
}

class _Tools extends StatelessWidget {
  const _Tools();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cube = context.watch<CubeCubit>();
    final practice = context.watch<PracticeCubit>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 16,
      children: [
        IconButton.filledTonal(
          tooltip: l10n.undo,
          onPressed: cube.state.canUndo && !cube.state.isBusy
              ? practice.undo
              : null,
          icon: const Icon(Icons.undo),
        ),
        FilledButton.icon(
          onPressed: practice.toggleHints,
          icon: Icon(
            practice.state.showsHints
                ? Icons.lightbulb
                : Icons.lightbulb_outline,
          ),
          label: Text(
            practice.state.showsHints ? l10n.hideHints : l10n.showHints,
          ),
        ),
        IconButton.filledTonal(
          tooltip: l10n.anotherCube,
          onPressed: practice.startAgain,
          icon: const Icon(Icons.shuffle),
        ),
      ],
    );
  }
}
