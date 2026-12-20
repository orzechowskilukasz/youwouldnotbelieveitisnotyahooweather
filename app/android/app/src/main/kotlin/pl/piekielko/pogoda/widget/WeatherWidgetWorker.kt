package pl.piekielko.pogoda.widget

import android.content.Context
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.ExistingWorkPolicy
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.util.Locale
import java.util.concurrent.TimeUnit
import kotlin.math.roundToInt

/**
 * Refreshes the widget data from Open-Meteo while the app is closed
 * (every ~30 min, network required). Only current conditions and today's
 * high/low are updated; the photo stays until the app picks a new one.
 */
class WeatherWidgetWorker(context: Context, params: WorkerParameters) : CoroutineWorker(context, params) {

    override suspend fun doWork(): Result = withContext(Dispatchers.IO) {
        val data = WidgetData(applicationContext)
        // Every place some widget shows (each widget may have its own).
        val keys = BaseWeatherWidget.placed(applicationContext).mapNotNull { data.placeKey(it.first) }.toSet()
        var failed = false
        for (key in keys) {
            val snap = data.snapshot(key) ?: continue
            if (!snap.has("lat") || !snap.has("lon")) continue
            try {
                refresh(data, key, snap)
            } catch (e: Exception) {
                failed = true
            }
        }
        BaseWeatherWidget.updateAll(applicationContext)
        if (failed) Result.retry() else Result.success()
    }

    private fun refresh(data: WidgetData, key: String, snap: JSONObject) {
        val lat = snap.getDouble("lat")
        val lon = snap.getDouble("lon")
        val unit = if (data.fahrenheit) "&temperature_unit=fahrenheit" else ""
        val url = URL(
            String.format(
                Locale.US,
                "https://api.open-meteo.com/v1/forecast?latitude=%.4f&longitude=%.4f" +
                    "&current=temperature_2m,weather_code,is_day" +
                    "&daily=temperature_2m_max,temperature_2m_min&hourly=temperature_2m" +
                    "&forecast_days=2&timezone=auto%s",
                lat, lon, unit,
            ),
        )
        val conn = (url.openConnection() as HttpURLConnection).apply {
            connectTimeout = 15000
            readTimeout = 15000
            setRequestProperty("User-Agent", "pl.piekielko.pogoda/1.0 (personal weather app)")
        }
        val body = conn.inputStream.bufferedReader().use { it.readText() }
        conn.disconnect()
        val j = JSONObject(body)
        // Same rules as the app: a fresh report from a station within
        // 35 km and 250 m of height beats the model's "current", and the
        // low is the night's.
        val elevation = if (j.has("elevation")) j.optDouble("elevation") else null
        val obs = if (data.fahrenheit) null else nearestObservation(lat, lon, elevation)
        val cur = j.getJSONObject("current")
        val daily = j.getJSONObject("daily")
        val code = cur.optInt("weather_code")
        val isDay = cur.optInt("is_day", 1) == 1
        val temp = obs ?: cur.optDouble("temperature_2m")
        snap.put("temp", temp.roundToInt())
        snap.put("desc", WeatherCodes.description(applicationContext, code, isDay))
        snap.put("icon", WeatherCodes.iconName(code, isDay))
        snap.put("isDay", isDay)
        snap.put("hi", maxOf(daily.getJSONArray("temperature_2m_max").optDouble(0), temp).roundToInt())
        val lo = overnightLow(j.optJSONObject("hourly")) ?: daily.getJSONArray("temperature_2m_min").optDouble(0)
        snap.put("lo", lo.roundToInt())
        snap.put("offset", j.optInt("utc_offset_seconds"))
        snap.put("updated", System.currentTimeMillis())
        data.saveSnapshot(key, snap)
    }

    /** Min of today 19:00 … tomorrow 07:00 (hours 19..31 of the hourly list). */
    private fun overnightLow(hourly: JSONObject?): Double? {
        val t = hourly?.optJSONArray("temperature_2m") ?: return null
        var lo: Double? = null
        var n = 0
        for (i in 19..31) {
            if (i >= t.length() || t.isNull(i)) continue
            val v = t.optDouble(i)
            lo = if (lo == null) v else minOf(lo, v)
            n++
        }
        return if (n >= 10) lo else null
    }

    /**
     * Temperature (°C) of the nearest METAR within 35 km and 90 min from a
     * station no more than 250 m above or below the place, or null.
     */
    private fun nearestObservation(lat: Double, lon: Double, elevation: Double?): Double? = try {
        val dLon = 0.45 / kotlin.math.max(0.2, kotlin.math.cos(Math.toRadians(lat)))
        val url = URL(
            String.format(
                Locale.US,
                "https://aviationweather.gov/api/data/metar?bbox=%.3f,%.3f,%.3f,%.3f&format=json",
                lat - 0.45, lon - dLon, lat + 0.45, lon + dLon,
            ),
        )
        val conn = (url.openConnection() as HttpURLConnection).apply {
            connectTimeout = 10000
            readTimeout = 10000
            setRequestProperty("User-Agent", "pl.piekielko.pogoda/1.0 (personal weather app)")
        }
        val text = conn.inputStream.bufferedReader().use { it.readText() }
        conn.disconnect()
        val arr = org.json.JSONArray(text)
        val now = System.currentTimeMillis() / 1000
        var best: Pair<Double, Double>? = null
        for (i in 0 until arr.length()) {
            val r = arr.optJSONObject(i) ?: continue
            if (r.isNull("temp") || now - r.optLong("obsTime") > 90 * 60) continue
            val d = distanceKm(lat, lon, r.optDouble("lat"), r.optDouble("lon"))
            if (d > 35) continue
            if (elevation != null && !r.isNull("elev") && kotlin.math.abs(r.optDouble("elev") - elevation) > 250) continue
            if (best == null || d < best.first) best = Pair(d, r.optDouble("temp"))
        }
        best?.second
    } catch (e: Exception) {
        null
    }

    private fun distanceKm(a: Double, b: Double, c: Double, d: Double): Double {
        val r = 6371.0
        val dLat = Math.toRadians(c - a)
        val dLon = Math.toRadians(d - b)
        val h = kotlin.math.sin(dLat / 2).let { it * it } +
            kotlin.math.cos(Math.toRadians(a)) * kotlin.math.cos(Math.toRadians(c)) *
            kotlin.math.sin(dLon / 2).let { it * it }
        return 2 * r * kotlin.math.asin(kotlin.math.sqrt(h))
    }

    companion object {
        private const val PERIODIC = "pogoda_widget_periodic"
        private const val NOW = "pogoda_widget_now"

        private val network = Constraints.Builder().setRequiredNetworkType(NetworkType.CONNECTED).build()

        fun schedule(context: Context) {
            val req = PeriodicWorkRequestBuilder<WeatherWidgetWorker>(30, TimeUnit.MINUTES)
                .setConstraints(network)
                .build()
            WorkManager.getInstance(context).enqueueUniquePeriodicWork(PERIODIC, ExistingPeriodicWorkPolicy.KEEP, req)
        }

        fun refreshNow(context: Context) {
            val req = OneTimeWorkRequestBuilder<WeatherWidgetWorker>().setConstraints(network).build()
            WorkManager.getInstance(context).enqueueUniqueWork(NOW, ExistingWorkPolicy.REPLACE, req)
        }
    }
}
