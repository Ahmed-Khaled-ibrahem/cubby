import 'package:flutter/services.dart';

/// Reads text aloud with the phone's own offline voices.
///
/// The other half is `Speaker` in the Android and iOS projects.
abstract final class Speaker {
  static const _channel = MethodChannel('cubby/speaker');

  /// Returns whether the phone has an offline voice for [language], such as
  /// `ar`. Replaces what is being read.
  static Future<bool> speak(String text, {required String language}) async {
    try {
      final arguments = {'text': text, 'language': language};
      return await _channel.invokeMethod<bool>('speak', arguments) ?? false;
    } on PlatformException {
      return false;
    }
  }

  static Future<void> stop() => _channel.invokeMethod('stop');
}
