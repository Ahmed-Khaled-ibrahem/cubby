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
  String get solveHint => 'صوّر مكعبك أو لوّنه ثم اتبع الخطوات';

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

  @override
  String get paintTitle => 'لوّن مكعبك';

  @override
  String get paintHowTo =>
      'أمسك مكعبك بحيث يكون الأبيض في الأعلى والأخضر في الأمام. اختر لونًا ثم المس الملصقات.';

  @override
  String get clear => 'مسح';

  @override
  String get tryExample => 'جرّب مثالًا';

  @override
  String get showSolution => 'اعرض الحل';

  @override
  String get colorWhite => 'أبيض';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorGreen => 'أخضر';

  @override
  String get colorYellow => 'أصفر';

  @override
  String get colorOrange => 'برتقالي';

  @override
  String get colorBlue => 'أزرق';

  @override
  String get problemColorCount =>
      'يجب أن يظهر كل لون 9 مرات بالضبط. راجع الأرقام على الألوان.';

  @override
  String get problemImpossiblePiece =>
      'بعض القطع تحمل ألوانًا لا توجد معًا في مكعب حقيقي أو مكررة. راجع الملصقات.';

  @override
  String get problemFlippedEdge =>
      'تبدو إحدى قطع الحواف مقلوبة. راجع ملصقات الحواف، فإن كانت صحيحة فالمكعب مُركّب بشكل خاطئ.';

  @override
  String get problemTwistedCorner =>
      'تبدو إحدى الزوايا ملتوية. راجع ملصقات الزوايا، فإن كانت صحيحة فأعد لفّ تلك الزاوية بيدك.';

  @override
  String get problemSwappedPieces =>
      'تبدو قطعتان متبادلتين. راجع الملصقات، فإن كانت صحيحة فالمكعب مُركّب بشكل خاطئ.';

  @override
  String get problemAlreadySolved => 'هذا المكعب محلول بالفعل!';

  @override
  String get problemNoSolution => 'لم يُعثر على حل. حاول مرة أخرى.';

  @override
  String get solutionTitle => 'الحل';

  @override
  String get solved => 'تم الحل! أحسنت.';

  @override
  String get sideU => 'الوجه العلوي';

  @override
  String get sideR => 'الوجه الأيمن';

  @override
  String get sideF => 'الوجه الأمامي';

  @override
  String get sideD => 'الوجه السفلي';

  @override
  String get sideL => 'الوجه الأيسر';

  @override
  String get sideB => 'الوجه الخلفي';

  @override
  String get previousStep => 'الخطوة السابقة';

  @override
  String get nextStep => 'الخطوة التالية';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get startOver => 'ابدأ من جديد';

  @override
  String stickersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count ملصق',
      many: 'بقي $count ملصقًا',
      few: 'بقيت $count ملصقات',
      two: 'بقي ملصقان',
      one: 'بقي ملصق واحد',
    );
    return '$_temp0';
  }

  @override
  String stepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String turnClockwise(String side) {
    return '$side: ربع لفة مع عقارب الساعة';
  }

  @override
  String turnCounterclockwise(String side) {
    return '$side: ربع لفة عكس عقارب الساعة';
  }

  @override
  String turnHalf(String side) {
    return '$side: نصف لفة';
  }

  @override
  String get viewFlat => 'عرض وجه واحد في كل مرة';

  @override
  String get view3d => 'عرض ثلاثي الأبعاد';

  @override
  String get previousSide => 'الوجه السابق';

  @override
  String get nextSide => 'الوجه التالي';

  @override
  String get scanWithCamera => 'صوّر المكعب بالكاميرا';

  @override
  String get scanTitle => 'صوّر مكعبك';

  @override
  String scanStep(int current, int total) {
    return 'الوجه $current من $total';
  }

  @override
  String scanSide(String side, String top) {
    return 'وجّه الجانب ذا المنتصف ال$side نحو الكاميرا، وال$top في الأعلى';
  }

  @override
  String get scanTip =>
      'املأ الشبكة بالمكعب وثبّت يدك، وستُلتقط الصورة تلقائيًا.';

  @override
  String get scanCheckPhoto => 'هل كل ملصق داخل مربعه؟';

  @override
  String scanWrongSide(String color) {
    return 'يبدو لون المنتصف أقرب إلى ال$color. هل هذا هو الجانب الصحيح؟';
  }

  @override
  String get scanCheckCube =>
      'قارن هذا بمكعبك. لتصحيح ملصق، اختر لونًا ثم المسه.';

  @override
  String get scanShoot => 'التقط صورة';

  @override
  String get scanRetake => 'أعد التصوير';

  @override
  String get scanAccept => 'تبدو جيدة';

  @override
  String get photoFailed => 'لم تنجح الصورة. حاول مرة أخرى.';

  @override
  String get cameraDenied =>
      'يحتاج Cubby إلى الكاميرا للتصوير. اسمح بها من إعدادات الهاتف، أو ارجع ولوّن المكعب بيدك.';

  @override
  String get cameraFailed =>
      'تعذّر فتح الكاميرا. يمكنك الرجوع وتلوين المكعب بيدك.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get scanGotIt => 'تم!';
}
