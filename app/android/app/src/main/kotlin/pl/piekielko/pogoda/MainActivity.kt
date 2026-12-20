package pl.piekielko.pogoda

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import pl.piekielko.pogoda.widget.WidgetConfigChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // "Ustawienia widżetu" in the app's settings.
        WidgetConfigChannel.register(flutterEngine, this, launchId = null, isNew = false)
    }
}
