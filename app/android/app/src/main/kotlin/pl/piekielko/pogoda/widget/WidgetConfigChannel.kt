package pl.piekielko.pogoda.widget

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Bridge for the Flutter "Ustawienia widżetu" screen, used by
 * [WidgetConfigActivity] (opened by the launcher) and by the main activity
 * (settings row). [launchId] is the widget the launcher asked about.
 */
object WidgetConfigChannel {
    const val NAME = "pl.piekielko.pogoda/widget_config"

    fun register(engine: FlutterEngine, activity: Activity, launchId: Int?, isNew: Boolean) {
        val context = activity.applicationContext
        val data = WidgetData(context)
        MethodChannel(engine.dartExecutor.binaryMessenger, NAME).setMethodCallHandler { call, result ->
            when (call.method) {
                "launchArgs" -> result.success(
                    if (launchId == null) null
                    else mapOf("id" to launchId, "kind" to BaseWeatherWidget.kindOf(context, launchId), "isNew" to isNew),
                )
                "placed" -> result.success(
                    BaseWeatherWidget.placed(context).map { mapOf("id" to it.first, "kind" to it.second) },
                )
                "getConfig" -> {
                    val c = data.config(call.argument<Int>("id")!!)
                    result.success(mapOf("place" to c.place, "photo" to c.photo, "background" to c.background, "hilo" to c.hiLo))
                }
                "setConfig" -> {
                    val id = call.argument<Int>("id")!!
                    data.saveConfig(
                        id,
                        WidgetConfig(
                            place = call.argument<String>("place"),
                            photo = call.argument<Boolean>("photo") ?: true,
                            background = call.argument<Boolean>("background") ?: true,
                            hiLo = call.argument<Boolean>("hilo") ?: true,
                        ),
                    )
                    BaseWeatherWidget.update(context, id)
                    WeatherWidgetWorker.schedule(context)
                    result.success(null)
                }
                "finish" -> {
                    if (launchId != null) {
                        activity.setResult(
                            Activity.RESULT_OK,
                            Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, launchId),
                        )
                    }
                    activity.finish()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }
}
