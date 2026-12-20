import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/data/api/alerts_api.dart';
import 'package:pogoda/data/api/open_meteo_api.dart';
import 'package:pogoda/data/api/photo_api.dart';
import 'package:pogoda/data/repositories/photo_repository.dart';
import 'package:pogoda/domain/alert.dart';
import 'package:pogoda/domain/location.dart';
import 'package:pogoda/domain/photo.dart';
import 'package:pogoda/presentation/cards/precipitation_card.dart';

import 'forecast_fixture.dart';

const krakow = Place(
  id: '3094802',
  name: 'Kraków',
  latitude: 50.06,
  longitude: 19.94,
  admin1: 'Małopolskie',
  admin2: 'Kraków',
  countryCode: 'PL',
);

Map<String, dynamic> warning(String area, {String expires = '2026-12-17T10:00:00+01:00', String lang = 'pl'}) => {
  'alert': {
    'identifier': 'id-$area',
    'sent': '2026-12-16T12:00:00+01:00',
    'info': [
      {
        'language': 'en-GB',
        'event': 'Yellow fog warning',
        'headline': 'Yellow fog warning',
        'severity': 'Moderate',
        'area': [
          {'areaDesc': area},
        ],
        'expires': expires,
      },
      {
        'language': lang,
        'event': 'Żółty alert na gęsta mgła',
        'headline': 'Żółty alert na gęsta mgła',
        'description': 'Gęste mgły',
        'severity': 'Moderate',
        'senderName': 'IMGW-PIB',
        'onset': '2026-12-16T22:00:00+01:00',
        'expires': expires,
        'area': [
          {'areaDesc': area},
        ],
      },
    ],
  },
};

void main() {
  final now = DateTime.utc(2026, 12, 16, 20);

  group('MeteoAlarm matching', () {
    test('matches the district, prefers Polish text', () {
      final j = {
        'warnings': [
          warning('województwo małopolskie powiat Kraków'),
          warning('województwo śląskie powiat Bielsko-Biała'),
        ],
      };
      final a = AlertsApi.parseMeteoAlarm(j, krakow, now);
      expect(a, hasLength(1));
      expect(a.single.event, 'Żółty alert: gęsta mgła');
      expect(a.single.severity, AlertSeverity.moderate);
      expect(a.single.source, 'IMGW-PIB');
    });

    test('skips expired warnings', () {
      final j = {
        'warnings': [warning('województwo małopolskie powiat Kraków', expires: '2026-12-16T10:00:00+01:00')],
      };
      expect(AlertsApi.parseMeteoAlarm(j, krakow, now), isEmpty);
    });

    test('falls back to English and de-duplicates', () {
      final w = warning('powiat Kraków', lang: 'de');
      final j = {
        'warnings': [w, w],
      };
      final a = AlertsApi.parseMeteoAlarm(j, krakow, now);
      expect(a, hasLength(1));
      expect(a.single.event, 'Yellow fog warning');
    });

    test('severity names', () {
      expect(AlertsApi.severityFrom('Extreme'), AlertSeverity.extreme);
      expect(AlertsApi.severityFrom(null), AlertSeverity.unknown);
    });
  });

  test('IMGW alert titles are made grammatical', () {
    expect(AlertsApi.tidyTitle('Żółty alert na gęsta mgła'), 'Żółty alert: gęsta mgła');
    expect(AlertsApi.tidyTitle('Pomarańczowy alert na Silny wiatr'), 'Pomarańczowy alert: silny wiatr');
    expect(AlertsApi.tidyTitle('Burze z gradem'), 'Burze z gradem');
  });

  group('photo choice', () {
    test('season by hemisphere', () {
      expect(PhotoRepository.seasonFor(DateTime(2026, 12, 16), 50), 'winter');
      expect(PhotoRepository.seasonFor(DateTime(2026, 12, 16), -33), 'summer');
      expect(PhotoRepository.seasonFor(DateTime(2026, 4, 1), 50), 'spring');
      expect(PhotoRepository.seasonFor(DateTime(2026, 10, 1), 50), 'autumn');
    });

    test('query follows weather and time of day', () {
      final day = OpenMeteoApi.parseForecast(forecastJson(code: 71), DateTime.utc(2026, 12, 16, 11));
      final q = PhotoRepository.queryFor(krakow, day);
      expect(q.weatherWords.first, 'snow');
      expect(q.season, 'winter');
      expect(q.key, '3094802|snow|winter|${q.daypart}');

      final night = OpenMeteoApi.parseForecast(forecastJson(code: 0, isDay: 0), DateTime.utc(2026, 12, 16, 11));
      final qn = PhotoRepository.queryFor(krakow, night);
      if (qn.daypart == 'night') expect(qn.weatherWords.first, 'night');
    });

    PhotoCandidate cand(String text, {int w = 1600, int h = 1067}) => PhotoCandidate(
      photo: BackgroundPhoto(url: 'u/$text', author: 'a', source: 'flickr'),
      text: text,
      width: w,
      height: h,
    );

    test('score prefers place + weather + season, punishes mismatches', () {
      const q = PhotoQuery(place: krakow, weatherWords: ['snow', 'winter', 'snowy'], season: 'winter', daypart: 'day');
      final good = PhotoApi.score(cand('krakow old town snow winter'), q);
      final summer = PhotoApi.score(cand('krakow summer sunny'), q);
      final night = PhotoApi.score(cand('krakow snow night lights'), q);
      final small = PhotoApi.score(cand('krakow snow winter', w: 400, h: 300), q);
      final selfie = PhotoApi.score(cand('krakow snow winter selfie'), q);
      expect(good, greaterThan(summer));
      expect(good, greaterThan(night));
      expect(good, greaterThan(small));
      expect(good, greaterThan(selfie));
    });

    test('city match ignores Polish diacritics', () {
      const q = PhotoQuery(place: krakow, weatherWords: ['clouds'], season: 'winter', daypart: 'day');
      expect(PhotoApi.score(cand('kraków'), q), PhotoApi.score(cand('krakow'), q));
      expect(PhotoApi.score(cand('krakow'), q), greaterThan(PhotoApi.score(cand('warsaw'), q)));
    });
  });

  group('precipitation periods', () {
    test('four values in 0..100', () {
      final f = OpenMeteoApi.parseForecast(forecastJson(), DateTime.now().toUtc());
      final p = PrecipitationCard.periods(f);
      expect(p, hasLength(4));
      expect(p.every((v) => v >= 0 && v <= 100), isTrue);
    });
  });

  test('search label', () {
    expect(krakow.searchLabel, 'Kraków, Małopolskie, PL');
  });
}
