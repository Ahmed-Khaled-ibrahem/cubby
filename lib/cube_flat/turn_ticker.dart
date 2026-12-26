import 'dart:async';

import '../core/feedback_style.dart';
import '../cube/cube_cubit.dart';

/// Completes the turns queued in a [CubeCubit] one after another, for views
/// that don't animate them.
class TurnTicker {
  TurnTicker(this._cubit) {
    _subscription = _cubit.stream.listen((_) => _schedule());
    _schedule();
  }

  static const _turnTime = Duration(milliseconds: 280);

  final CubeCubit _cubit;
  late final StreamSubscription<CubeState> _subscription;
  Timer? _timer;

  /// How many times faster than normal turns play.
  double speed = 1;
  FeedbackStyle feedback = const FeedbackStyle();

  void _schedule() {
    if (!_cubit.state.isBusy) {
      _timer?.cancel();
      _timer = null;
      return;
    }
    _timer ??= Timer(_turnTime * (1 / speed), () {
      _timer = null;
      feedback.turnEnded();
      _cubit.completeTurn();
    });
  }

  void dispose() {
    _timer?.cancel();
    _subscription.cancel();
  }
}
