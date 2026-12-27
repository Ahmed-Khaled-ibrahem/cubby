package com.cubby.by.ahmed.cubby

import android.content.Context
import android.speech.tts.TextToSpeech
import android.speech.tts.Voice
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/** Reads text aloud with the phone's own voices, using only those that work offline. */
class Speaker(private val context: Context, messenger: BinaryMessenger) {
    private var engine: TextToSpeech? = null

    init {
        MethodChannel(messenger, "cubby/speaker").setMethodCallHandler(::onCall)
    }

    fun shutdown() {
        engine?.shutdown()
        engine = null
    }

    private fun onCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "speak" -> {
                val text = call.argument<String>("text")!!
                val language = call.argument<String>("language")!!
                withEngine { engine ->
                    val isSpoken = engine != null && speak(engine, text, language)
                    result.success(if (isSpoken) "good" else "none")
                }
            }
            "stop" -> {
                engine?.stop()
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    /** Starts the engine the first time, which takes a moment. */
    private fun withEngine(use: (TextToSpeech?) -> Unit) {
        engine?.let { return use(it) }
        var started: TextToSpeech? = null
        started = TextToSpeech(context) { status ->
            if (status == TextToSpeech.SUCCESS) engine = started else started?.shutdown()
            use(engine)
        }
    }

    /** Returns false if the phone has no offline voice for the language. */
    private fun speak(engine: TextToSpeech, text: String, language: String): Boolean {
        val voice = engine.voices.orEmpty()
            .filter { it.locale.language == language && it.isOffline }
            .maxByOrNull { it.quality } ?: return false
        engine.voice = voice
        return engine.speak(text, TextToSpeech.QUEUE_FLUSH, null, "step") == TextToSpeech.SUCCESS
    }

    private val Voice.isOffline: Boolean
        get() = !isNetworkConnectionRequired &&
            TextToSpeech.Engine.KEY_FEATURE_NOT_INSTALLED !in features.orEmpty()
}
