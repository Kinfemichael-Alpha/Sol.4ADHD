package app.solnest.solnest

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews

/** Home-screen widget: today's lines plus capture/start/done quick actions. */
class TodayWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        ids.forEach { manager.updateAppWidget(it, build(context)) }
    }

    companion object {
        private const val PREFS = "solnest_widget"
        private const val KEY = "lines"

        fun save(context: Context, lines: List<String>) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY, lines.joinToString("\n")).apply()
        }

        fun refresh(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(ComponentName(context, TodayWidgetProvider::class.java))
            ids.forEach { manager.updateAppWidget(it, build(context)) }
        }

        private fun build(context: Context): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.today_widget)
            val text = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY, null)
            if (!text.isNullOrEmpty()) views.setTextViewText(R.id.widget_lines, text)

            views.setOnClickPendingIntent(R.id.widget_root, openIntent(context, 0, null))
            views.setOnClickPendingIntent(R.id.widget_capture, openIntent(context, 1, "capture"))
            views.setOnClickPendingIntent(R.id.widget_start, openIntent(context, 2, "start"))
            views.setOnClickPendingIntent(R.id.widget_done, openIntent(context, 3, "done"))
            return views
        }

        private fun openIntent(context: Context, code: Int, action: String?): PendingIntent {
            val intent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP
                if (action != null) putExtra(MainActivity.QUICK_ACTION_KEY, action)
            }
            return PendingIntent.getActivity(
                context,
                code,
                intent,
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
            )
        }
    }
}
