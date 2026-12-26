import '../cube.dart';
import 'held_cube.dart';
import 'lesson_stage.dart';
import 'lesson_step.dart';
import 'step_recorder.dart';

const _top = CubeFace.u;

void solveYellowCross(StepRecorder recorder) {
  while (!LessonStage.yellowCross.isDoneOn(recorder.cube)) {
    final yellow = [
      for (var i = 0; i < 4; i++)
        if (_isYellowUp(recorder.cube, [sideAt(i)])) i,
    ];
    if (yellow case [final first, final second]) {
      if (second - first == 2) {
        // A line has to go from left to right.
        recorder.turnTop(
          StepKind.crossLine,
          from: first,
          to: first.isOdd ? first : 1,
        );
      } else {
        // The two arms of the corner go to the back and the left.
        final start = second - first == 1 ? first : second;
        recorder.turnTop(StepKind.crossCorner, from: start, to: 2);
      }
    }
    recorder.make(StepKind.crossTurns, "F R U R' U' F'");
  }
}

void solveYellowEdges(StepRecorder recorder) {
  while (!LessonStage.yellowEdges.isDoneOn(recorder.cube)) {
    final quarters = _bestTopTurn(recorder.cube);
    recorder.turnTop(StepKind.matchTop, from: quarters);
    final matched = _matchedEdges(recorder.cube);
    if (matched.length == 4) return;
    // Two neighbors that match go to the right and the back.
    for (final i in matched) {
      if (matched.contains((i + 1) % 4)) recorder.holdFront(i + 3);
    }
    recorder.make(StepKind.swapEdges, "R U R' U R U2 R'");
  }
}

/// The clockwise quarters of the top after which most edges match their sides.
int _bestTopTurn(Cube cube) {
  int matches(int quarters) =>
      _matchedEdges(cube.turned(LayerTurn.face(_top, clockwise: quarters)))
          .length;
  // Ordered from the shortest turn to the longest.
  return const [0, 1, 3, 2].reduce((a, b) => matches(b) > matches(a) ? b : a);
}

List<int> _matchedEdges(Cube cube) => [
  for (var i = 0; i < 4; i++)
    if (cube.isSolvedAt([_top, sideAt(i)])) i,
];

void solveYellowCorners(StepRecorder recorder) {
  while (!LessonStage.yellowCorners.isDoneOn(recorder.cube)) {
    for (var i = 0; i < 4; i++) {
      if (!recorder.cube.isPlacedAt([_top, sideAt(i), sideAt(i + 1)])) continue;
      recorder.holdFront(i);
      break;
    }
    recorder.make(StepKind.cycleCorners, "U R U' L' U R' U' L");
  }
}

/// Twists the top corners one by one. The lower layers get mixed up meanwhile,
/// and come back with the last corner.
void solveLastCorners(StepRecorder recorder) {
  while (!recorder.cube.isSolved) {
    final next = [0, 1, 2, 3].indexWhere(
      (i) => !_isYellowUp(recorder.cube, [sideAt(i), sideAt(i + 1)]),
    );
    if (next < 0) {
      recorder.turnTop(StepKind.lastTurn, from: _bestTopTurn(recorder.cube));
      return;
    }
    recorder.turnTop(StepKind.nextCorner, from: next);
    while (!_isYellowUp(recorder.cube, const [CubeFace.f, CubeFace.r])) {
      recorder.make(StepKind.twistCorner, "R' D' R D R' D' R D");
    }
  }
}

bool _isYellowUp(Cube cube, List<CubeFace> sides) =>
    cube.colorOn(_top, sides) == cube.centerOf(_top);
