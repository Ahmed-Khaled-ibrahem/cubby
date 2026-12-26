// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Cubby';

  @override
  String get solve => 'Solve';

  @override
  String get solveHint => 'Scan your cube and follow the steps';

  @override
  String get learn => 'Learn';

  @override
  String get learnHint => 'Solve it yourself, step by step';

  @override
  String get freePlay => 'Free play';

  @override
  String get freePlayHint => 'Turn, scramble and explore';

  @override
  String get comingSoon => 'Soon';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get followSystem => 'Auto';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get cubeLook => 'Cube look';

  @override
  String get lookGlossy => 'Glossy';

  @override
  String get lookMatte => 'Matte';

  @override
  String get lookCartoon => 'Cartoon';

  @override
  String get turnSpeed => 'Turn speed';

  @override
  String get speedSlow => 'Slow';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedFast => 'Fast';

  @override
  String get haptics => 'Vibration';

  @override
  String get hapticsHint => 'A light tap when a layer clicks into place';

  @override
  String get undo => 'Undo';

  @override
  String get scramble => 'Scramble';

  @override
  String get reset => 'Reset';

  @override
  String get cubeUnavailable => 'This phone can\'t show the 3D cube.';
}
