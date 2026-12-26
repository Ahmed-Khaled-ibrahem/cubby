import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Cubby'**
  String get appTitle;

  /// No description provided for @solve.
  ///
  /// In en, this message translates to:
  /// **'Solve'**
  String get solve;

  /// No description provided for @solveHint.
  ///
  /// In en, this message translates to:
  /// **'Scan or color your cube, then follow the steps'**
  String get solveHint;

  /// No description provided for @learn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learn;

  /// No description provided for @learnHint.
  ///
  /// In en, this message translates to:
  /// **'Solve it yourself, step by step'**
  String get learnHint;

  /// No description provided for @freePlay.
  ///
  /// In en, this message translates to:
  /// **'Free play'**
  String get freePlay;

  /// No description provided for @freePlayHint.
  ///
  /// In en, this message translates to:
  /// **'Turn, scramble and explore'**
  String get freePlayHint;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get comingSoon;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @followSystem.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get followSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @cubeLook.
  ///
  /// In en, this message translates to:
  /// **'Cube look'**
  String get cubeLook;

  /// No description provided for @lookGlossy.
  ///
  /// In en, this message translates to:
  /// **'Glossy'**
  String get lookGlossy;

  /// No description provided for @lookMatte.
  ///
  /// In en, this message translates to:
  /// **'Matte'**
  String get lookMatte;

  /// No description provided for @lookCartoon.
  ///
  /// In en, this message translates to:
  /// **'Cartoon'**
  String get lookCartoon;

  /// No description provided for @turnSpeed.
  ///
  /// In en, this message translates to:
  /// **'Turn speed'**
  String get turnSpeed;

  /// No description provided for @speedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get speedSlow;

  /// No description provided for @speedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get speedNormal;

  /// No description provided for @speedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get speedFast;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get haptics;

  /// No description provided for @hapticsHint.
  ///
  /// In en, this message translates to:
  /// **'A light tap when a layer clicks into place'**
  String get hapticsHint;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @scramble.
  ///
  /// In en, this message translates to:
  /// **'Scramble'**
  String get scramble;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @cubeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This phone can\'t show the 3D cube.'**
  String get cubeUnavailable;

  /// No description provided for @paintTitle.
  ///
  /// In en, this message translates to:
  /// **'Color your cube'**
  String get paintTitle;

  /// No description provided for @paintHowTo.
  ///
  /// In en, this message translates to:
  /// **'Hold your cube with white on top and green in front. Pick a color, then tap the stickers.'**
  String get paintHowTo;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @tryExample.
  ///
  /// In en, this message translates to:
  /// **'Try an example'**
  String get tryExample;

  /// No description provided for @showSolution.
  ///
  /// In en, this message translates to:
  /// **'Show the solution'**
  String get showSolution;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @problemColorCount.
  ///
  /// In en, this message translates to:
  /// **'Each color must appear exactly 9 times. Check the numbers on the colors.'**
  String get problemColorCount;

  /// No description provided for @problemImpossiblePiece.
  ///
  /// In en, this message translates to:
  /// **'Some pieces have colors that can\'t exist on a real cube, or appear twice. Check your stickers.'**
  String get problemImpossiblePiece;

  /// No description provided for @problemFlippedEdge.
  ///
  /// In en, this message translates to:
  /// **'One edge piece looks flipped. Check the stickers on the edges. If they are right, the cube was put together wrongly.'**
  String get problemFlippedEdge;

  /// No description provided for @problemTwistedCorner.
  ///
  /// In en, this message translates to:
  /// **'One corner looks twisted. Check the stickers on the corners. If they are right, twist that corner back by hand.'**
  String get problemTwistedCorner;

  /// No description provided for @problemSwappedPieces.
  ///
  /// In en, this message translates to:
  /// **'Two pieces look swapped. Check your stickers. If they are right, the cube was put together wrongly.'**
  String get problemSwappedPieces;

  /// No description provided for @problemAlreadySolved.
  ///
  /// In en, this message translates to:
  /// **'This cube is already solved!'**
  String get problemAlreadySolved;

  /// No description provided for @problemNoSolution.
  ///
  /// In en, this message translates to:
  /// **'No solution was found. Please try again.'**
  String get problemNoSolution;

  /// No description provided for @solutionTitle.
  ///
  /// In en, this message translates to:
  /// **'Solution'**
  String get solutionTitle;

  /// No description provided for @solved.
  ///
  /// In en, this message translates to:
  /// **'Solved! Well done.'**
  String get solved;

  /// No description provided for @sideU.
  ///
  /// In en, this message translates to:
  /// **'Top side'**
  String get sideU;

  /// No description provided for @sideR.
  ///
  /// In en, this message translates to:
  /// **'Right side'**
  String get sideR;

  /// No description provided for @sideF.
  ///
  /// In en, this message translates to:
  /// **'Front side'**
  String get sideF;

  /// No description provided for @sideD.
  ///
  /// In en, this message translates to:
  /// **'Bottom side'**
  String get sideD;

  /// No description provided for @sideL.
  ///
  /// In en, this message translates to:
  /// **'Left side'**
  String get sideL;

  /// No description provided for @sideB.
  ///
  /// In en, this message translates to:
  /// **'Back side'**
  String get sideB;

  /// No description provided for @previousStep.
  ///
  /// In en, this message translates to:
  /// **'Previous step'**
  String get previousStep;

  /// No description provided for @nextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get nextStep;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @startOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get startOver;

  /// No description provided for @stickersLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 sticker left} other{{count} stickers left}}'**
  String stickersLeft(int count);

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @turnClockwise.
  ///
  /// In en, this message translates to:
  /// **'{side}: quarter turn clockwise'**
  String turnClockwise(String side);

  /// No description provided for @turnCounterclockwise.
  ///
  /// In en, this message translates to:
  /// **'{side}: quarter turn counterclockwise'**
  String turnCounterclockwise(String side);

  /// No description provided for @turnHalf.
  ///
  /// In en, this message translates to:
  /// **'{side}: half turn'**
  String turnHalf(String side);

  /// No description provided for @viewFlat.
  ///
  /// In en, this message translates to:
  /// **'Show one side at a time'**
  String get viewFlat;

  /// No description provided for @view3d.
  ///
  /// In en, this message translates to:
  /// **'Show in 3D'**
  String get view3d;

  /// No description provided for @previousSide.
  ///
  /// In en, this message translates to:
  /// **'Previous side'**
  String get previousSide;

  /// No description provided for @nextSide.
  ///
  /// In en, this message translates to:
  /// **'Next side'**
  String get nextSide;

  /// No description provided for @scanWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Scan with the camera'**
  String get scanWithCamera;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan your cube'**
  String get scanTitle;

  /// No description provided for @scanStep.
  ///
  /// In en, this message translates to:
  /// **'Side {current} of {total}'**
  String scanStep(int current, int total);

  /// No description provided for @scanSide.
  ///
  /// In en, this message translates to:
  /// **'Show the side with the {side} middle, {top} on top'**
  String scanSide(String side, String top);

  /// No description provided for @scanTip.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid with the cube and hold still. The photo is taken for you.'**
  String get scanTip;

  /// No description provided for @scanCheckPhoto.
  ///
  /// In en, this message translates to:
  /// **'Is each sticker inside its square?'**
  String get scanCheckPhoto;

  /// No description provided for @scanWrongSide.
  ///
  /// In en, this message translates to:
  /// **'The middle looks {color}. Is this the right side?'**
  String scanWrongSide(String color);

  /// No description provided for @scanCheckCube.
  ///
  /// In en, this message translates to:
  /// **'Compare this with your cube. To fix a sticker, pick a color and tap it.'**
  String get scanCheckCube;

  /// No description provided for @scanShoot.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get scanShoot;

  /// No description provided for @scanRetake.
  ///
  /// In en, this message translates to:
  /// **'Take again'**
  String get scanRetake;

  /// No description provided for @scanAccept.
  ///
  /// In en, this message translates to:
  /// **'Looks good'**
  String get scanAccept;

  /// No description provided for @photoFailed.
  ///
  /// In en, this message translates to:
  /// **'The photo didn\'t work. Please try again.'**
  String get photoFailed;

  /// No description provided for @cameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Cubby needs the camera to scan. Allow it in the phone\'s settings, or go back and color the cube by hand.'**
  String get cameraDenied;

  /// No description provided for @cameraFailed.
  ///
  /// In en, this message translates to:
  /// **'The camera couldn\'t be opened. You can go back and color the cube by hand.'**
  String get cameraFailed;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @scanGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it!'**
  String get scanGotIt;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
