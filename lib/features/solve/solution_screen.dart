import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube.dart';
import '../../l10n/generated/app_localizations.dart';
import 'solution_player.dart';

/// Plays a solution step by step, so it can be copied onto a real cube.
class SolutionScreen extends StatelessWidget {
  const SolutionScreen({super.key, required this.cube, required this.turns});

  final Cube cube;
  final List<LayerTurn> turns;

  @override
  Widget build(BuildContext context) {
    return CubeBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(AppLocalizations.of(context).solutionTitle)),
        body: SafeArea(
          child: SolutionPlayer(cube: cube, turns: turns),
        ),
      ),
    );
  }
}
