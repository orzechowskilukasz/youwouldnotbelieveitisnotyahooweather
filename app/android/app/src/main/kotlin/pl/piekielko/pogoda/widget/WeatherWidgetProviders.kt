package pl.piekielko.pogoda.widget

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import pl.piekielko.pogoda.MainActivity
import pl.piekielko.pogoda.R

/**
 * Base for the four widgets (1×1, 4×1, 4×2, 4×2 big clock), modelled on
 * the classic app's: the location photo as background, location name,
 * condition icon + text, big temperature, refresh button.
 */
abstract class BaseWeatherWidget : AppWidgetProvider() {
    abstract val layout: Int

    /** Approximate background size in px used when decoding the photo. */
    open val bgSize: Pair<Int, Int> = Pair(720, 400)

    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        for (id in ids) manager.updateAppWidget(id, build(context, id))
        WeatherWidgetWorker.schedule(context)
    }

    override fun onAppWidgetOptionsChanged(context: Context, manager: AppWidgetManager, id: Int, options: Bundle) {
        manager.updateAppWidget(id, build(context, id))
    }

    override fun onEnabled(context: Context) = WeatherWidgetWorker.schedule(context)

    override fun onDeleted(context: Context, ids: IntArray) {
        val data = WidgetData(context)
        for (id in ids) data.deleteConfig(id)
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        if (intent.action == ACTION_REFRESH) {
            WeatherWidgetWorker.refreshNow(context)
        }
    }

    /** Short name used by the settings screen ("small", "4x1", "4x2", "clock"). */
    abstract val kind: String

    open fun build(context: Context, id: Int): RemoteViews {
        val data = WidgetData(context)
        val views = RemoteViews(context.packageName, layout)
        val config = data.config(id)
        val key = data.placeKey(id)
        val s = data.snapshot(key)

        val open = PendingIntent.getActivity(
            context, 0, Intent(context, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        views.setOnClickPendingIntent(R.id.widget_root, open)
        val refresh = PendingIntent.getBroadcast(
            context, 1, Intent(context, javaClass).setAction(ACTION_REFRESH),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        views.setOnClickPendingIntent(R.id.widget_refresh, refresh)

        if (s == null) {
            views.setViewVisibility(R.id.widget_content, View.GONE)
            views.setViewVisibility(R.id.widget_empty, View.VISIBLE)
            return views
        }
        views.setViewVisibility(R.id.widget_content, View.VISIBLE)
        views.setViewVisibility(R.id.widget_empty, View.GONE)

        // "Pokaż zdjęcie" off: a plain translucent background, or none at
        // all for a 1×1 with "Pokaż tło" off.
        val photo = config.photo
        views.setViewVisibility(R.id.widget_bg, if (photo) View.VISIBLE else View.GONE)
        views.setViewVisibility(R.id.widget_shade, if (photo) View.VISIBLE else View.GONE)
        views.setInt(
            R.id.widget_root, "setBackgroundResource",
            when {
                photo -> R.drawable.widget_frame
                config.background -> R.drawable.widget_frame_plain
                else -> 0
            },
        )
        if (photo) {
            val bg = data.background(key, bgSize.first, bgSize.second)
            if (bg != null) views.setImageViewBitmap(R.id.widget_bg, bg)
            else views.setImageViewResource(R.id.widget_bg, R.drawable.widget_placeholder)
        }

        views.setTextViewText(R.id.widget_location, s.optString("name"))
        views.setTextViewText(R.id.widget_temperature, "${s.optInt("temp")}°")
        // Every layout has widget_description (hidden in the 1×1), so this is safe.
        views.setTextViewText(R.id.widget_description, s.optString("desc"))
        val icon = data.iconRes(s.optString("icon"))
        if (icon != 0) views.setImageViewResource(R.id.widget_icon, icon)
        bindExtra(context, views, s, config, if (photo) data.credit(key) ?: "" else "")
        return views
    }

    /** Subclasses fill views that only exist in their layout. */
    open fun bindExtra(context: Context, views: RemoteViews, s: JSONObject, config: WidgetConfig, credit: String) {}

    companion object {
        const val ACTION_REFRESH = "pl.piekielko.pogoda.widget.REFRESH"

        val all = listOf(
            WeatherWidgetSmall::class.java,
            WeatherWidget4x1::class.java,
            WeatherWidget4x2::class.java,
            WeatherWidgetClock::class.java,
        )

        /** Re-renders every placed widget from the stored data. */
        fun updateAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            for (cls in all) {
                val ids = manager.getAppWidgetIds(ComponentName(context, cls))
                if (ids.isEmpty()) continue
                val provider = cls.getDeclaredConstructor().newInstance()
                for (id in ids) manager.updateAppWidget(id, provider.build(context, id))
            }
        }

        /** Placed widgets as (id, kind). */
        fun placed(context: Context): List<Pair<Int, String>> {
            val manager = AppWidgetManager.getInstance(context)
            return all.flatMap { cls ->
                val kind = cls.getDeclaredConstructor().newInstance().kind
                manager.getAppWidgetIds(ComponentName(context, cls)).map { Pair(it, kind) }
            }
        }

        /** Kind of one widget, or null if it isn't ours. */
        fun kindOf(context: Context, id: Int): String? {
            val name = AppWidgetManager.getInstance(context).getAppWidgetInfo(id)?.provider?.className ?: return null
            return all.firstOrNull { it.name == name }?.getDeclaredConstructor()?.newInstance()?.kind
        }

        /** Re-renders one widget. */
        fun update(context: Context, id: Int) {
            val name = AppWidgetManager.getInstance(context).getAppWidgetInfo(id)?.provider?.className ?: return
            val cls = all.firstOrNull { it.name == name } ?: return
            AppWidgetManager.getInstance(context).updateAppWidget(id, cls.getDeclaredConstructor().newInstance().build(context, id))
        }

        fun anyPlaced(context: Context): Boolean {
            val manager = AppWidgetManager.getInstance(context)
            return all.any { manager.getAppWidgetIds(ComponentName(context, it)).isNotEmpty() }
        }

        /** "GMT+01:00"-style zone for TextClock, from the stored UTC offset. */
        fun zoneFor(offsetSeconds: Int): String {
            val m = offsetSeconds / 60
            val sign = if (m < 0) "-" else "+"
            val a = kotlin.math.abs(m)
            return "GMT$sign%02d:%02d".format(a / 60, a % 60)
        }
    }
}

class WeatherWidgetSmall : BaseWeatherWidget() {
    override val kind = "small"
    override val layout = R.layout.widget_small
    override val bgSize = Pair(300, 300)
}

class WeatherWidget4x1 : BaseWeatherWidget() {
    override val kind = "4x1"
    override val layout = R.layout.widget_4x1
    override val bgSize = Pair(800, 200)
}

class WeatherWidget4x2 : BaseWeatherWidget() {
    override val kind = "4x2"
    override val layout = R.layout.widget_4x2
    override val bgSize = Pair(800, 440)

    override fun bindExtra(context: Context, views: RemoteViews, s: JSONObject, config: WidgetConfig, credit: String) {
        // Local time at the location, plus the zone abbreviation.
        views.setString(R.id.widget_time, "setTimeZone", zoneFor(s.optInt("offset")))
        views.setTextViewText(R.id.widget_tz, s.optString("tz"))
        views.setTextViewText(R.id.widget_credit, credit)
        views.setTextViewText(R.id.widget_hilo, "↑ ${s.optInt("hi")}°   ↓ ${s.optInt("lo")}°")
        views.setViewVisibility(R.id.widget_hilo, if (config.hiLo) View.VISIBLE else View.GONE)
    }
}

class WeatherWidgetClock : BaseWeatherWidget() {
    override val kind = "clock"
    override val layout = R.layout.widget_clock
    override val bgSize = Pair(800, 440)

    override fun bindExtra(context: Context, views: RemoteViews, s: JSONObject, config: WidgetConfig, credit: String) {
        views.setTextViewText(R.id.widget_credit, credit)
    }
}
