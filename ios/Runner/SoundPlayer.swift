import AudioToolbox
import Flutter

/// Plays the short sounds in the app's assets. They follow the silent switch.
class SoundPlayer {
  private var sounds: [String: SystemSoundID] = [:]

  init(messenger: FlutterBinaryMessenger) {
    for name in ["turn", "solved"] {
      let key = FlutterDartProject.lookupKey(forAsset: "assets/sounds/\(name).wav")
      guard let url = Bundle.main.url(forResource: key, withExtension: nil) else { continue }
      var sound: SystemSoundID = 0
      AudioServicesCreateSystemSoundID(url as CFURL, &sound)
      sounds[name] = sound
    }
    let channel = FlutterMethodChannel(name: "cubby/sounds", binaryMessenger: messenger)
    channel.setMethodCallHandler { [weak self] call, result in
      if let name = call.arguments as? String, let sound = self?.sounds[name] {
        AudioServicesPlaySystemSound(sound)
      }
      result(nil)
    }
  }
}
