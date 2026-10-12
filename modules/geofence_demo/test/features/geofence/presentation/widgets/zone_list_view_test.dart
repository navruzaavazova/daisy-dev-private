import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/zone_list_view.dart';

void main() {
  GeofenceZone zone(String id, String name, {double radius = 150}) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: radius,
    createdAt: DateTime.utc(2026, 10, 9),
  );

  final zones = [zone('z_1', 'Дом'), zone('z_2', 'Работа', radius: 300)];

  Future<void> pump(WidgetTester tester, ZoneListView view) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: view)));

  ListTile tile(WidgetTester tester, String id) => tester.widget<ListTile>(find.byKey(ValueKey('zone-tile-$id')));

  testWidgets('shows names and radius', (tester) async {
    await pump(tester, ZoneListView(zones: zones));

    expect(find.text('Дом'), findsOneWidget);
    expect(find.text('Работа'), findsOneWidget);
    expect(find.text('Радиус 150 м'), findsOneWidget);
    expect(find.text('Радиус 300 м'), findsOneWidget);
  });

  testWidgets('selected zone tile is selected', (tester) async {
    await pump(tester, ZoneListView(zones: zones, selectedZoneId: 'z_2'));

    expect(tile(tester, 'z_1').selected, isFalse);
    expect(tile(tester, 'z_2').selected, isTrue);
  });

  testWidgets('unregistered zone has warning icon and text', (tester) async {
    await pump(tester, ZoneListView(zones: zones, unregisteredZoneIds: const {'z_2'}));

    expect(find.byIcon(Icons.warning_amber), findsOneWidget);
    expect(find.textContaining('Не отслеживается'), findsOneWidget);
    expect(find.text('Радиус 300 м'), findsNothing);
  });

  testWidgets('tap calls onTap', (tester) async {
    GeofenceZone? tapped;
    await pump(tester, ZoneListView(zones: zones, onTap: (z) => tapped = z));

    await tester.tap(find.text('Работа'));

    expect(tapped?.id, 'z_2');
  });

  testWidgets('menu calls onRename and onDelete', (tester) async {
    GeofenceZone? renamed;
    GeofenceZone? deleted;
    await pump(tester, ZoneListView(zones: zones, onRename: (z) => renamed = z, onDelete: (z) => deleted = z));

    await tester.tap(find.byTooltip('Действия с зоной «Дом»'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Переименовать'));
    await tester.pumpAndSettle();
    expect(renamed?.id, 'z_1');

    await tester.tap(find.byTooltip('Действия с зоной «Работа»'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    expect(deleted?.id, 'z_2');
  });

  testWidgets('no menu without callbacks', (tester) async {
    await pump(tester, ZoneListView(zones: zones));

    expect(find.byWidgetPredicate((w) => w is PopupMenuButton), findsNothing);
  });

  testWidgets('menu is disabled when not enabled', (tester) async {
    var renamed = false;
    await pump(tester, ZoneListView(zones: zones, enabled: false, onRename: (_) => renamed = true));

    await tester.tap(find.byTooltip('Действия с зоной «Дом»'));
    await tester.pumpAndSettle();

    expect(find.text('Переименовать'), findsNothing);
    expect(renamed, isFalse);
  });
}
