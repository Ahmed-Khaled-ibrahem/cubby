import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../home/home_action.dart';
import '../solve/paint_goal.dart';
import '../solve/paint_screen.dart';
import 'lesson.dart';
import 'lesson_screen.dart';
import 'lesson_texts.dart';
import 'progress_cubit.dart';

/// All lessons, and the way to learn on one's own cube.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final done = context.watch<ProgressCubit>().state;
    void open(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.learn)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          HomeAction(
            icon: Icons.view_in_ar,
            title: l10n.teachTitle,
            hint: l10n.teachHint,
            onTap: () => open(const PaintScreen(goal: PaintGoal.teach)),
          ),
          const SizedBox(height: 24),
          Text(l10n.lessonsDone(done.length, Lesson.values.length)),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: done.length / Lesson.values.length),
          const SizedBox(height: 8),
          for (final lesson in Lesson.values)
            ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => open(LessonScreen(lesson)),
              leading: CircleAvatar(
                backgroundColor: done.contains(lesson)
                    ? colors.primary
                    : colors.surfaceContainerHighest,
                foregroundColor: done.contains(lesson)
                    ? colors.onPrimary
                    : colors.onSurface,
                child: done.contains(lesson)
                    ? const Icon(Icons.check)
                    : Text('${lesson.index + 1}'),
              ),
              title: Text(l10n.lessonTitle(lesson)),
              subtitle: Text(l10n.lessonGoal(lesson)),
            ),
        ],
      ),
    );
  }
}
