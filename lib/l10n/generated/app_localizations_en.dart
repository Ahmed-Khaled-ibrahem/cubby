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
  String get solveHint => 'Scan or color your cube, then follow the steps';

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

  @override
  String get paintTitle => 'Color your cube';

  @override
  String get paintHowTo =>
      'Hold your cube with white on top and green in front. Pick a color, then tap the stickers.';

  @override
  String get clear => 'Clear';

  @override
  String get tryExample => 'Try an example';

  @override
  String get showSolution => 'Show the solution';

  @override
  String get colorWhite => 'White';

  @override
  String get colorRed => 'Red';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorBlue => 'Blue';

  @override
  String get problemColorCount =>
      'Each color must appear exactly 9 times. Check the numbers on the colors.';

  @override
  String get problemImpossiblePiece =>
      'Some pieces have colors that can\'t exist on a real cube, or appear twice. Check your stickers.';

  @override
  String get problemFlippedEdge =>
      'One edge piece looks flipped. Check the stickers on the edges. If they are right, the cube was put together wrongly.';

  @override
  String get problemTwistedCorner =>
      'One corner looks twisted. Check the stickers on the corners. If they are right, twist that corner back by hand.';

  @override
  String get problemSwappedPieces =>
      'Two pieces look swapped. Check your stickers. If they are right, the cube was put together wrongly.';

  @override
  String get problemAlreadySolved => 'This cube is already solved!';

  @override
  String get problemNoSolution => 'No solution was found. Please try again.';

  @override
  String get solutionTitle => 'Solution';

  @override
  String get solved => 'Solved! Well done.';

  @override
  String get sideU => 'Top side';

  @override
  String get sideR => 'Right side';

  @override
  String get sideF => 'Front side';

  @override
  String get sideD => 'Bottom side';

  @override
  String get sideL => 'Left side';

  @override
  String get sideB => 'Back side';

  @override
  String get previousStep => 'Previous step';

  @override
  String get nextStep => 'Next step';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get startOver => 'Start over';

  @override
  String stickersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers left',
      one: '1 sticker left',
    );
    return '$_temp0';
  }

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String turnClockwise(String side) {
    return '$side: quarter turn clockwise';
  }

  @override
  String turnCounterclockwise(String side) {
    return '$side: quarter turn counterclockwise';
  }

  @override
  String turnHalf(String side) {
    return '$side: half turn';
  }

  @override
  String get viewFlat => 'Show one side at a time';

  @override
  String get view3d => 'Show in 3D';

  @override
  String get previousSide => 'Previous side';

  @override
  String get nextSide => 'Next side';

  @override
  String get scanWithCamera => 'Scan with the camera';

  @override
  String get scanTitle => 'Scan your cube';

  @override
  String scanStep(int current, int total) {
    return 'Side $current of $total';
  }

  @override
  String scanSide(String side, String top) {
    return 'Show the side with the $side middle, $top on top';
  }

  @override
  String get scanTip =>
      'Fill the grid with the cube and hold still. The photo is taken for you.';

  @override
  String get scanCheckPhoto => 'Is each sticker inside its square?';

  @override
  String scanWrongSide(String color) {
    return 'The middle looks $color. Is this the right side?';
  }

  @override
  String get scanCheckCube =>
      'Compare this with your cube. To fix a sticker, pick a color and tap it.';

  @override
  String get scanShoot => 'Take a photo';

  @override
  String get scanRetake => 'Take again';

  @override
  String get scanAccept => 'Looks good';

  @override
  String get photoFailed => 'The photo didn\'t work. Please try again.';

  @override
  String get cameraDenied =>
      'Cubby needs the camera to scan. Allow it in the phone\'s settings, or go back and color the cube by hand.';

  @override
  String get cameraFailed =>
      'The camera couldn\'t be opened. You can go back and color the cube by hand.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get scanGotIt => 'Got it!';
}
