import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import '../settings/preferred_cube_view.dart';
import '../settings/settings_cubit.dart';
import 'color_palette.dart';
import 'paint_cubit.dart';
import 'solution_screen.dart';
import 'solve_texts.dart';

/// Where the user copies the colors of a real cube.
class PaintScreen extends StatelessWidget {
  const PaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CubeCubit(Cube.unpainted)),
        BlocProvider(create: (context) => PaintCubit(context.read())),
      ],
      child: const _PaintView(),
    );
  }
}

class _PaintView extends StatelessWidget {
  const _PaintView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<PaintCubit>();
    return CubeBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(l10n.paintTitle),
          actions: [
            IconButton(
              tooltip: l10n.tryExample,
              onPressed: cubit.loadExample,
              icon: const Icon(Icons.casino_outlined),
            ),
            IconButton(
              tooltip: l10n.clear,
              onPressed: cubit.clear,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PreferredCubeView(
                  canTurnLayers: false,
                  onStickerTap: cubit.paint,
                ),
              ),
              const _PaintPanel(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaintPanel extends StatelessWidget {
  const _PaintPanel();

  Future<void> _solve(BuildContext context) async {
    final navigator = Navigator.of(context);
    final cube = context.read<CubeCubit>().state.cube;
    final turns = await context.read<PaintCubit>().solve();
    if (turns == null || !navigator.mounted) return;
    await navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => SolutionScreen(cube: cube, turns: turns),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final cube = context.watch<CubeCubit>().state.cube;
    final PaintState(:selected, :isSolving, :problem) = context
        .watch<PaintCubit>()
        .state;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(
            problem == null ? l10n.paintHowTo : l10n.problem(problem),
            textAlign: TextAlign.center,
            style: TextStyle(color: problem == null ? null : colors.error),
          ),
          ColorPalette(
            colors: context.watch<SettingsCubit>().state.look.colors,
            cube: cube,
            selected: selected,
            onSelected: context.read<PaintCubit>().select,
          ),
          FilledButton(
            onPressed: cube.isComplete && !isSolving
                ? () => _solve(context)
                : null,
            child: isSolving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    cube.isComplete
                        ? l10n.showSolution
                        : l10n.stickersLeft(cube.count(null)),
                  ),
          ),
        ],
      ),
    );
  }
}
