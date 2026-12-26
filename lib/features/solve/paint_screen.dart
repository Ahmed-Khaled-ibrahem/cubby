import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import 'paint_cubit.dart';
import 'paint_panel.dart';
import 'solve_cube_view.dart';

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
              Expanded(child: SolveCubeView(onStickerTap: cubit.paint)),
              const PaintPanel(),
            ],
          ),
        ),
      ),
    );
  }
}
