import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/geofence_zones_map.dart';
import 'package:geofence_demo/features/geofence/presentation/zone_draft.dart';
import 'package:latlong2/latlong.dart';

void main() {
  GeofenceZone zone(String id, String name, double lat, double lon) => GeofenceZone(
    id: id,
    name: name,
    latitude: lat,
    longitude: lon,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026, 10, 9),
  );

  final zones = [zone('z_1', 'Дом', 41.3111, 69.2797), zone('z_2', 'Работа', 41.3111, 69.3600)];

  // No tiles: a TileLayer would hit the network (400 in flutter_test).
  Future<void> pump(
    WidgetTester tester, {
    ZoneDraft? draft,
    ValueChanged<GeofenceZone>? onZoneTap,
    ValueChanged<LatLng>? onMapTap,
    List<({LatLng from, LatLng to})> routeLines = const [],
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 400,
          height: 600,
          child: GeofenceZonesMap(
            zones: zones,
            draft: draft,
            onZoneTap: onZoneTap,
            onMapTap: onMapTap,
            routeLines: routeLines,
            initialCenter: const LatLng(41.3111, 69.3200),
            showTiles: false,
          ),
        ),
      ),
    ),
  );

  testWidgets('shows labels of both zones', (tester) async {
    await pump(tester);

    expect(find.text('Дом'), findsOneWidget);
    expect(find.text('Работа'), findsOneWidget);
  });

  testWidgets('draft has its own marker and label', (tester) async {
    await pump(tester, draft: const ZoneDraft(center: LatLng(41.3111, 69.3200), radiusMeters: 150));

    expect(find.byKey(const ValueKey('draft-marker')), findsOneWidget);
    expect(find.text('Новая зона'), findsOneWidget);
  });

  testWidgets('tap on a zone marker calls onZoneTap', (tester) async {
    GeofenceZone? tapped;
    LatLng? mapTappedAt;
    await pump(tester, onZoneTap: (z) => tapped = z, onMapTap: (p) => mapTappedAt = p);

    await tester.tap(find.byKey(const ValueKey('zone-marker-z_1')));
    await tester.pumpAndSettle(const Duration(milliseconds: 300));

    expect(tapped?.id, 'z_1');
    expect(mapTappedAt, isNull);
  });

  testWidgets('without onZoneTap a marker tap reaches the map', (tester) async {
    LatLng? tappedAt;
    await pump(tester, onMapTap: (p) => tappedAt = p);

    await tester.tap(find.byKey(const ValueKey('zone-marker-z_1')));
    // flutter_map waits out the double-tap window before reporting a tap.
    await tester.pumpAndSettle(const Duration(milliseconds: 300));

    expect(tappedAt, isNotNull);
  });

  testWidgets('no tile layer without tiles', (tester) async {
    await pump(tester);

    expect(find.byType(TileLayer), findsNothing);
  });

  testWidgets('route lines are drawn as a polyline layer', (tester) async {
    await pump(tester, routeLines: [(from: const LatLng(41.3111, 69.2797), to: const LatLng(41.3111, 69.36))]);

    expect(find.byType(PolylineLayer), findsOneWidget);
  });

  testWidgets('no polyline layer without routes', (tester) async {
    await pump(tester);

    expect(find.byType(PolylineLayer), findsNothing);
  });
}
