import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube_cubit.dart';
import '../../l10n/generated/app_localizations.dart';
import '../free_play/free_play_screen.dart';
import '../learn/learn_screen.dart';
import '../settings/preferred_cube_view.dart';
import '../settings/settings_screen.dart';
import '../solve/paint_screen.dart';
import 'home_action.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void open(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));

    return CubeBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(l10n.appTitle),
          actions: [
            IconButton(
              tooltip: l10n.settings,
              onPressed: () => open(const SettingsScreen()),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: BlocProvider(
                  create: (_) => CubeCubit(),
                  child: const PreferredCubeView(idleSpin: true),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  spacing: 10,
                  children: [
                    HomeAction(
                      icon: Icons.auto_fix_high,
                      title: l10n.solve,
                      hint: l10n.solveHint,
                      onTap: () => open(const PaintScreen()),
                    ),
                    HomeAction(
                      icon: Icons.school_outlined,
                      title: l10n.learn,
                      hint: l10n.learnHint,
                      onTap: () => open(const LearnScreen()),
                    ),
                    HomeAction(
                      icon: Icons.touch_app_outlined,
                      title: l10n.freePlay,
                      hint: l10n.freePlayHint,
                      onTap: () => open(const FreePlayScreen()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
