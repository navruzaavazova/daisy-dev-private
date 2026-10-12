import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/route_completion.dart';

void main() {
  final completion = RouteCompletion(
    routeId: 'r_1',
    routeName: 'Дом → Работа',
    fromZoneId: 'z_a',
    toZoneId: 'z_b',
    departedAt: DateTime.utc(2026, 10, 12, 8),
    arrivedAt: DateTime.utc(2026, 10, 12, 8, 23),
  );

  test('round-trips through JSON', () {
    final json = completion.toJson();

    expect(json.keys, unorderedEquals(['routeId', 'routeName', 'from', 'to', 'departedAt', 'arrivedAt']));
    expect(RouteCompletion.fromJson(json), completion);
  });

  test('round-trips without a name', () {
    final unnamed = RouteCompletion(
      routeId: 'r_1',
      fromZoneId: 'z_a',
      toZoneId: 'z_b',
      departedAt: DateTime.utc(2026, 10, 12, 8),
      arrivedAt: DateTime.utc(2026, 10, 12, 8, 23),
    );
    final json = unnamed.toJson();

    expect(json.containsKey('routeName'), isFalse);
    expect(RouteCompletion.fromJson(json), unnamed);
  });

  test('duration is never negative', () {
    expect(completion.duration, const Duration(minutes: 23));
    final overlap = RouteCompletion(
      routeId: 'r_1',
      fromZoneId: 'z_a',
      toZoneId: 'z_b',
      departedAt: DateTime.utc(2026, 10, 12, 8, 15),
      arrivedAt: DateTime.utc(2026, 10, 12, 8, 10),
    );

    expect(overlap.duration, Duration.zero);
  });

  test('equality compares moments, not time zones', () {
    final local = RouteCompletion(
      routeId: 'r_1',
      routeName: 'Дом → Работа',
      fromZoneId: 'z_a',
      toZoneId: 'z_b',
      departedAt: completion.departedAt.toLocal(),
      arrivedAt: completion.arrivedAt.toLocal(),
    );

    expect(local, completion);
    expect(local.hashCode, completion.hashCode);
  });
}
