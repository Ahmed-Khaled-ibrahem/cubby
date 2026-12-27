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

  /// No description provided for @sounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get sounds;

  /// No description provided for @soundsHint.
  ///
  /// In en, this message translates to:
  /// **'A click for every turn, and a tune when you solve the cube'**
  String get soundsHint;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacyText.
  ///
  /// In en, this message translates to:
  /// **'Cubby works completely offline. It does not collect, store or share any personal data, and it has no accounts, ads or tracking.\n\nCamera: when you scan your cube, the camera is only used to read its colors. The pictures stay in memory while you scan, are never saved, and never leave your phone.\n\nReading aloud: steps are read by your phone\'s own voice, using a voice that works offline.\n\nSaved on your phone: your settings and finished lessons. Cubby never sends them anywhere. If you use your phone\'s own backup, they may be part of it. Deleting the app deletes them from your phone.'**
  String get privacyText;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get licenses;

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
  /// **'Fill the grid with the cube and hold still for a moment.'**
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

  /// No description provided for @readAloud.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get readAloud;

  /// No description provided for @noVoice.
  ///
  /// In en, this message translates to:
  /// **'This phone has no offline voice for English. You can add one in the phone\'s text-to-speech settings.'**
  String get noVoice;

  /// No description provided for @betterVoice.
  ///
  /// In en, this message translates to:
  /// **'For a more natural voice, download a free one for English in the iPhone\'s Settings, under Accessibility, Spoken Content (or Read & Speak), Voices.'**
  String get betterVoice;

  /// No description provided for @turnCubeLeft.
  ///
  /// In en, this message translates to:
  /// **'Turn the whole cube a quarter to the left'**
  String get turnCubeLeft;

  /// No description provided for @turnCubeRight.
  ///
  /// In en, this message translates to:
  /// **'Turn the whole cube a quarter to the right'**
  String get turnCubeRight;

  /// No description provided for @turnCubeAround.
  ///
  /// In en, this message translates to:
  /// **'Turn the whole cube to see its back'**
  String get turnCubeAround;

  /// No description provided for @turnCubeOver.
  ///
  /// In en, this message translates to:
  /// **'Tip the whole cube over as the arrow shows'**
  String get turnCubeOver;

  /// No description provided for @teachTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn on my cube'**
  String get teachTitle;

  /// No description provided for @teachHint.
  ///
  /// In en, this message translates to:
  /// **'Scan or color your cube, and every step is explained'**
  String get teachHint;

  /// No description provided for @teachStart.
  ///
  /// In en, this message translates to:
  /// **'Explain step by step'**
  String get teachStart;

  /// No description provided for @guideDone.
  ///
  /// In en, this message translates to:
  /// **'Done! Well done.'**
  String get guideDone;

  /// No description provided for @lessonsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} lessons done'**
  String lessonsDone(int done, int total);

  /// No description provided for @partExplain.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get partExplain;

  /// No description provided for @partWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get partWatch;

  /// No description provided for @partPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get partPractice;

  /// No description provided for @watchIt.
  ///
  /// In en, this message translates to:
  /// **'Watch how'**
  String get watchIt;

  /// No description provided for @tryIt.
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get tryIt;

  /// No description provided for @anotherExample.
  ///
  /// In en, this message translates to:
  /// **'Other example'**
  String get anotherExample;

  /// No description provided for @anotherCube.
  ///
  /// In en, this message translates to:
  /// **'Another cube'**
  String get anotherCube;

  /// No description provided for @nextLesson.
  ///
  /// In en, this message translates to:
  /// **'Next lesson'**
  String get nextLesson;

  /// No description provided for @yourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn'**
  String get yourTurn;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @showHints.
  ///
  /// In en, this message translates to:
  /// **'Show hints'**
  String get showHints;

  /// No description provided for @hideHints.
  ///
  /// In en, this message translates to:
  /// **'Hide hints'**
  String get hideHints;

  /// No description provided for @practiceDone.
  ///
  /// In en, this message translates to:
  /// **'You did it!'**
  String get practiceDone;

  /// No description provided for @dragToLook.
  ///
  /// In en, this message translates to:
  /// **'Drag the cube to see it from all sides. Gray stickers don\'t matter yet.'**
  String get dragToLook;

  /// No description provided for @lessonBasics.
  ///
  /// In en, this message translates to:
  /// **'Know your cube'**
  String get lessonBasics;

  /// No description provided for @goalBasics.
  ///
  /// In en, this message translates to:
  /// **'The pieces and the letters for turns.'**
  String get goalBasics;

  /// No description provided for @methodBasics.
  ///
  /// In en, this message translates to:
  /// **'The middles never move, so the middle shows which color a side will have. Edges have two colors and corners have three.\n\nEach letter turns one side: R is right, L is left, U is top, D is bottom, F is front and B is back. A letter alone means clockwise, as if you look straight at that side. A mark like \' means the other way, and 2 means twice. The small letters x, y and z turn the whole cube.'**
  String get methodBasics;

  /// No description provided for @lessonWhiteCross.
  ///
  /// In en, this message translates to:
  /// **'White cross'**
  String get lessonWhiteCross;

  /// No description provided for @goalWhiteCross.
  ///
  /// In en, this message translates to:
  /// **'Make a white cross at the bottom. Each edge also matches the middle on its side.'**
  String get goalWhiteCross;

  /// No description provided for @methodWhiteCross.
  ///
  /// In en, this message translates to:
  /// **'Hold the cube with yellow on top. First bring the four white edges up around the yellow middle. Then turn the top until an edge is above the side with its other color, and turn that side twice to drop it down.'**
  String get methodWhiteCross;

  /// No description provided for @lessonWhiteCorners.
  ///
  /// In en, this message translates to:
  /// **'White corners'**
  String get lessonWhiteCorners;

  /// No description provided for @goalWhiteCorners.
  ///
  /// In en, this message translates to:
  /// **'Finish the whole white layer at the bottom.'**
  String get goalWhiteCorners;

  /// No description provided for @methodWhiteCorners.
  ///
  /// In en, this message translates to:
  /// **'Find a white corner in the top layer and bring it above its place, between the two sides with its other colors. White can face right, face you or face up, and each case has its own short turns.'**
  String get methodWhiteCorners;

  /// No description provided for @lessonMiddleEdges.
  ///
  /// In en, this message translates to:
  /// **'Middle layer'**
  String get lessonMiddleEdges;

  /// No description provided for @goalMiddleEdges.
  ///
  /// In en, this message translates to:
  /// **'Fill in the four edges of the middle layer.'**
  String get goalMiddleEdges;

  /// No description provided for @methodMiddleEdges.
  ///
  /// In en, this message translates to:
  /// **'Look for an edge on top without yellow. Turn the top until its front color matches the middle below it. Its top color tells you whether it goes to the right or to the left.'**
  String get methodMiddleEdges;

  /// No description provided for @lessonYellowCross.
  ///
  /// In en, this message translates to:
  /// **'Yellow cross'**
  String get lessonYellowCross;

  /// No description provided for @goalYellowCross.
  ///
  /// In en, this message translates to:
  /// **'Make a yellow cross on top. The sides don\'t have to match yet.'**
  String get goalYellowCross;

  /// No description provided for @methodYellowCross.
  ///
  /// In en, this message translates to:
  /// **'On top you see only the middle, a line or a corner of yellow edges. The same six turns work every time. Hold a line from left to right, and a corner with its arms to the back and the left. Repeat until the cross appears.'**
  String get methodYellowCross;

  /// No description provided for @lessonYellowEdges.
  ///
  /// In en, this message translates to:
  /// **'Match the cross'**
  String get lessonYellowEdges;

  /// No description provided for @goalYellowEdges.
  ///
  /// In en, this message translates to:
  /// **'Make the edges of the yellow cross match the sides too.'**
  String get goalYellowEdges;

  /// No description provided for @methodYellowEdges.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until at least two edges match their sides. If they are neighbors, hold them at the back and the right. Then do the turns, and match the top again.'**
  String get methodYellowEdges;

  /// No description provided for @lessonYellowCorners.
  ///
  /// In en, this message translates to:
  /// **'Place the corners'**
  String get lessonYellowCorners;

  /// No description provided for @goalYellowCorners.
  ///
  /// In en, this message translates to:
  /// **'Bring every top corner to its own place, even if it is twisted.'**
  String get goalYellowCorners;

  /// No description provided for @methodYellowCorners.
  ///
  /// In en, this message translates to:
  /// **'Look for a corner that has the same three colors as the sides around it. Hold it at the front right, where it stays, while the turns move the other three around. If there is none, do the turns once from any side.'**
  String get methodYellowCorners;

  /// No description provided for @lessonFinish.
  ///
  /// In en, this message translates to:
  /// **'Twist the corners'**
  String get lessonFinish;

  /// No description provided for @goalFinish.
  ///
  /// In en, this message translates to:
  /// **'Twist the last corners, and the cube is solved!'**
  String get goalFinish;

  /// No description provided for @methodFinish.
  ///
  /// In en, this message translates to:
  /// **'Repeat the same turns on the front right corner until yellow is on top. Then turn only the top to bring the next corner there. The rest looks broken in between. Don\'t worry, it comes back with the last corner.'**
  String get methodFinish;

  /// No description provided for @stepHoldWhiteDown.
  ///
  /// In en, this message translates to:
  /// **'Hold the cube with white at the bottom and yellow on top.'**
  String get stepHoldWhiteDown;

  /// No description provided for @stepHoldFront.
  ///
  /// In en, this message translates to:
  /// **'Turn the whole cube until the {color} middle faces you.'**
  String stepHoldFront(String color);

  /// No description provided for @stepLiftEdge.
  ///
  /// In en, this message translates to:
  /// **'Bring a white edge up next to the yellow middle, with white facing up.'**
  String get stepLiftEdge;

  /// No description provided for @stepMatchEdge.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until the edge is above the side with its other color.'**
  String get stepMatchEdge;

  /// No description provided for @stepDropEdge.
  ///
  /// In en, this message translates to:
  /// **'The colors match. Turn the front twice to drop the white edge down.'**
  String get stepDropEdge;

  /// No description provided for @stepCornerAbove.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until the white corner is above its place, at the front right.'**
  String get stepCornerAbove;

  /// No description provided for @stepCornerRight.
  ///
  /// In en, this message translates to:
  /// **'White faces right. These turns put the corner in its place.'**
  String get stepCornerRight;

  /// No description provided for @stepCornerFront.
  ///
  /// In en, this message translates to:
  /// **'White faces you. These turns put the corner in its place.'**
  String get stepCornerFront;

  /// No description provided for @stepCornerTop.
  ///
  /// In en, this message translates to:
  /// **'White faces up. Turn it to the side first.'**
  String get stepCornerTop;

  /// No description provided for @stepCornerOut.
  ///
  /// In en, this message translates to:
  /// **'The white corner below is wrong. Bring it up to the top layer first.'**
  String get stepCornerOut;

  /// No description provided for @stepEdgeAbove.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until the edge matches the middle in front of you.'**
  String get stepEdgeAbove;

  /// No description provided for @stepEdgeRight.
  ///
  /// In en, this message translates to:
  /// **'This edge belongs on the right. These turns take it there.'**
  String get stepEdgeRight;

  /// No description provided for @stepEdgeLeft.
  ///
  /// In en, this message translates to:
  /// **'This edge belongs on the left. These turns take it there.'**
  String get stepEdgeLeft;

  /// No description provided for @stepEdgeOut.
  ///
  /// In en, this message translates to:
  /// **'The edge on the right is wrong. Take it out to the top layer first.'**
  String get stepEdgeOut;

  /// No description provided for @stepCrossLine.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until the yellow line goes from left to right.'**
  String get stepCrossLine;

  /// No description provided for @stepCrossCorner.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until the yellow arms point to the back and the left.'**
  String get stepCrossCorner;

  /// No description provided for @stepCrossTurns.
  ///
  /// In en, this message translates to:
  /// **'These six turns build the yellow cross. You may need them up to three times.'**
  String get stepCrossTurns;

  /// No description provided for @stepMatchTop.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until most yellow edges match their sides.'**
  String get stepMatchTop;

  /// No description provided for @stepSwapEdges.
  ///
  /// In en, this message translates to:
  /// **'These turns move the yellow edges that don\'t match yet.'**
  String get stepSwapEdges;

  /// No description provided for @stepCycleCorners.
  ///
  /// In en, this message translates to:
  /// **'The front right corner stays. These turns move the other three around.'**
  String get stepCycleCorners;

  /// No description provided for @stepTwistCorner.
  ///
  /// In en, this message translates to:
  /// **'Twist the front right corner until yellow is on top. The rest looks broken for now.'**
  String get stepTwistCorner;

  /// No description provided for @stepNextCorner.
  ///
  /// In en, this message translates to:
  /// **'Turn only the top, to bring the next twisted corner to the front right.'**
  String get stepNextCorner;

  /// No description provided for @stepLastTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn the top until all the colors match.'**
  String get stepLastTurn;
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
