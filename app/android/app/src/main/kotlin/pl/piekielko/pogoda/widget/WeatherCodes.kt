package pl.piekielko.pogoda.widget

import android.content.Context
import pl.piekielko.pogoda.R

/** Port of `lib/domain/condition.dart` (WMO weather code → icon / text). */
object WeatherCodes {
    fun iconName(code: Int, isDay: Boolean): String {
        val base = when (code) {
            0 -> "clear"
            1 -> "mostly_clear"
            2 -> "partly_cloudy"
            3 -> "cloudy"
            45, 48 -> "fog"
            51, 53, 55 -> "drizzle"
            56, 57, 66, 67 -> "freezing_rain"
            61, 63 -> "rain"
            65 -> "heavy_rain"
            80, 81, 82 -> "showers"
            71, 73, 77 -> "snow"
            75, 86 -> "heavy_snow"
            85 -> "sleet"
            95 -> "thunder"
            96, 99 -> "hail"
            else -> "cloudy"
        }
        val dayNight = setOf("clear", "mostly_clear", "partly_cloudy", "showers")
        return if (base in dayNight) base + if (isDay) "_day" else "_night" else base
    }

    /** Description in the device language (res/values-XX/strings_l10n.xml, generated). */
    fun description(context: Context, code: Int, isDay: Boolean): String = context.getString(
        when (code) {
            0 -> if (isDay) R.string.cond_sunny else R.string.cond_clear
            1 -> if (isDay) R.string.cond_mostly_sunny else R.string.cond_mostly_clear
            2 -> R.string.cond_partly_cloudy
            3 -> R.string.cond_cloudy
            45 -> R.string.cond_fog
            48 -> R.string.cond_rime
            51 -> R.string.cond_light_drizzle
            53 -> R.string.cond_drizzle
            55 -> R.string.cond_dense_drizzle
            56, 57 -> R.string.cond_freezing_drizzle
            61 -> R.string.cond_light_rain
            63 -> R.string.cond_rain
            65 -> R.string.cond_heavy_rain
            66, 67 -> R.string.cond_freezing_rain
            71 -> R.string.cond_light_snow
            73 -> R.string.cond_snow
            75 -> R.string.cond_heavy_snow
            77 -> R.string.cond_snow_grains
            80 -> R.string.cond_light_showers
            81 -> R.string.cond_showers
            82 -> R.string.cond_violent_showers
            85 -> R.string.cond_light_snow_showers
            86 -> R.string.cond_snow_showers
            95 -> R.string.cond_thunder
            96, 99 -> R.string.cond_thunder_hail
            else -> R.string.cond_cloudy
        },
    )
}
