package com.cubby.by.ahmed.cubby

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private var speaker: Speaker? = null
    private var soundPlayer: SoundPlayer? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        speaker = Speaker(applicationContext, messenger)
        soundPlayer = SoundPlayer(applicationContext, messenger)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        speaker?.shutdown()
        soundPlayer?.release()
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
