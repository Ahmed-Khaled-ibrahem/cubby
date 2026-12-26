import 'package:flutter/services.dart';

import 'sounds.dart';

/// How the phone responds to what happens to a cube.
class FeedbackStyle {
  const FeedbackStyle({this.haptics = true, this.sounds = true});

  final bool haptics;
  final bool sounds;

  /// A layer has clicked into place.
  void turnEnded() {
    if (haptics) HapticFeedback.lightImpact();
    if (sounds) Sounds.play(Sound.turn);
  }

  void goalReached() {
    if (haptics) HapticFeedback.heavyImpact();
    if (sounds) Sounds.play(Sound.solved);
  }
}
