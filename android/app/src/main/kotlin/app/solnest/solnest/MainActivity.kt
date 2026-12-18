package app.solnest.solnest

import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var sharedText: String? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        readShare(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        readShare(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        registerWidgetChannel(flutterEngine)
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
                if (call.method == "update") {
                    val lines = (call.arguments as? List<*>)?.map { it.toString() } ?: emptyList()
                    TodayWidgetProvider.save(this, lines)
                    TodayWidgetProvider.refresh(this)
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun readShare(intent: Intent?) {
        if (intent?.action != Intent.ACTION_SEND) return
        // A restored task replays its old intent; do not save it twice.
        if (intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) return
        if (intent.type?.startsWith("text/") != true) return
        sharedText = intent.getStringExtra(Intent.EXTRA_TEXT)
    }
}
