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
  String get sounds => 'Sounds';

  @override
  String get soundsHint =>
      'A click for every turn, and a tune when you solve the cube';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyText =>
      'Cubby works completely offline. It does not collect, store or share any personal data, and it has no accounts, ads or tracking.\n\nCamera: when you scan your cube, the camera is only used to read its colors. The pictures stay in memory while you scan, are never saved, and never leave your phone.\n\nReading aloud: steps are read by your phone\'s own voice, using a voice that works offline.\n\nSaved on your phone: your settings and finished lessons. Cubby never sends them anywhere. If you use your phone\'s own backup, they may be part of it. Deleting the app deletes them from your phone.';

  @override
  String get licenses => 'Open-source licenses';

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
      'Fill the grid with the cube and hold still for a moment.';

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
  String get cameraDenied =>
      'Cubby needs the camera to scan. Allow it in the phone\'s settings, or go back and color the cube by hand.';

  @override
  String get cameraFailed =>
      'The camera couldn\'t be opened. You can go back and color the cube by hand.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get scanGotIt => 'Got it!';

  @override
  String get readAloud => 'Read aloud';

  @override
  String get noVoice =>
      'This phone has no offline voice for English. You can add one in the phone\'s text-to-speech settings.';

  @override
  String get betterVoice =>
      'For a more natural voice, download a free one for English in the iPhone\'s Settings, under Accessibility, Spoken Content (or Read & Speak), Voices.';

  @override
  String get turnCubeLeft => 'Turn the whole cube a quarter to the left';

  @override
  String get turnCubeRight => 'Turn the whole cube a quarter to the right';

  @override
  String get turnCubeAround => 'Turn the whole cube to see its back';

  @override
  String get turnCubeOver => 'Tip the whole cube over as the arrow shows';

  @override
  String get teachTitle => 'Learn on my cube';

  @override
  String get teachHint =>
      'Scan or color your cube, and every step is explained';

  @override
  String get teachStart => 'Explain step by step';

  @override
  String get guideDone => 'Done! Well done.';

  @override
  String lessonsDone(int done, int total) {
    return '$done of $total lessons done';
  }

  @override
  String get partExplain => 'Read';

  @override
  String get partWatch => 'Watch';

  @override
  String get partPractice => 'Practice';

  @override
  String get watchIt => 'Watch how';

  @override
  String get tryIt => 'Try it';

  @override
  String get anotherExample => 'Other example';

  @override
  String get anotherCube => 'Another cube';

  @override
  String get nextLesson => 'Next lesson';

  @override
  String get yourTurn => 'Your turn';

  @override
  String get hint => 'Hint';

  @override
  String get showHints => 'Show hints';

  @override
  String get hideHints => 'Hide hints';

  @override
  String get practiceDone => 'You did it!';

  @override
  String get dragToLook =>
      'Drag the cube to see it from all sides. Gray stickers don\'t matter yet.';

  @override
  String get lessonBasics => 'Know your cube';

  @override
  String get goalBasics => 'The pieces and the letters for turns.';

  @override
  String get methodBasics =>
      'The middles never move, so the middle shows which color a side will have. Edges have two colors and corners have three.\n\nEach letter turns one side: R is right, L is left, U is top, D is bottom, F is front and B is back. A letter alone means clockwise, as if you look straight at that side. A mark like \' means the other way, and 2 means twice. The small letters x, y and z turn the whole cube.';

  @override
  String get lessonWhiteCross => 'White cross';

  @override
  String get goalWhiteCross =>
      'Make a white cross at the bottom. Each edge also matches the middle on its side.';

  @override
  String get methodWhiteCross =>
      'Hold the cube with yellow on top. First bring the four white edges up around the yellow middle. Then turn the top until an edge is above the side with its other color, and turn that side twice to drop it down.';

  @override
  String get lessonWhiteCorners => 'White corners';

  @override
  String get goalWhiteCorners => 'Finish the whole white layer at the bottom.';

  @override
  String get methodWhiteCorners =>
      'Find a white corner in the top layer and bring it above its place, between the two sides with its other colors. White can face right, face you or face up, and each case has its own short turns.';

  @override
  String get lessonMiddleEdges => 'Middle layer';

  @override
  String get goalMiddleEdges => 'Fill in the four edges of the middle layer.';

  @override
  String get methodMiddleEdges =>
      'Look for an edge on top without yellow. Turn the top until its front color matches the middle below it. Its top color tells you whether it goes to the right or to the left.';

  @override
  String get lessonYellowCross => 'Yellow cross';

  @override
  String get goalYellowCross =>
      'Make a yellow cross on top. The sides don\'t have to match yet.';

  @override
  String get methodYellowCross =>
      'On top you see only the middle, a line or a corner of yellow edges. The same six turns work every time. Hold a line from left to right, and a corner with its arms to the back and the left. Repeat until the cross appears.';

  @override
  String get lessonYellowEdges => 'Match the cross';

  @override
  String get goalYellowEdges =>
      'Make the edges of the yellow cross match the sides too.';

  @override
  String get methodYellowEdges =>
      'Turn the top until at least two edges match their sides. If they are neighbors, hold them at the back and the right. Then do the turns, and match the top again.';

  @override
  String get lessonYellowCorners => 'Place the corners';

  @override
  String get goalYellowCorners =>
      'Bring every top corner to its own place, even if it is twisted.';

  @override
  String get methodYellowCorners =>
      'Look for a corner that has the same three colors as the sides around it. Hold it at the front right, where it stays, while the turns move the other three around. If there is none, do the turns once from any side.';

  @override
  String get lessonFinish => 'Twist the corners';

  @override
  String get goalFinish => 'Twist the last corners, and the cube is solved!';

  @override
  String get methodFinish =>
      'Repeat the same turns on the front right corner until yellow is on top. Then turn only the top to bring the next corner there. The rest looks broken in between. Don\'t worry, it comes back with the last corner.';

  @override
  String get stepHoldWhiteDown =>
      'Hold the cube with white at the bottom and yellow on top.';

  @override
  String stepHoldFront(String color) {
    return 'Turn the whole cube until the $color middle faces you.';
  }

  @override
  String get stepLiftEdge =>
      'Bring a white edge up next to the yellow middle, with white facing up.';

  @override
  String get stepMatchEdge =>
      'Turn the top until the edge is above the side with its other color.';

  @override
  String get stepDropEdge =>
      'The colors match. Turn the front twice to drop the white edge down.';

  @override
  String get stepCornerAbove =>
      'Turn the top until the white corner is above its place, at the front right.';

  @override
  String get stepCornerRight =>
      'White faces right. These turns put the corner in its place.';

  @override
  String get stepCornerFront =>
      'White faces you. These turns put the corner in its place.';

  @override
  String get stepCornerTop => 'White faces up. Turn it to the side first.';

  @override
  String get stepCornerOut =>
      'The white corner below is wrong. Bring it up to the top layer first.';

  @override
  String get stepEdgeAbove =>
      'Turn the top until the edge matches the middle in front of you.';

  @override
  String get stepEdgeRight =>
      'This edge belongs on the right. These turns take it there.';

  @override
  String get stepEdgeLeft =>
      'This edge belongs on the left. These turns take it there.';

  @override
  String get stepEdgeOut =>
      'The edge on the right is wrong. Take it out to the top layer first.';

  @override
  String get stepCrossLine =>
      'Turn the top until the yellow line goes from left to right.';

  @override
  String get stepCrossCorner =>
      'Turn the top until the yellow arms point to the back and the left.';

  @override
  String get stepCrossTurns =>
      'These six turns build the yellow cross. You may need them up to three times.';

  @override
  String get stepMatchTop =>
      'Turn the top until most yellow edges match their sides.';

  @override
  String get stepSwapEdges =>
      'These turns move the yellow edges that don\'t match yet.';

  @override
  String get stepCycleCorners =>
      'The front right corner stays. These turns move the other three around.';

  @override
  String get stepTwistCorner =>
      'Twist the front right corner until yellow is on top. The rest looks broken for now.';

  @override
  String get stepNextCorner =>
      'Turn only the top, to bring the next twisted corner to the front right.';

  @override
  String get stepLastTurn => 'Turn the top until all the colors match.';
}
