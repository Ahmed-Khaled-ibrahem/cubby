import 'dart:async';

import 'package:flutter/services.dart';

/// The sounds in `assets/sounds`, by file name.
enum Sound { turn, solved }

/// Plays short sounds without delay. They stay quiet when the phone is silent.
///
/// The other half is `SoundPlayer` in the Android and iOS projects.
abstract final class Sounds {
  static const _channel = MethodChannel('cubby/sounds');

  static void play(Sound sound) =>
      unawaited(_channel.invokeMethod<void>('play', sound.name));
}
