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
  String get sounds => 'الأصوات';

  @override
  String get soundsHint => 'نقرة مع كل حركة، ونغمة عند حل المكعب';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get privacyText =>
      'يعمل Cubby دون إنترنت بالكامل. لا يجمع أي بيانات شخصية ولا يخزنها ولا يشاركها، وليس فيه حسابات ولا إعلانات ولا تتبّع.\n\nالكاميرا: عند تصوير مكعبك تُستخدم الكاميرا لقراءة ألوانه فقط. تبقى الصور في الذاكرة أثناء التصوير، ولا تُحفظ أبدًا، ولا تغادر هاتفك.\n\nالقراءة بصوت عالٍ: يقرأ هاتفك الخطوات بصوته الخاص الذي يعمل دون إنترنت.\n\nما يُحفظ على هاتفك: إعداداتك والدروس التي أكملتها. لا يرسلها Cubby إلى أي مكان. إذا كنت تستخدم النسخ الاحتياطي في هاتفك فقد تكون جزءًا منه. حذف التطبيق يحذفها من هاتفك.';

  @override
  String get licenses => 'تراخيص المصادر المفتوحة';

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
  String get scanTip => 'املأ الشبكة بالمكعب وثبّت يدك لحظة.';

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
  String get cameraDenied =>
      'يحتاج Cubby إلى الكاميرا للتصوير. اسمح بها من إعدادات الهاتف، أو ارجع ولوّن المكعب بيدك.';

  @override
  String get cameraFailed =>
      'تعذّر فتح الكاميرا. يمكنك الرجوع وتلوين المكعب بيدك.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get scanGotIt => 'تم!';

  @override
  String get readAloud => 'اقرأ بصوت عالٍ';

  @override
  String get noVoice =>
      'لا يوجد في هذا الهاتف صوت عربي يعمل دون إنترنت. يمكنك إضافته من إعدادات تحويل النص إلى كلام.';

  @override
  String get betterVoice =>
      'لصوت أوضح وأقرب إلى الطبيعي، نزّل صوتًا عربيًا محسّنًا مجانًا من إعدادات الآيفون: تسهيلات الاستخدام، ثم المحتوى المنطوق (أو القراءة والتحدث)، ثم الأصوات.';

  @override
  String get turnCubeLeft => 'أدر المكعب كله ربع لفة إلى اليسار';

  @override
  String get turnCubeRight => 'أدر المكعب كله ربع لفة إلى اليمين';

  @override
  String get turnCubeAround => 'أدر المكعب كله لترى وجهه الخلفي';

  @override
  String get turnCubeOver => 'اقلب المكعب كله كما يوضح السهم';

  @override
  String get teachTitle => 'تعلّم على مكعبي';

  @override
  String get teachHint => 'صوّر مكعبك أو لوّنه، وسنشرح لك كل خطوة';

  @override
  String get teachStart => 'اشرح لي خطوة بخطوة';

  @override
  String get guideDone => 'تم! أحسنت.';

  @override
  String lessonsDone(int done, int total) {
    return 'أكملت $done من $total دروس';
  }

  @override
  String get partExplain => 'اقرأ';

  @override
  String get partWatch => 'شاهد';

  @override
  String get partPractice => 'تدرّب';

  @override
  String get watchIt => 'شاهد الطريقة';

  @override
  String get tryIt => 'جرّبه بنفسك';

  @override
  String get anotherExample => 'مثال آخر';

  @override
  String get anotherCube => 'مكعب آخر';

  @override
  String get nextLesson => 'الدرس التالي';

  @override
  String get yourTurn => 'دورك الآن';

  @override
  String get hint => 'تلميح';

  @override
  String get showHints => 'أظهر التلميحات';

  @override
  String get hideHints => 'أخفِ التلميحات';

  @override
  String get practiceDone => 'لقد نجحت!';

  @override
  String get dragToLook =>
      'اسحب المكعب لتراه من كل الجهات. الملصقات الرمادية لا تهم الآن.';

  @override
  String get lessonBasics => 'تعرّف على مكعبك';

  @override
  String get goalBasics => 'القطع وحروف الحركات.';

  @override
  String get methodBasics =>
      'قطع المنتصف لا تتحرك أبدًا، لذلك يدل المنتصف على لون الوجه. للحافة لونان وللزاوية ثلاثة ألوان.\n\nكل حرف يدير وجهًا واحدًا: R الأيمن، وL الأيسر، وU العلوي، وD السفلي، وF الأمامي، وB الخلفي. الحرف وحده يعني مع عقارب الساعة كأنك تنظر إلى ذلك الوجه مباشرة. العلامة \' تعني العكس، والرقم 2 يعني مرتين. أما الحروف الصغيرة x وy وz فتدير المكعب كله.';

  @override
  String get lessonWhiteCross => 'الصليب الأبيض';

  @override
  String get goalWhiteCross =>
      'كوّن صليبًا أبيض في الأسفل، بحيث تطابق كل حافة لون المنتصف في جانبها.';

  @override
  String get methodWhiteCross =>
      'أمسك المكعب والأصفر في الأعلى. ارفع أولًا الحواف البيضاء الأربع حول المنتصف الأصفر. ثم أدر الطبقة العلوية حتى تصبح الحافة فوق الوجه المطابق للونها الآخر، وأدر ذلك الوجه مرتين لتنزل إلى الأسفل.';

  @override
  String get lessonWhiteCorners => 'الزوايا البيضاء';

  @override
  String get goalWhiteCorners => 'أكمل الطبقة البيضاء كلها في الأسفل.';

  @override
  String get methodWhiteCorners =>
      'ابحث عن زاوية بيضاء في الطبقة العلوية وضعها فوق مكانها، بين الوجهين المطابقين للونيها الآخرين. قد يتجه الأبيض إلى اليمين أو نحوك أو إلى الأعلى، ولكل حالة حركات قصيرة.';

  @override
  String get lessonMiddleEdges => 'الطبقة الوسطى';

  @override
  String get goalMiddleEdges => 'ضع الحواف الأربع في الطبقة الوسطى.';

  @override
  String get methodMiddleEdges =>
      'ابحث في الأعلى عن حافة ليس فيها أصفر. أدر الطبقة العلوية حتى يطابق لونها الأمامي المنتصف الذي تحته. ولونها العلوي يخبرك هل تذهب إلى اليمين أم إلى اليسار.';

  @override
  String get lessonYellowCross => 'الصليب الأصفر';

  @override
  String get goalYellowCross =>
      'كوّن صليبًا أصفر في الأعلى. لا يلزم أن تتطابق الجوانب الآن.';

  @override
  String get methodYellowCross =>
      'سترى في الأعلى المنتصف وحده، أو خطًا، أو زاوية من الحواف الصفراء. الحركات الست نفسها تنفع في كل مرة. اجعل الخط من اليسار إلى اليمين، واجعل ذراعي الزاوية إلى الخلف واليسار. كرر حتى يظهر الصليب.';

  @override
  String get lessonYellowEdges => 'طابق الصليب';

  @override
  String get goalYellowEdges => 'اجعل حواف الصليب الأصفر تطابق الجوانب أيضًا.';

  @override
  String get methodYellowEdges =>
      'أدر الطبقة العلوية حتى تطابق حافتان على الأقل جانبيهما. إن كانتا متجاورتين فاجعلهما في الخلف واليمين. ثم نفّذ الحركات وطابق الطبقة العلوية من جديد.';

  @override
  String get lessonYellowCorners => 'ضع الزوايا في أماكنها';

  @override
  String get goalYellowCorners =>
      'ضع كل زاوية علوية في مكانها، حتى لو كانت ملتوية.';

  @override
  String get methodYellowCorners =>
      'ابحث عن زاوية تحمل ألوان الوجوه الثلاثة المحيطة بها. اجعلها في الأمام إلى اليمين حيث تبقى ثابتة، بينما تنقل الحركات الزوايا الثلاث الأخرى. إن لم تجد واحدة فنفّذ الحركات مرة من أي جهة.';

  @override
  String get lessonFinish => 'لُفّ الزوايا';

  @override
  String get goalFinish => 'لُفّ الزوايا الأخيرة فيُحل المكعب!';

  @override
  String get methodFinish =>
      'كرر الحركات نفسها على الزاوية الأمامية اليمنى حتى يصبح الأصفر في الأعلى. ثم أدر الطبقة العلوية وحدها لتأتي الزاوية التالية. سيبدو الباقي مختلطًا أثناء ذلك، فلا تقلق، سيعود مع الزاوية الأخيرة.';

  @override
  String get stepHoldWhiteDown =>
      'أمسك المكعب والأبيض في الأسفل والأصفر في الأعلى.';

  @override
  String stepHoldFront(String color) {
    return 'أدر المكعب كله حتى يصبح المنتصف ال$color أمامك.';
  }

  @override
  String get stepLiftEdge =>
      'ارفع حافة بيضاء إلى جوار المنتصف الأصفر، والأبيض إلى الأعلى.';

  @override
  String get stepMatchEdge =>
      'أدر الطبقة العلوية حتى تصبح الحافة فوق الوجه المطابق للونها الآخر.';

  @override
  String get stepDropEdge =>
      'تطابقت الألوان. أدر الوجه الأمامي مرتين لتنزل الحافة البيضاء.';

  @override
  String get stepCornerAbove =>
      'أدر الطبقة العلوية حتى تصبح الزاوية البيضاء فوق مكانها، في الأمام إلى اليمين.';

  @override
  String get stepCornerRight =>
      'الأبيض يتجه إلى اليمين. هذه الحركات تضع الزاوية في مكانها.';

  @override
  String get stepCornerFront =>
      'الأبيض يتجه نحوك. هذه الحركات تضع الزاوية في مكانها.';

  @override
  String get stepCornerTop =>
      'الأبيض يتجه إلى الأعلى. اجعله يتجه إلى الجانب أولًا.';

  @override
  String get stepCornerOut =>
      'الزاوية البيضاء في الأسفل ليست صحيحة. أخرجها إلى الطبقة العلوية أولًا.';

  @override
  String get stepEdgeAbove =>
      'أدر الطبقة العلوية حتى تطابق الحافة لون المنتصف الذي أمامك.';

  @override
  String get stepEdgeRight =>
      'مكان هذه الحافة على اليمين. هذه الحركات تنقلها إليه.';

  @override
  String get stepEdgeLeft =>
      'مكان هذه الحافة على اليسار. هذه الحركات تنقلها إليه.';

  @override
  String get stepEdgeOut =>
      'الحافة التي على اليمين ليست صحيحة. أخرجها إلى الطبقة العلوية أولًا.';

  @override
  String get stepCrossLine =>
      'أدر الطبقة العلوية حتى يصبح الخط الأصفر من اليسار إلى اليمين.';

  @override
  String get stepCrossCorner =>
      'أدر الطبقة العلوية حتى تتجه الذراعان الصفراوان إلى الخلف واليسار.';

  @override
  String get stepCrossTurns =>
      'هذه الحركات الست تبني الصليب الأصفر. قد تحتاج إليها حتى ثلاث مرات.';

  @override
  String get stepMatchTop =>
      'أدر الطبقة العلوية حتى تطابق أكثر الحواف الصفراء جوانبها.';

  @override
  String get stepSwapEdges =>
      'هذه الحركات تنقل الحواف الصفراء التي لم تتطابق بعد.';

  @override
  String get stepCycleCorners =>
      'تبقى الزاوية الأمامية اليمنى ثابتة، وتنقل هذه الحركات الزوايا الثلاث الأخرى.';

  @override
  String get stepTwistCorner =>
      'لُفّ الزاوية الأمامية اليمنى حتى يصبح الأصفر في الأعلى. سيبدو الباقي مختلطًا الآن.';

  @override
  String get stepNextCorner =>
      'أدر الطبقة العلوية وحدها لتأتي الزاوية الملتوية التالية إلى الأمام واليمين.';

  @override
  String get stepLastTurn => 'أدر الطبقة العلوية حتى تتطابق كل الألوان.';
}
