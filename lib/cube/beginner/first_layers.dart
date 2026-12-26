import '../cube.dart';
import 'held_cube.dart';
import 'lesson_stage.dart';
import 'lesson_step.dart';
import 'step_recorder.dart';

const _white = CubeFace.u;
const _top = CubeFace.u;
const _bottom = CubeFace.d;
const _front = CubeFace.f;
const _right = CubeFace.r;

/// First brings the white edges around the yellow center, then drops each one
/// above its own side.
void solveWhiteCross(StepRecorder recorder) {
  while (_readyEdges(recorder.cube) < 4) {
    recorder.makeTurns(StepKind.liftEdge, _findLift(recorder.cube));
  }
  while (!LessonStage.whiteCross.isDoneOn(recorder.cube)) {
    final cube = recorder.cube;
    final (from, to) = _shortestTurn([
      for (var i = 0; i < 4; i++)
        if (cube.colorOn(_top, [sideAt(i)]) == _white)
          (i, _sideWithCenter(cube, cube.colorOn(sideAt(i), [_top])!)),
    ]);
    recorder
      ..turnTop(StepKind.matchEdge, from: from, to: to)
      ..holdFront(to)
      ..make(StepKind.dropEdge, 'F2');
  }
}

/// White edges that are solved, or on top with white facing up.
int _readyEdges(Cube cube) => aroundSides
    .where(
      (side) =>
          cube.colorOn(_top, [side]) == _white ||
          cube.isSolvedAt([_bottom, side]),
    )
    .length;

/// The shortest way to get one more white edge ready.
List<LayerTurn> _findLift(Cube cube) {
  final wanted = _readyEdges(cube) + 1;
  List<LayerTurn>? search(Cube cube, List<LayerTurn> turns, int left) {
    if (left == 0) return _readyEdges(cube) >= wanted ? turns : null;
    for (final face in CubeFace.values) {
      if (turns.isNotEmpty && turns.last.face == face) continue;
      for (final clockwise in const [1, -1, 2]) {
        final turn = LayerTurn.face(face, clockwise: clockwise);
        final found = search(cube.turned(turn), [...turns, turn], left - 1);
        if (found != null) return found;
      }
    }
    return null;
  }

  for (var length = 1; ; length++) {
    final found = search(cube, const [], length);
    if (found != null) return found;
  }
}

void solveWhiteCorners(StepRecorder recorder) {
  while (!LessonStage.whiteCorners.isDoneOn(recorder.cube)) {
    final cube = recorder.cube;
    final onTop = [
      for (var i = 0; i < 4; i++)
        if (cube.piece([_top, sideAt(i), sideAt(i + 1)]) case final colors
            when colors.contains(_white))
          (i, _slotFor(cube, colors)),
    ];
    if (onTop.isEmpty) {
      recorder
        ..holdFront(
          _firstIndex(
            (i) =>
                cube
                    .piece([_bottom, sideAt(i), sideAt(i + 1)])
                    .contains(_white) &&
                !cube.isSolvedAt([_bottom, sideAt(i), sideAt(i + 1)]),
          ),
        )
        ..make(StepKind.cornerOut, "R U R'");
      continue;
    }
    final (from, to) = _shortestTurn(onTop);
    recorder
      ..holdFront(to)
      ..turnTop(StepKind.cornerAbove, from: from, to: to);
    _insertCorner(recorder);
  }
}

/// Puts the corner at the top, front and right into the slot below it.
void _insertCorner(StepRecorder recorder) {
  if (recorder.cube.colorOn(_top, [_front, _right]) == _white) {
    // Turns white to the side, and leaves the corner above its slot.
    recorder.make(StepKind.cornerTop, "R U2 R' U'");
  }
  if (recorder.cube.colorOn(_right, [_front, _top]) == _white) {
    recorder.make(StepKind.cornerRight, "R U R'");
  } else {
    recorder.make(StepKind.cornerFront, "F' U' F");
  }
}

/// The slot between the two sides that a white corner belongs to.
int _slotFor(Cube cube, List<CubeFace?> colors) => _firstIndex(
  (i) =>
      colors.contains(cube.centerOf(sideAt(i))) &&
      colors.contains(cube.centerOf(sideAt(i + 1))),
);

void solveMiddleEdges(StepRecorder recorder) {
  while (!LessonStage.middleEdges.isDoneOn(recorder.cube)) {
    final cube = recorder.cube;
    final yellow = cube.centerOf(_top);
    final onTop = [
      for (var i = 0; i < 4; i++)
        if (cube.piece([_top, sideAt(i)]) case [_, final color?] && final colors
            when !colors.contains(yellow))
          (i, _sideWithCenter(cube, color)),
    ];
    if (onTop.isEmpty) {
      recorder
        ..holdFront(
          _firstIndex((i) => !cube.isSolvedAt([sideAt(i), sideAt(i + 1)])),
        )
        ..make(StepKind.edgeOut, "R U' R' U' F' U F");
      continue;
    }
    final (from, to) = _shortestTurn(onTop);
    recorder
      ..holdFront(to)
      ..turnTop(StepKind.edgeAbove, from: from, to: to);
    final held = recorder.cube;
    if (held.colorOn(_top, [_front]) == held.centerOf(_right)) {
      recorder.make(StepKind.edgeRight, "U R U' R' U' F' U F");
    } else {
      recorder.make(StepKind.edgeLeft, "U' L' U L U F U' F'");
    }
  }
}

int _firstIndex(bool Function(int index) test) =>
    const [0, 1, 2, 3].firstWhere(test);

int _sideWithCenter(Cube cube, CubeFace color) =>
    _firstIndex((i) => cube.centerOf(sideAt(i)) == color);

/// The pair of side numbers that are closest to each other.
(int from, int to) _shortestTurn(List<(int from, int to)> options) {
  int length((int, int) option) =>
      const [0, 1, 2, 1][(option.$1 - option.$2) % 4];
  return options.reduce((a, b) => length(b) < length(a) ? b : a);
}
