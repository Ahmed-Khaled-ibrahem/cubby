import 'package:flutter/services.dart';

/// How well the phone can read a language aloud. The native code sends these
/// names.
enum VoiceQuality {
  none,

  /// Understandable, but the phone offers a better voice to download.
  basic,
  good,
}

/// Reads text aloud with the phone's own offline voices.
///
/// The other half is `Speaker` in the Android and iOS projects.
abstract final class Speaker {
  static const _channel = MethodChannel('cubby/speaker');

  /// Reads [text] in a [language] such as `ar`, instead of what is being read.
  /// Nothing is read if there is no offline voice for it.
  static Future<VoiceQuality> speak(
    String text, {
    required String language,
  }) async {
    try {
      final arguments = {'text': text, 'language': language};
      final quality = await _channel.invokeMethod<String>('speak', arguments);
      return VoiceQuality.values.asNameMap()[quality] ?? VoiceQuality.none;
    } on PlatformException {
      return VoiceQuality.none;
    }
  }

  static Future<void> stop() => _channel.invokeMethod('stop');
}
