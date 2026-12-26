// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Cubby';

  @override
  String get solve => 'حل المكعب';

  @override
  String get solveHint => 'صوّر مكعبك واتبع الخطوات';

  @override
  String get learn => 'تعلّم';

  @override
  String get learnHint => 'حُلّه بنفسك خطوة بخطوة';

  @override
  String get freePlay => 'لعب حر';

  @override
  String get freePlayHint => 'حرّك واخلط واستكشف';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get followSystem => 'تلقائي';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get cubeLook => 'شكل المكعب';

  @override
  String get lookGlossy => 'لامع';

  @override
  String get lookMatte => 'مطفأ';

  @override
  String get lookCartoon => 'كرتوني';

  @override
  String get turnSpeed => 'سرعة الدوران';

  @override
  String get speedSlow => 'بطيئة';

  @override
  String get speedNormal => 'عادية';

  @override
  String get speedFast => 'سريعة';

  @override
  String get haptics => 'الاهتزاز';

  @override
  String get hapticsHint => 'اهتزاز خفيف عند استقرار كل طبقة';

  @override
  String get undo => 'تراجع';

  @override
  String get scramble => 'خلط';

  @override
  String get reset => 'إعادة الضبط';

  @override
  String get cubeUnavailable =>
      'يتعذّر عرض المكعب ثلاثي الأبعاد على هذا الهاتف.';
}
