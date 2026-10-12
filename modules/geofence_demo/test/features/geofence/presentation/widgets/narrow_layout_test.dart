import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/route_suggestions.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/routes_panel.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/zone_draft_panel.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/zones_panel.dart';
import 'package:geofence_demo/features/geofence/presentation/zone_draft.dart';
import 'package:latlong2/latlong.dart';

/// 320 dp wide bottom panel at text scale 1.3: no overflow.
void main() {
  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026, 10, 9),
  );

  Future<void> pumpNarrow(WidgetTester tester, Widget child) => tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
        child: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: 320, height: 240, child: child),
          ),
        ),
      ),
    ),
  );

  testWidgets('ZonesPanel with long names', (tester) async {
    await pumpNarrow(
      tester,
      ZonesPanel(
        zones: [zone('z_1', 'Очень длинное название зоны для проверки'), zone('z_2', 'Работа'), zone('z_3', 'Дача')],
        unregisteredZoneIds: const {'z_3'},
        maxZones: 20,
        canAdd: true,
        onAdd: () {},
        onRename: (_) {},
        onDelete: (_) {},
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('ZonesPanel at the limit', (tester) async {
    await pumpNarrow(
      tester,
      ZonesPanel(
        zones: [for (var i = 0; i < 20; i++) zone('z_$i', 'Зона $i')],
        maxZones: 20,
        canAdd: false,
        onAdd: () {},
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('ZonesPanel empty state', (tester) async {
    await pumpNarrow(tester, ZonesPanel(zones: const [], maxZones: 20, canAdd: true, onAdd: () {}));

    expect(tester.takeException(), isNull);
  });

  testWidgets('ZoneDraftPanel', (tester) async {
    await pumpNarrow(
      tester,
      ZoneDraftPanel(
        draft: const ZoneDraft(center: LatLng(41.3, 69.2), radiusMeters: 150),
        onRadiusChanged: (_) {},
        onCancel: () {},
        onSave: () {},
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('RoutesPanel with suggestions and long names', (tester) async {
    const longName = 'Очень длинное название зоны для проверки';
    RouteSuggestion suggestion(String from, String to) => RouteSuggestion(
      fromZoneId: from,
      toZoneId: to,
      count: 12,
      lastAt: DateTime.utc(2026, 10, 12),
      typicalDuration: const Duration(minutes: 65),
    );

    await pumpNarrow(
      tester,
      RoutesPanel(
        routes: [
          for (var i = 0; i < 5; i++)
            GeofenceRoute(
              id: 'r_$i',
              fromZoneId: 'z_1',
              toZoneId: 'z_$i',
              name: i.isEven ? null : 'Маршрут с длинным названием номер $i',
              createdAt: DateTime.utc(2026),
            ),
        ],
        suggestions: [suggestion('z_1', 'z_2'), suggestion('z_2', 'z_3')],
        routeName: (r) => r.name ?? '$longName → $longName',
        routeSubtitle: (r) => r.name == null ? null : '$longName → $longName',
        suggestionTitle: (_) => '$longName → $longName',
        maxRoutes: 20,
        canAdd: true,
        onAdd: () {},
        zoneCount: 3,
        onRename: (_) {},
        onDelete: (_) {},
        onAcceptSuggestion: (_) {},
        onDismissSuggestion: (_) {},
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
