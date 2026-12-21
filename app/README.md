# pogoda.piekielko.pl

A Flutter weather app that recreates the layout and features of the
classic Yahoo Weather 1.64.1 (Android). Icons and fonts are redrawn look-alikes;
no Yahoo assets, fonts or logos are used. UI languages: Polish (main) plus the
same 54 languages as the original.

Not affiliated with, endorsed by or connected to Yahoo. "Yahoo" is a trademark of
its owner and is used here only to describe what this app looks like.

## Download
Ready-made builds are on the [Releases page](https://github.com/orzechowskilukasz/youwouldnotbelieveitisnotyahooweather/releases/latest).

- **Android** — download `Pogoda-…-android-universal.apk` on your phone, open it and
  allow "Install unknown apps" when asked. Works on all phones and emulators (arm64, armv7, x86_64).
- **iPhone** — `Pogoda-…-ios-unsigned.ipa` is not signed (there is no App Store version),
  so iOS will not install it directly. Sideload it with a tool that signs it using your
  own free Apple ID, such as [AltStore](https://altstore.io) or
  [Sideloadly](https://sideloadly.io). With a free Apple ID the app has to be re-signed every 7 days.

## Features
- One page per place, swiped horizontally: current location plus saved cities.
- Full-screen background photo matched to the place, weather, season and time of day
  (Openverse / Flickr public feed / Wikimedia Commons), with author credit. The photo
  blurs as you scroll.
- Cards: Prognoza (24 h strip + 5/10 days), Szczegóły, Opad, Wiatr i ciśnienie
  (animated turbines), Mapa (OSM + RainViewer radar), Słońce i księżyc.
  Cards can be reordered by long-press.
- Severe weather alerts: MeteoAlarm (Europe, incl. IMGW for Poland) and NWS (US).
- Menu: edit/reorder locations, settings (°C/°F, mobile data limit).
- Home-screen widgets: 1×1, 4×1, 4×2 (local time + hi/lo) and 4×2 clock. The
  photo comes from the app, and the data refreshes hourly in the background.

## Architecture
`lib/domain` (models) → `lib/data` (APIs + repositories, cached offline) →
`lib/presentation` (Riverpod providers, screens, cards, painters).
`lib/widgets_sync` passes data to the native widgets in
`android/app/src/main/kotlin/pl/piekielko/pogoda/widget`.

Data: Open-Meteo forecast + air quality (CC BY 4.0, no key), Open-Meteo
geocoding, MeteoAlarm, api.weather.gov, OpenStreetMap tiles, RainViewer.

## Build
```sh
flutter test test/unit
flutter build apk --release --target-platform android-arm64
```
Regenerate widget icon PNGs after changing `weather_icon.dart`:
`ICON_OUT=android/app/src/main/res/drawable-nodpi flutter test test/tools/render_icons_test.dart`.
