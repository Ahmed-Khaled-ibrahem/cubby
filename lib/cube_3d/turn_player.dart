import 'dart:math';

import 'package:flutter/animation.dart';
import 'package:flutter/services.dart';

import '../cube/cube.dart';
import '../cube/cube_cubit.dart';
import 'cube_stage.dart';
import 'layer_drag.dart';

/// Moves layers on the stage: turns made by finger, and turns queued in the
/// [CubeCubit].
class TurnPlayer {
  TurnPlayer(this._cubit, this._stage);

  static const _secondsPerQuarter = 0.28;
  static const _secondsPerScrambleQuarter = 0.085;

  final CubeCubit _cubit;
  final CubeStage _stage;

  /// How many times faster than normal queued turns play.
  double speed = 1;
  bool haptics = true;

  LayerDrag? _drag;
  double _queuedTurnTime = 0;

  bool get canDrag => !_cubit.state.isBusy;

  /// Whether a finger is holding a layer.
  bool get isDragging => _drag != null && !_drag!.released;

  void startDrag(LayerDrag? drag) => _drag = drag;

  void dragTo(Offset position) {
    final drag = _drag!..moveTo(position);
    _stage.turnLayer(drag.axis, drag.layer, drag.angle);
  }

  void releaseDrag(Offset pixelsPerSecond) => _drag?.release(pixelsPerSecond);

  /// Ends a turn that is still springing into place.
  void finishDrag() {
    final drag = _drag;
    if (drag == null) return;
    _drag = null;
    _stage.turnLayer(drag.axis, drag.layer, 0);
    if (drag.targetQuarters % 4 == 0) return;
    _cubit.commitDraggedTurn(
      LayerTurn(drag.axis, drag.layer, drag.targetQuarters),
    );
    _stage.showCube(_cubit.state.cube);
    _tap();
  }

  /// Advances the current turn. Returns whether anything moved.
  bool tick(double delta) {
    final drag = _drag;
    if (drag == null) return _tickQueue(delta);
    if (!drag.released) return false;
    if (drag.settle(delta)) {
      finishDrag();
    } else {
      _stage.turnLayer(drag.axis, drag.layer, drag.angle);
    }
    return true;
  }

  bool _tickQueue(double delta) {
    final queue = _cubit.state.queue;
    if (queue.isEmpty) return false;
    final QueuedTurn(:turn, :kind) = queue.first;
    final isScramble = kind == TurnKind.scramble;
    final secondsPerQuarter = isScramble
        ? _secondsPerScrambleQuarter
        : _secondsPerQuarter / speed;

    _queuedTurnTime += delta;
    final progress =
        _queuedTurnTime / (secondsPerQuarter * sqrt(turn.quarters.abs()));
    if (progress < 1) {
      final eased = Curves.easeInOutCubic.transform(progress);
      _stage.turnLayer(turn.axis, turn.layer, eased * turn.quarters * pi / 2);
      return true;
    }
    _queuedTurnTime = 0;
    _stage.turnLayer(turn.axis, turn.layer, 0);
    _cubit.completeTurn();
    _stage.showCube(_cubit.state.cube);
    if (!isScramble) _tap();
    return true;
  }

  /// Shows a cube that changed outside of this player.
  void onCubeChanged(CubeState state) {
    // A reset can cut a turn short, so put every layer back in place.
    if (state.queue.isEmpty && _drag == null) {
      _queuedTurnTime = 0;
      for (var layer = -1; layer <= 1; layer++) {
        _stage.turnLayer(0, layer, 0);
      }
    }
    _stage.showCube(state.cube);
  }

  void _tap() {
    if (haptics) HapticFeedback.lightImpact();
  }
}
