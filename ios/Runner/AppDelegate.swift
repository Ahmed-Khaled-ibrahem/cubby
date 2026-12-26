import AVFoundation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var speaker: Speaker?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    speaker = Speaker(messenger: engineBridge.applicationRegistrar.messenger())
  }
}

/// Reads text aloud with the phone's own voices, which work offline.
private class Speaker {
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

  /// Returns false if the phone has no voice for the language.
  private func speak(_ text: String, language: String) -> Bool {
    let usual = AVSpeechSynthesisVoice(language: language == "ar" ? "ar-001" : "en-US")
    let voice =
      usual
      ?? AVSpeechSynthesisVoice.speechVoices().first { $0.language.hasPrefix(language) }
    guard let voice else { return false }
    // The user asked to hear this, so the silent switch doesn't matter.
    try? AVAudioSession.sharedInstance().setCategory(.playback, options: .duckOthers)
    synthesizer.stopSpeaking(at: .immediate)
    let utterance = AVSpeechUtterance(string: text)
    utterance.voice = voice
    synthesizer.speak(utterance)
    return true
  }
}
