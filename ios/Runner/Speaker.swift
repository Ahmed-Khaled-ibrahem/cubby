import AVFoundation
import Flutter

/// Reads text aloud with the phone's own voices, which work offline.
class Speaker {
  private let synthesizer = AVSpeechSynthesizer()

  init(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "cubby/speaker", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "speak":
        let arguments = call.arguments as? [String: String]
        result(self?.speak(arguments?["text"] ?? "", language: arguments?["language"] ?? "en"))
      case "stop":
        self?.synthesizer.stopSpeaking(at: .immediate)
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// Returns how good the voice is: `none`, `basic` or `good`.
  private func speak(_ text: String, language: String) -> String {
    guard let voice = bestVoice(for: language) else { return "none" }
    // The user asked to hear this, so the silent switch doesn't matter.
    try? AVAudioSession.sharedInstance().setCategory(.playback, options: .duckOthers)
    synthesizer.stopSpeaking(at: .immediate)
    let utterance = AVSpeechUtterance(string: text)
    utterance.voice = voice
    if language == "ar" {
      // The Arabic voice runs words together at the normal speed.
      utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.9
    }
    synthesizer.speak(utterance)
    return voice.quality == .default ? "basic" : "good"
  }

  /// iOS always suggests its small built-in voice, even if the user has
  /// downloaded a better one.
  private func bestVoice(for language: String) -> AVSpeechSynthesisVoice? {
    let usual = AVSpeechSynthesisVoice(language: language == "ar" ? "ar-001" : "en-US")
    let best = AVSpeechSynthesisVoice.speechVoices()
      .filter { $0.language.hasPrefix(language) }
      .max { $0.quality.rawValue < $1.quality.rawValue }
    guard let usual else { return best }
    guard let best, best.quality.rawValue > usual.quality.rawValue else { return usual }
    return best
  }
}
