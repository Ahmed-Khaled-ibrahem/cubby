import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/cube_texts.dart';
import '../../l10n/generated/app_localizations.dart';
import '../learn/teach_screen.dart';
import '../scan/scan_screen.dart';
import '../settings/settings_cubit.dart';
import 'color_palette.dart';
import 'paint_cubit.dart';
import 'paint_goal.dart';
import 'solution_screen.dart';

/// What to do next, the colors to paint with, and the scan and solve buttons.
class PaintPanel extends StatelessWidget {
  const PaintPanel({super.key, required this.goal});

  final PaintGoal goal;

  Future<void> _scan(BuildContext context) async {
    final cubit = context.read<PaintCubit>();
    final cube = await Navigator.of(context)
        .push(MaterialPageRoute<Cube>(builder: (_) => const ScanScreen()));
    if (cube != null && !cubit.isClosed) cubit.loadScan(cube);
  }

  Future<void> _solve(BuildContext context) async {
    final navigator = Navigator.of(context);
    final cubit = context.read<PaintCubit>();
    final cube = context.read<CubeCubit>().state.cube;
    final screen = switch (goal) {
      PaintGoal.solve => switch (await cubit.solve()) {
        null => null,
        final turns => SolutionScreen(cube: cube, turns: turns),
      },
      PaintGoal.teach => switch (await cubit.explain()) {
        null => null,
        final steps => TeachScreen(cube: cube, steps: steps),
      },
    };
    if (screen == null || !navigator.mounted) return;
    await navigator.push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final cube = context.watch<CubeCubit>().state.cube;
    final PaintState(:selected, :isSolving, :isScanned, :problem) = context
        .watch<PaintCubit>()
        .state;
    final isUntouched = cube.count(null) == 48;
    final message = problem != null
        ? l10n.problem(problem)
        : isScanned
        ? l10n.scanCheckCube
        : l10n.paintHowTo;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: problem == null ? null : colors.error),
          ),
          ColorPalette(
            colors: context.watch<SettingsCubit>().state.look.colors,
            cube: cube,
            selected: selected,
            onSelected: context.read<PaintCubit>().select,
          ),
          if (isUntouched)
            FilledButton.icon(
              onPressed: () => _scan(context),
              icon: const Icon(Icons.camera_alt_outlined),
              label: Text(l10n.scanWithCamera),
            )
          else
            Row(
              spacing: 8,
              children: [
                IconButton.filledTonal(
                  tooltip: l10n.scanWithCamera,
                  onPressed: isSolving ? null : () => _scan(context),
                  icon: const Icon(Icons.camera_alt_outlined),
                ),
                Expanded(child: _solveButton(context, cube, isSolving)),
              ],
            ),
        ],
      ),
    );
  }

  Widget _solveButton(BuildContext context, Cube cube, bool isSolving) {
    final l10n = AppLocalizations.of(context);
    return FilledButton(
      onPressed: cube.isComplete && !isSolving ? () => _solve(context) : null,
      child: isSolving
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(
              cube.isComplete
                  ? goal == PaintGoal.teach
                        ? l10n.teachStart
                        : l10n.showSolution
                  : l10n.stickersLeft(cube.count(null)),
            ),
    );
  }
}
