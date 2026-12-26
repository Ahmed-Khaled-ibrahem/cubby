import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../l10n/generated/app_localizations.dart';
import 'explain_view.dart';
import 'lesson.dart';
import 'lesson_texts.dart';
import 'practice_view.dart';
import 'progress_cubit.dart';
import 'watch_view.dart';

enum _Part { explain, watch, practice }

/// One lesson: read about it, watch it, then do it.
class LessonScreen extends StatefulWidget {
  const LessonScreen(this.lesson, {super.key});

  final Lesson lesson;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  _Part _part = _Part.explain;

  void _show(_Part part) => setState(() => _part = part);

  void _openNext() {
    context.read<ProgressCubit>().markDone(widget.lesson);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LessonScreen(widget.lesson.next!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lesson = widget.lesson;
    final canPractice = lesson.stage != null;
    return CubeBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.lessonTitle(lesson))),
        body: SafeArea(
          child: Column(
            children: [
              SegmentedButton<_Part>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: _Part.explain,
                    label: Text(l10n.partExplain),
                  ),
                  ButtonSegment(
                    value: _Part.watch,
                    label: Text(l10n.partWatch),
                  ),
                  if (canPractice)
                    ButtonSegment(
                      value: _Part.practice,
                      label: Text(l10n.partPractice),
                    ),
                ],
                selected: {_part},
                onSelectionChanged: (parts) => _show(parts.single),
              ),
              Expanded(
                child: switch (_part) {
                  _Part.explain => ExplainView(
                    lesson: lesson,
                    onNext: () => _show(_Part.watch),
                  ),
                  _Part.watch => WatchView(
                    lesson: lesson,
                    onNext: canPractice
                        ? () => _show(_Part.practice)
                        : _openNext,
                  ),
                  _Part.practice => PracticeView(
                    lesson: lesson,
                    onNext: lesson.next == null ? null : _openNext,
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
