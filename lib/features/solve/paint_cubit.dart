import 'dart:isolate';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cube/beginner/beginner_solver.dart';
import '../../cube/beginner/lesson_step.dart';
import '../../cube/cube.dart';
import '../../cube/cube_cubit.dart';
import '../../cube/solver/cube_problem.dart';
import '../../cube/solver/fast_solver.dart';

class PaintState {
  const PaintState({
    this.selected = CubeFace.u,
    this.isSolving = false,
    this.isScanned = false,
    this.problem,
  });

  /// The color that the next tapped sticker gets.
  final CubeFace selected;
  final bool isSolving;

  /// Whether the camera has just read this cube.
  final bool isScanned;
  final CubeProblem? problem;
}

/// Paints the cube held by a [CubeCubit] and solves the result.
class PaintCubit extends Cubit<PaintState> {
  PaintCubit(this._cube) : super(const PaintState());

  final CubeCubit _cube;

  void select(CubeFace color) =>
      emit(PaintState(selected: color, problem: state.problem));

  /// Gives a sticker the selected color, or clears it if it already has it.
  void paint(int sticker) {
    if (state.isSolving || Cube.isCenter(sticker)) return;
    final cube = _cube.state.cube;
    final color = state.selected;
    final isSame = cube.stickers[sticker] == color;
    final painted = cube.painted(sticker, isSame ? null : color);
    _cube.load(painted);
    emit(PaintState(selected: _nextColor(painted)));
  }

  void clear() => _load(Cube.unpainted);

  void loadExample() =>
      _load(randomScramble().fold(Cube.solved, (cube, t) => cube.turned(t)));

  /// Returns a short solution, or null after reporting a [PaintState.problem].
  Future<List<LayerTurn>?> solve() => _run(FastSolver.solve);

  /// Like [solve], but the solution explains every step.
  Future<List<LessonStep>?> explain() =>
      _run((cube) => Isolate.run(() => solveLikeBeginner(cube)));

  Future<T?> _run<T>(Future<T?> Function(Cube cube) solver) async {
    final cube = _cube.state.cube;
    final selected = state.selected;
    final problem = FastSolver.check(cube);
    if (problem != null) {
      emit(PaintState(selected: selected, problem: problem));
      return null;
    }
    emit(PaintState(selected: selected, isSolving: true));
    final solution = await solver(cube);
    if (isClosed) return null;
    emit(
      PaintState(
        selected: selected,
        problem: solution == null ? CubeProblem.noSolution : null,
      ),
    );
    return solution;
  }

  void loadScan(Cube cube) => _load(cube, isScanned: true);

  void _load(Cube cube, {bool isScanned = false}) {
    if (state.isSolving) return;
    _cube.load(cube);
    emit(PaintState(isScanned: isScanned));
  }

  /// Moves on to an unfinished color once all nine stickers have the selected
  /// one.
  CubeFace _nextColor(Cube cube) {
    if (cube.count(state.selected) < 9) return state.selected;
    return CubeFace.values.firstWhere(
      (color) => cube.count(color) < 9,
      orElse: () => state.selected,
    );
  }
}
