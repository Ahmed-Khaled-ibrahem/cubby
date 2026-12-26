import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/learn/progress_cubit.dart';
import 'features/settings/settings_cubit.dart';
import 'features/settings/settings_state.dart';
import 'l10n/generated/app_localizations.dart';

class CubbyApp extends StatelessWidget {
  const CubbyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => ProgressCubit()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settings) => MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(Brightness.light),
          darkTheme: buildAppTheme(Brightness.dark),
          themeMode: settings.themeMode,
          locale: switch (settings.language) {
            AppLanguage.system => null,
            AppLanguage.en => const Locale('en'),
            AppLanguage.ar => const Locale('ar'),
          },
          // The first one is used when the phone's language isn't supported.
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            // From material_ui. The flutter_localizations version belongs to
            // Flutter's own Material library and doesn't work here.
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
