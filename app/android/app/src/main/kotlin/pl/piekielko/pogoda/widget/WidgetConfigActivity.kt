package pl.piekielko.pogoda.widget

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

/** The launcher's configure screen for our widgets (Flutter: widgetConfigMain). */
class WidgetConfigActivity : FlutterActivity() {
    private val widgetId: Int
        get() = intent?.extras?.getInt(AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID)
            ?: AppWidgetManager.INVALID_APPWIDGET_ID

    override fun onCreate(savedInstanceState: Bundle?) {
        // Backing out keeps a just-placed widget with the default settings
        // (the launcher would drop it on CANCELED).
        setResult(Activity.RESULT_OK, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, widgetId))
        super.onCreate(savedInstanceState)
    }

    override fun getDartEntrypointFunctionName(): String = "widgetConfigMain"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val id = widgetId.takeIf { it != AppWidgetManager.INVALID_APPWIDGET_ID }
        WidgetConfigChannel.register(flutterEngine, this, id, isNew = id != null && !WidgetData(this).hasConfig(id))
    }
}
