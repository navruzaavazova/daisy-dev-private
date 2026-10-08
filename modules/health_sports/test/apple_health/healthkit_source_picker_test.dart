import 'package:flutter_test/flutter_test.dart';
import 'package:health/health.dart';
import 'package:health_sports/health_sports.dart';

const _iphone = (id: 'com.apple.health.1A2B', name: 'iPhone (Navruza)');
const _watch = (id: 'com.apple.health.3C4D', name: 'Apple Watch (Navruza)');
const _garmin = (id: 'com.garmin.connect.mobile', name: 'Connect');
const _strava = (id: 'com.strava.stravaride', name: 'Strava');

HealthDataPoint _point(
  ({String id, String name}) source, {
  HealthDataType type = HealthDataType.STEPS,
  num value = 100,
}) {
  return HealthDataPoint(
    uuid: '${source.id}-$value',
    value: NumericHealthValue(numericValue: value),
    type: type,
    unit: HealthDataUnit.COUNT,
    dateFrom: DateTime(2026, 10, 7, 10),
    dateTo: DateTime(2026, 10, 7, 10, 15),
    sourcePlatform: HealthPlatformType.appleHealth,
    sourceDeviceId: '',
    sourceId: source.id,
    sourceName: source.name,
  );
}

void main() {
  test('пусто — источника нет', () {
    expect(pickPrimarySourceId(const []), isNull);
  });

  test('только iPhone — берём iPhone', () {
    expect(
      pickPrimarySourceId([_point(_iphone), _point(_iphone, value: 50)]),
      _iphone.id,
    );
  });

  test('Garmin приоритетнее iPhone, даже если шагов у него меньше', () {
    // Кейс заказчика: iPhone в кармане на велосипеде накрутил шаги, часы —
    // нет. Верим часам.
    final picked = pickPrimarySourceId([
      _point(_iphone, value: 22000),
      _point(_garmin, value: 11000),
    ]);

    expect(picked, _garmin.id);
  });

  test('Apple Watch опознаётся по имени и приоритетнее iPhone', () {
    final picked = pickPrimarySourceId([
      _point(_iphone, value: 9000),
      _point(_watch, value: 7000),
    ]);

    expect(picked, _watch.id);
  });

  test('среди нескольких носимых побеждает больший объём', () {
    final picked = pickPrimarySourceId([
      _point(_garmin, value: 11000),
      _point(_strava, value: 3000),
      _point(_iphone, value: 20000),
    ]);

    expect(picked, _garmin.id);
  });

  test('сон сравнивается длительностью, а не числом записей', () {
    // Приложение-будильник пишет ночь одной записью на 8 ч, Garmin — двумя
    // стадиями на 3 ч. Оба носимые по правилу, побеждает больше сна.
    final alarm = (id: 'com.sleepcycle.app', name: 'Sleep Cycle');
    HealthDataPoint sleep(
      ({String id, String name}) source,
      DateTime from,
      DateTime to,
    ) {
      return HealthDataPoint(
        uuid: '${source.id}-$from',
        value: NumericHealthValue(numericValue: 0),
        type: HealthDataType.SLEEP_ASLEEP,
        unit: HealthDataUnit.MINUTE,
        dateFrom: from,
        dateTo: to,
        sourcePlatform: HealthPlatformType.appleHealth,
        sourceDeviceId: '',
        sourceId: source.id,
        sourceName: source.name,
      );
    }

    final picked = pickPrimarySourceId([
      sleep(_garmin, DateTime(2026, 10, 7, 1), DateTime(2026, 10, 7, 2)),
      sleep(_garmin, DateTime(2026, 10, 7, 2), DateTime(2026, 10, 7, 4)),
      sleep(alarm, DateTime(2026, 10, 6, 23), DateTime(2026, 10, 7, 7)),
    ]);

    expect(picked, alarm.id);
  });

  test('несуммируемые типы сравниваются числом замеров', () {
    // Пульс: значение не объём, 1 замер 150 bpm не «больше» 3 замеров по 60.
    final picked = pickPrimarySourceId([
      _point(_garmin, type: HealthDataType.HEART_RATE, value: 60),
      _point(_garmin, type: HealthDataType.HEART_RATE, value: 61),
      _point(_garmin, type: HealthDataType.HEART_RATE, value: 62),
      _point(_strava, type: HealthDataType.HEART_RATE, value: 150),
    ]);

    expect(picked, _garmin.id);
  });
}
