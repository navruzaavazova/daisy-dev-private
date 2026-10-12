import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/route_texts.dart';

void main() {
  test('formatRouteDuration', () {
    expect(formatRouteDuration(Duration.zero), 'меньше чем за минуту');
    expect(formatRouteDuration(const Duration(seconds: 29)), 'меньше чем за минуту');
    expect(formatRouteDuration(const Duration(seconds: 30)), 'за 1 мин');
    expect(formatRouteDuration(const Duration(minutes: 23)), 'за 23 мин');
    expect(formatRouteDuration(const Duration(minutes: 60)), 'за 1 ч');
    expect(formatRouteDuration(const Duration(minutes: 65)), 'за 1 ч 5 мин');
  });

  test('routeCompletedTitle with and without a name', () {
    expect(
      routeCompletedTitle('Дом → Работа', const Duration(minutes: 23)),
      'Маршрут «Дом → Работа» пройден за 23 мин',
    );
    expect(routeCompletedTitle(null, const Duration(minutes: 23)), 'Маршрут пройден за 23 мин');
  });

  test('timesText', () {
    expect(timesText(3), '3 раза');
    expect(timesText(4), '4 раза');
    expect(timesText(5), '5 раз');
    expect(timesText(11), '11 раз');
    expect(timesText(21), '21 раз');
    expect(timesText(22), '22 раза');
    expect(timesText(112), '112 раз');
  });
}
