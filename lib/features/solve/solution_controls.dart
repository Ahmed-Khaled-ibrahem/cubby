import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import 'solution_cubit.dart';

/// Start over, back, play and forward.
class SolutionControls extends StatelessWidget {
  const SolutionControls({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<SolutionCubit>();
    final SolutionState(:position, :isPlaying) = context
        .watch<SolutionCubit>()
        .state;
    final hasStarted = position > 0;
    final isFinished = cubit.isFinished;
    // Playback controls keep their direction in every language.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
          IconButton(
            tooltip: l10n.startOver,
            onPressed: hasStarted ? cubit.startOver : null,
            icon: const Icon(Icons.replay),
          ),
          IconButton.filledTonal(
            iconSize: 32,
            tooltip: l10n.previousStep,
            onPressed: hasStarted ? cubit.previous : null,
            icon: const Icon(Icons.skip_previous),
          ),
          IconButton.filled(
            iconSize: 32,
            tooltip: l10n.nextStep,
            onPressed: isFinished ? null : cubit.next,
            icon: const Icon(Icons.skip_next),
          ),
          IconButton(
            tooltip: isPlaying ? l10n.pause : l10n.play,
            onPressed: isFinished ? null : cubit.togglePlaying,
            icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
          ),
        ],
      ),
    );
  }
}
