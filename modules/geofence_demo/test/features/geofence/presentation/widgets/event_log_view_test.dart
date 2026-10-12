import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/route_completion.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/event_log_view.dart';

void main() {
  GeofenceLogEntry entry({
    GeofenceLogType type = GeofenceLogType.enter,
    String? zoneId = 'z_1',
    String? zoneName = 'Дом',
    double? latitude,
    double? longitude,
  }) => GeofenceLogEntry(
    type: type,
    timestamp: DateTime(2026, 10, 9, 12, 30),
    zoneId: zoneId,
    zoneName: zoneName,
    latitude: latitude,
    longitude: longitude,
  );

  Future<void> pump(WidgetTester tester, List<GeofenceLogEntry> entries) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: EventLogView(entries: entries)),
    ),
  );

  test('eventLogTitle covers enter/exit with and without name', () {
    expect(eventLogTitle(entry()), 'Вход в зону «Дом»');
    expect(eventLogTitle(entry(type: GeofenceLogType.exit)), 'Выход из зоны «Дом»');
    expect(eventLogTitle(entry(zoneName: null)), 'Вход в неизвестную зону');
    expect(eventLogTitle(entry(type: GeofenceLogType.exit, zoneName: null)), 'Выход из неизвестной зоны');
  });

  testWidgets('shows zone name', (tester) async {
    await pump(tester, [entry()]);

    expect(find.text('Вход в зону «Дом»'), findsOneWidget);
  });

  testWidgets('legacy entry is an unknown zone', (tester) async {
    await pump(tester, [entry(zoneId: null, zoneName: null)]);

    expect(find.text('Вход в неизвестную зону'), findsOneWidget);
  });

  testWidgets('zone without name snapshot is an unknown zone', (tester) async {
    await pump(tester, [entry(type: GeofenceLogType.exit, zoneId: 'z_9', zoneName: null)]);

    expect(find.text('Выход из неизвестной зоны'), findsOneWidget);
  });

  testWidgets('coordinates in subtitle', (tester) async {
    await pump(tester, [entry(latitude: 41.31111, longitude: 69.27972)]);

    expect(find.text('41.31111, 69.27972'), findsOneWidget);
  });

  testWidgets('empty log', (tester) async {
    await pump(tester, const []);

    expect(find.text('Событий пока нет'), findsOneWidget);
  });

  group('route completions', () {
    RouteCompletion completion({String? name = 'Дом → Работа'}) => RouteCompletion(
      routeId: 'r_1',
      routeName: name,
      fromZoneId: 'z_1',
      toZoneId: 'z_2',
      departedAt: DateTime(2026, 10, 9, 12, 7),
      arrivedAt: DateTime(2026, 10, 9, 12, 30),
    );

    Future<void> pumpMixed(WidgetTester tester, List<RouteCompletion> completions) => tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EventLogView(
            entries: [entry(type: GeofenceLogType.exit)],
            completions: completions,
          ),
        ),
      ),
    );

    testWidgets('completion row with name and duration', (tester) async {
      await pumpMixed(tester, [completion()]);

      expect(find.text('Маршрут «Дом → Работа» пройден'), findsOneWidget);
      expect(find.text('за 23 мин'), findsOneWidget);
      expect(find.text('09.10 12:30:00'), findsNWidgets(2));
      expect(find.text('Выход из зоны «Дом»'), findsOneWidget);
      // Same time: the completion is above the zone event.
      expect(
        tester.getTopLeft(find.text('Маршрут «Дом → Работа» пройден')).dy,
        lessThan(tester.getTopLeft(find.text('Выход из зоны «Дом»')).dy),
      );
    });

    testWidgets('completion without a name', (tester) async {
      await pumpMixed(tester, [completion(name: null)]);

      expect(find.text('Маршрут пройден'), findsOneWidget);
    });

    testWidgets('empty feed', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: EventLogView(entries: [], completions: []),
          ),
        ),
      );

      expect(find.text('Событий пока нет'), findsOneWidget);
    });
  });

  testWidgets('UTC timestamps are shown in local time', (tester) async {
    final utc = DateTime.utc(2026, 10, 9, 7, 30);
    final format = DateFormat('dd.MM HH:mm:ss');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: EventLogView(
            entries: [GeofenceLogEntry(type: GeofenceLogType.enter, timestamp: utc, zoneId: 'z_1', zoneName: 'Дом')],
            completions: [
              RouteCompletion(
                routeId: 'r_1',
                fromZoneId: 'z_0',
                toZoneId: 'z_1',
                departedAt: utc.subtract(const Duration(minutes: 5)),
                arrivedAt: utc,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text(format.format(utc.toLocal())), findsNWidgets(2));
  });
}
