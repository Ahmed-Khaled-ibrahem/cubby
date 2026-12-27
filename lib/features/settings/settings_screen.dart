import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube_cubit.dart';
import '../../cube_3d/cube_look.dart';
import '../../l10n/generated/app_localizations.dart';
import 'choice_setting.dart';
import 'preferred_cube_view.dart';
import 'privacy_screen.dart';
import 'settings_cubit.dart';
import 'settings_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).settings)),
      body: SafeArea(
        child: Column(
          children: [
            // Stays in view, so every change can be seen on a real cube.
            SizedBox(
              height: 220,
              child: CubeBackdrop(
                child: BlocProvider(
                  create: (_) => CubeCubit(),
                  child: const PreferredCubeView(idleSpin: true),
                ),
              ),
            ),
            const Expanded(child: _SettingsList()),
          ],
        ),
      ),
    );
  }
}

class _SettingsList extends StatelessWidget {
  const _SettingsList();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<SettingsCubit>();
    final settings = context.watch<SettingsCubit>().state;
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        ChoiceSetting(
          title: l10n.cubeLook,
          options: {
            CubeLook.glossy: l10n.lookGlossy,
            CubeLook.matte: l10n.lookMatte,
            CubeLook.cartoon: l10n.lookCartoon,
          },
          selected: settings.look,
          onSelected: cubit.setLook,
        ),
        ChoiceSetting(
          title: l10n.language,
          // Each language is written in itself, so it can always be found.
          options: {
            AppLanguage.system: l10n.followSystem,
            AppLanguage.en: 'English',
            AppLanguage.ar: 'العربية',
          },
          selected: settings.language,
          onSelected: cubit.setLanguage,
        ),
        ChoiceSetting(
          title: l10n.theme,
          options: {
            ThemeMode.system: l10n.followSystem,
            ThemeMode.light: l10n.themeLight,
            ThemeMode.dark: l10n.themeDark,
          },
          selected: settings.themeMode,
          onSelected: cubit.setThemeMode,
        ),
        ChoiceSetting(
          title: l10n.turnSpeed,
          options: {
            TurnSpeed.slow: l10n.speedSlow,
            TurnSpeed.normal: l10n.speedNormal,
            TurnSpeed.fast: l10n.speedFast,
          },
          selected: settings.turnSpeed,
          onSelected: cubit.setTurnSpeed,
        ),
        SwitchListTile(
          title: Text(l10n.haptics),
          subtitle: Text(l10n.hapticsHint),
          value: settings.haptics,
          onChanged: cubit.setHaptics,
        ),
        SwitchListTile(
          title: Text(l10n.sounds),
          subtitle: Text(l10n.soundsHint),
          value: settings.sounds,
          onChanged: cubit.setSounds,
        ),
        const Divider(),
        ListTile(
          title: Text(l10n.privacy),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const PrivacyScreen()),
          ),
        ),
        ListTile(
          title: Text(l10n.licenses),
          trailing: const Icon(Icons.chevron_right),
          onTap: () =>
              showLicensePage(context: context, applicationName: 'Cubby'),
        ),
      ],
    );
  }
}
