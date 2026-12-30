package com.nrsdev.nalelu

import android.speech.tts.TextToSpeech
// RevenueCat's paywall needs a FlutterFragmentActivity.
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

class MainActivity : FlutterFragmentActivity() {
    /** Set once something is said; it then takes a moment to be ready. */
    private var speech: TextToSpeech? = null
    private var isSpeechReady = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.nrsdev.nalelu/speech")
            .setMethodCallHandler { call, result ->
                val text = call.arguments as? String
                if (call.method == "speak" && text != null) {
                    speak(text)
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }

    /** Says Japanese text with the device's voice, cutting off what it was saying. */
    private fun speak(text: String) {
        if (isSpeechReady) {
            say(text)
            return
        }
        speech?.shutdown()
        speech = TextToSpeech(this) { status ->
            isSpeechReady = status == TextToSpeech.SUCCESS
            if (isSpeechReady) {
                speech?.language = Locale.JAPAN
                say(text)
            }
        }
    }

    private fun say(text: String) {
        speech?.speak(text, TextToSpeech.QUEUE_FLUSH, null, null)
    }

    override fun onDestroy() {
        speech?.shutdown()
        super.onDestroy()
    }
}
