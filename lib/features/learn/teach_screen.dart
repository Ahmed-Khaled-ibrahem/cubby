import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/beginner/lesson_step.dart';
import '../../cube/cube.dart';
import '../../l10n/generated/app_localizations.dart';
import 'guide_player.dart';

/// Solves the user's own cube the way a beginner is taught.
class TeachScreen extends StatelessWidget {
  const TeachScreen({super.key, required this.cube, required this.steps});

  final Cube cube;
  final List<LessonStep> steps;

  @override
  Widget build(BuildContext context) {
    return CubeBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(AppLocalizations.of(context).teachTitle)),
        body: SafeArea(
          child: GuidePlayer(cube: cube, steps: steps, showStages: true),
        ),
      ),
    );
  }
}
