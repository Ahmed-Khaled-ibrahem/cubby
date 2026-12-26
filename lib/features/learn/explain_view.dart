import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/speak_button.dart';
import '../../cube/beginner/held_cube.dart';
import '../../cube/beginner/lesson_stage.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import '../settings/preferred_cube_view.dart';
import 'lesson.dart';
import 'lesson_texts.dart';

/// What a lesson is about, with a cube that shows the goal. Stickers that don't
/// matter yet are gray.
class ExplainView extends StatelessWidget {
  const ExplainView({super.key, required this.lesson, required this.onNext});

  final Lesson lesson;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final styles = Theme.of(context).textTheme;
    final stage = lesson.stage;
    final goal = l10n.lessonGoal(lesson);
    final method = l10n.lessonMethod(lesson);
    // The first goals are at the bottom, which is hidden from above.
    final isAtBottom =
        stage != null && stage.index <= LessonStage.whiteCorners.index;
    return Column(
      children: [
        Expanded(
          child: BlocProvider(
            create: (_) => CubeCubit(stage?.goal ?? Cube.solved.heldWhiteDown),
            child: PreferredCubeView(
              canTurnLayers: false,
              seenFromBelow: isAtBottom,
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(goal, style: styles.titleMedium)),
                    SpeakButton('$goal $method'),
                  ],
                ),
                Text(method, style: styles.bodyLarge),
                if (stage != null)
                  Text(l10n.dragToLook, style: styles.bodySmall),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            onPressed: onNext,
            icon: const Icon(Icons.play_arrow),
            label: Text(l10n.watchIt),
          ),
        ),
      ],
    );
  }
}
