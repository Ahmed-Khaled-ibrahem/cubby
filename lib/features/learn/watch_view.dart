import 'package:material_ui/material_ui.dart';

import '../../cube/beginner/beginner_solver.dart';
import '../../cube/beginner/held_cube.dart';
import '../../cube/cube.dart';
import '../../l10n/generated/app_localizations.dart';
import '../solve/solution_player.dart';
import 'guide_player.dart';
import 'lesson.dart';

/// Shows how a lesson is done, on an example cube.
class WatchView extends StatefulWidget {
  const WatchView({super.key, required this.lesson, required this.onNext});

  final Lesson lesson;
  final VoidCallback onNext;

  @override
  State<WatchView> createState() => _WatchViewState();
}

class _WatchViewState extends State<WatchView> {
  /// Every kind of turn once, for the lesson about the cube itself.
  static final _basicTurns = "R R' L L' U U' D D' F F' B B' R2 R2 y y'"
      .split(' ')
      .map(LayerTurn.parse)
      .toList();

  late Cube _example = _newExample();

  Cube _newExample() {
    final stage = widget.lesson.stage;
    if (stage == null) return Cube.solved.heldWhiteDown;
    // Not too long to watch.
    int length(Cube cube) =>
        solveLikeBeginner(cube, last: stage).expand((s) => s.turns).length;
    final options = [for (var i = 0; i < 3; i++) randomCubeFor(stage)]
      ..sort((a, b) => length(a).compareTo(length(b)));
    return options.first;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stage = widget.lesson.stage;
    return Column(
      children: [
        Expanded(
          key: ValueKey(_example),
          child: stage == null
              ? SolutionPlayer(cube: _example, turns: _basicTurns)
              : GuidePlayer(
                  cube: _example,
                  steps: solveLikeBeginner(_example, last: stage),
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: Row(
            spacing: 12,
            children: [
              if (stage != null)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => _example = _newExample()),
                    child: Text(l10n.anotherExample),
                  ),
                ),
              Expanded(
                child: FilledButton(
                  onPressed: widget.onNext,
                  child: Text(stage == null ? l10n.nextLesson : l10n.tryIt),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
