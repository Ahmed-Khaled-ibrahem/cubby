import '../cube.dart';
import 'lesson_stage.dart';

/// Why a few turns are made while solving like a beginner.
enum StepKind {
  holdWhiteDown,
  holdFront,
  liftEdge,
  matchEdge,
  dropEdge,
  cornerAbove,
  cornerRight,
  cornerFront,
  cornerTop,
  cornerOut,
  edgeAbove,
  edgeRight,
  edgeLeft,
  edgeOut,
  crossLine,
  crossCorner,
  crossTurns,
  matchTop,
  swapEdges,
  cycleCorners,
  twistCorner,
  nextCorner,
  lastTurn,
}

/// A few turns with one purpose.
class LessonStep {
  const LessonStep(this.stage, this.kind, this.turns, {this.color});

  final LessonStage stage;
  final StepKind kind;
  final List<LayerTurn> turns;

  /// The color of the side that is brought to the front, for
  /// [StepKind.holdFront].
  final CubeFace? color;
}
