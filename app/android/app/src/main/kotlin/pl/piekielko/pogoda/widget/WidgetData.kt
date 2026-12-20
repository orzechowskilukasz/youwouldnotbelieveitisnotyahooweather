package pl.piekielko.pogoda.widget

import android.content.Context
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import org.json.JSONObject
import java.io.File

/** One widget's settings. */
data class WidgetConfig(
    /** Place key (see [WidgetData]) or null for "the first page of the app". */
    val place: String? = null,
    /** "Pokaż zdjęcie": the location photo as background. */
    val photo: Boolean = true,
    /** "Pokaż tło" (1×1): translucent background when there is no photo. */
    val background: Boolean = true,
    /** "Pokaż temperaturę min./maks." (4×2). */
    val hiLo: Boolean = true,
) {
    fun toJson(): JSONObject = JSONObject().apply {
        put("place", place ?: JSONObject.NULL)
        put("photo", photo)
        put("background", background)
        put("hilo", hiLo)
    }

    companion object {
        fun fromJson(j: JSONObject?): WidgetConfig = if (j == null) WidgetConfig() else WidgetConfig(
            place = if (j.isNull("place")) null else j.optString("place"),
            photo = j.optBoolean("photo", true),
            background = j.optBoolean("background", true),
            hiLo = j.optBoolean("hilo", true),
        )
    }
}

/**
 * Read side of the data written by `HomeWidgetSync` (Dart) and by
 * [WeatherWidgetWorker]. Everything lives in the home_widget preferences:
 *
 *   w_unit "c"/"f", w_first = key of the app's first page,
 *   w_snap_<key> forecast snapshot (JSON, with lat/lon) of each place,
 *   w_bg_<key> photo file, w_credit_<key> its credit,
 *   wc_<widgetId> the widget's [WidgetConfig].
 */
class WidgetData(private val context: Context) {
    val prefs: SharedPreferences =
        context.getSharedPreferences("HomeWidgetPreferences", Context.MODE_PRIVATE)

    val fahrenheit: Boolean get() = prefs.getString("w_unit", "c") == "f"
    val firstKey: String? get() = prefs.getString("w_first", null)

    fun config(widgetId: Int): WidgetConfig = WidgetConfig.fromJson(
        prefs.getString("wc_$widgetId", null)?.let { try { JSONObject(it) } catch (_: Exception) { null } },
    )

    fun hasConfig(widgetId: Int): Boolean = prefs.contains("wc_$widgetId")

    fun saveConfig(widgetId: Int, c: WidgetConfig) {
        prefs.edit().putString("wc_$widgetId", c.toJson().toString()).apply()
    }

    fun deleteConfig(widgetId: Int) {
        prefs.edit().remove("wc_$widgetId").apply()
    }

    /** The place a widget shows: its own choice, else the app's first page. */
    fun placeKey(widgetId: Int): String? = config(widgetId).place ?: firstKey

    fun snapshot(key: String?): JSONObject? {
        val raw = (if (key == null) null else prefs.getString("w_snap_$key", null))
            ?: prefs.getString("w_snapshot", null) // written by versions before per-place data
            ?: return null
        return try { JSONObject(raw) } catch (_: Exception) { null }
    }

    fun saveSnapshot(key: String, json: JSONObject) {
        prefs.edit().putString("w_snap_$key", json.toString()).apply()
    }

    fun credit(key: String?): String? =
        (if (key == null) null else prefs.getString("w_credit_$key", null)) ?: prefs.getString("w_credit", null)

    fun iconRes(name: String?): Int {
        if (name == null) return 0
        return context.resources.getIdentifier("wi_$name", "drawable", context.packageName)
    }

    /** Background photo of a place scaled down to about [maxWidth] px (RemoteViews have a memory cap). */
    fun background(key: String?, maxWidth: Int, maxHeight: Int): Bitmap? {
        val path = (if (key == null) null else prefs.getString("w_bg_$key", null))
            ?: prefs.getString("w_bg", null) ?: return null
        val file = File(path)
        if (!file.exists()) return null
        val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeFile(path, bounds)
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null
        var sample = 1
        while (bounds.outWidth / (sample * 2) >= maxWidth && bounds.outHeight / (sample * 2) >= maxHeight) sample *= 2
        val decoded = BitmapFactory.decodeFile(path, BitmapFactory.Options().apply { inSampleSize = sample }) ?: return null
        return centerCrop(decoded, maxWidth, maxHeight)
    }

    private fun centerCrop(src: Bitmap, w: Int, h: Int): Bitmap {
        val target = w.toFloat() / h
        val ratio = src.width.toFloat() / src.height
        val (cw, ch) = if (ratio > target) Pair((src.height * target).toInt(), src.height)
        else Pair(src.width, (src.width / target).toInt())
        val x = (src.width - cw) / 2
        val y = (src.height - ch) / 2
        val cropped = Bitmap.createBitmap(src, x, y, cw.coerceAtLeast(1), ch.coerceAtLeast(1))
        return if (cropped.width > w) Bitmap.createScaledBitmap(cropped, w, (w / target).toInt(), true) else cropped
    }
}
