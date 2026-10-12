import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/zones_panel.dart';

void main() {
  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026, 10, 9),
  );

  Future<void> pump(
    WidgetTester tester, {
    required List<GeofenceZone> zones,
    bool canAdd = true,
    VoidCallback? onAdd,
  }) => tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ZonesPanel(zones: zones, maxZones: 20, canAdd: canAdd, onAdd: onAdd ?? () {}),
      ),
    ),
  );

  // Flutter 3.35: FilledButton.tonalIcon builds a private FilledButton subclass, and
  // widgetWithText matches the exact runtimeType, so match by `is` instead.
  Finder addButton() =>
      find.ancestor(of: find.text('Добавить'), matching: find.byWidgetPredicate((w) => w is FilledButton));

  testWidgets('empty state', (tester) async {
    await pump(tester, zones: const []);

    expect(find.textContaining('Зон пока нет'), findsOneWidget);
    expect(find.text('Зоны: 0 из 20'), findsOneWidget);
  });

  testWidgets('counter and add button', (tester) async {
    var added = 0;
    await pump(tester, zones: [zone('z_1', 'Дом'), zone('z_2', 'Работа'), zone('z_3', 'Дача')], onAdd: () => added++);

    expect(find.text('Зоны: 3 из 20'), findsOneWidget);
    await tester.tap(addButton());
    expect(added, 1);
  });

  testWidgets('limit disables add and shows hint', (tester) async {
    await pump(tester, zones: [for (var i = 0; i < 20; i++) zone('z_$i', 'Зона $i')], canAdd: false);

    expect(tester.widget<FilledButton>(addButton()).onPressed, isNull);
    expect(find.text('Достигнут лимит: 20 зон. Удалите зону, чтобы добавить новую.'), findsOneWidget);
  });
}
