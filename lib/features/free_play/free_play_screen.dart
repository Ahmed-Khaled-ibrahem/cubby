import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import '../celebration/solved_celebration.dart';
import '../settings/preferred_cube_view.dart';

class FreePlayScreen extends StatelessWidget {
  const FreePlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CubeCubit(),
      child: CubeBackdrop(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(title: Text(AppLocalizations.of(context).freePlay)),
          body: const SafeArea(
            child: Column(
              children: [
                Expanded(child: SolvedCelebration(child: PreferredCubeView())),
                _Controls(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Controls extends StatelessWidget {
  const _Controls();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<CubeCubit>();
    final state = context.watch<CubeCubit>().state;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20,
        children: [
          IconButton.filledTonal(
            iconSize: 28,
            tooltip: l10n.undo,
            onPressed: state.canUndo ? cubit.undo : null,
            icon: const Icon(Icons.undo),
          ),
          IconButton.filled(
            iconSize: 36,
            tooltip: l10n.scramble,
            onPressed: state.isBusy ? null : cubit.scramble,
            icon: const Icon(Icons.shuffle),
          ),
          IconButton.filledTonal(
            iconSize: 28,
            tooltip: l10n.reset,
            onPressed: cubit.reset,
            icon: const Icon(Icons.restart_alt),
          ),
        ],
      ),
    );
  }
}
