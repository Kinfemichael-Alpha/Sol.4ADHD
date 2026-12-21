package app.solnest.solnest

import android.content.Context
import android.content.Intent
import android.media.MediaPlayer
import android.os.Bundle
import android.speech.tts.TextToSpeech
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.Locale

class MainActivity : FlutterActivity() {
    private var sharedText: String? = null
    private var tts: TextToSpeech? = null
    private var ttsReady = false
    private var ambient: MediaPlayer? = null
    private val pendingSpeech = mutableListOf<Pair<String, MethodChannel.Result>>()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        readShare(intent)
        readQuickAction(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        readShare(intent)
        readQuickAction(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        registerWidgetChannel(flutterEngine)
        registerSpeechChannel(flutterEngine)
        registerAmbientChannel(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "solnest/share")
            .setMethodCallHandler { call, result ->
                if (call.method == "takeSharedText") {
                    result.success(sharedText)
                    sharedText = null
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun registerWidgetChannel(engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, "solnest/widget")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "update" -> {
                        val lines = (call.arguments as? List<*>)?.map { it.toString() } ?: emptyList()
                        TodayWidgetProvider.save(this, lines)
                        TodayWidgetProvider.refresh(this)
                        result.success(null)
                    }
                    "takeQuickAction" -> {
                        val prefs = getSharedPreferences(WIDGET_PREFS, Context.MODE_PRIVATE)
                        val action = prefs.getString(QUICK_ACTION_KEY, null)
                        prefs.edit().remove(QUICK_ACTION_KEY).apply()
                        result.success(action)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun registerSpeechChannel(engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, "solnest/speech")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "speak" -> speak(call.arguments as? String, result)
                    "stop" -> {
                        tts?.stop()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun speak(text: String?, result: MethodChannel.Result) {
        val value = text?.trim().orEmpty()
        if (value.isEmpty()) {
            result.success(false)
            return
        }
        val engine = tts
        if (engine == null) {
            pendingSpeech.add(value to result)
            tts = TextToSpeech(this) { status ->
                ttsReady = status == TextToSpeech.SUCCESS
                if (ttsReady) tts?.language = Locale.getDefault()
                if (!ttsReady) {
                    pendingSpeech.forEach { it.second.success(false) }
                    pendingSpeech.clear()
                } else {
                    pendingSpeech.forEach { (line, callback) ->
                        tts?.speak(line, TextToSpeech.QUEUE_ADD, null, "solnest")
                        callback.success(true)
                    }
                    pendingSpeech.clear()
                }
            }
            return
        }
        if (ttsReady) {
            engine.speak(value, TextToSpeech.QUEUE_FLUSH, null, "solnest")
            result.success(true)
        } else {
            pendingSpeech.add(value to result)
        }
    }

    private fun registerAmbientChannel(engine: FlutterEngine) {
        MethodChannel(engine.dartExecutor.binaryMessenger, "solnest/ambient")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "start" -> {
                        if (ambient == null) {
                            ambient = MediaPlayer.create(this, R.raw.focus_rain)?.apply {
                                isLooping = true
                                setVolume(0.25f, 0.25f)
                            }
                        }
                        ambient?.start()
                        result.success(ambient != null)
                    }
                    "stop" -> {
                        ambient?.stop()
                        ambient?.release()
                        ambient = null
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun readShare(intent: Intent?) {
        if (intent?.action != Intent.ACTION_SEND) return
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) return
        if (intent.type?.startsWith("text/") != true) return
        sharedText = intent.getStringExtra(Intent.EXTRA_TEXT)
    }

    private fun readQuickAction(intent: Intent?) {
        val action = intent?.getStringExtra(QUICK_ACTION_KEY)
        getSharedPreferences(WIDGET_PREFS, Context.MODE_PRIVATE)
            .edit().putString(QUICK_ACTION_KEY, action).apply()
    }

    override fun onDestroy() {
        tts?.shutdown()
        tts = null
        ambient?.stop()
        ambient?.release()
        ambient = null
        super.onDestroy()
    }

    companion object {
        const val WIDGET_PREFS = "solnest_widget"
        const val QUICK_ACTION_KEY = "solnest_action"
    }
}
