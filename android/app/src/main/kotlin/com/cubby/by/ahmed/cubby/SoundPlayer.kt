package com.cubby.by.ahmed.cubby

import android.content.Context
import android.media.AudioAttributes
import android.media.SoundPool
import io.flutter.FlutterInjector
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** Plays the short sounds in the app's assets. They follow the phone's silent mode. */
class SoundPlayer(context: Context, messenger: BinaryMessenger) {
    private val pool = SoundPool.Builder()
        .setMaxStreams(3)
        .setAudioAttributes(
            AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build(),
        )
        .build()

    private val sounds = listOf("turn", "solved").associateWith { name ->
        val key = FlutterInjector.instance().flutterLoader()
            .getLookupKeyForAsset("assets/sounds/$name.wav")
        context.assets.openFd(key).use { pool.load(it, 1) }
    }

    init {
        MethodChannel(messenger, "cubby/sounds").setMethodCallHandler { call, result ->
            sounds[call.arguments]?.let { pool.play(it, 1f, 1f, 1, 0, 1f) }
            result.success(null)
        }
    }

    fun release() = pool.release()
}
