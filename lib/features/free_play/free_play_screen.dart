import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cube/cube_cubit.dart';
import '../../cube_3d/cube_view.dart';

class FreePlayScreen extends StatelessWidget {
  const FreePlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (_) => CubeCubit(),
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.1),
              radius: 1.1,
              colors: [colors.surfaceContainerHighest, colors.surface],
            ),
          ),
          child: const SafeArea(
            child: Column(
              children: [
                Expanded(child: CubeView()),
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
    final cubit = context.read<CubeCubit>();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: BlocBuilder<CubeCubit, CubeState>(
        builder: (context, state) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            IconButton.filledTonal(
              iconSize: 28,
              tooltip: 'Undo',
              onPressed: state.canUndo ? cubit.undo : null,
              icon: const Icon(Icons.undo),
            ),
            IconButton.filled(
              iconSize: 36,
              tooltip: 'Scramble',
              onPressed: state.isBusy ? null : cubit.scramble,
              icon: const Icon(Icons.shuffle),
            ),
            IconButton.filledTonal(
              iconSize: 28,
              tooltip: 'Reset',
              onPressed: cubit.reset,
              icon: const Icon(Icons.restart_alt),
            ),
          ],
        ),
      ),
    );
  }
}
