import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/core/permissions/permission_service.dart';
import 'package:geofence_demo/features/geofence/data/geofence_log_storage.dart';
import 'package:geofence_demo/features/geofence/data/geofence_repository.dart';
import 'package:geofence_demo/features/geofence/data/route_completion_storage.dart';
import 'package:geofence_demo/features/geofence/data/route_repository.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/presentation/event_log_controller.dart';
import 'package:geofence_demo/features/geofence/presentation/geofence_controller.dart';
import 'package:geofence_demo/features/geofence/presentation/geofence_screen.dart';
import 'package:geofence_demo/features/geofence/presentation/route_controller.dart';
import 'package:geofence_demo/features/geofence/presentation/widgets/error_bar.dart';
import 'package:mocktail/mocktail.dart';

class _MockGeofenceRepository extends Mock implements GeofenceRepository {}

class _MockPermissions extends Mock implements PermissionService {}

class _MockLogStorage extends Mock implements GeofenceLogStorage {}

class _MockCompletionStorage extends Mock implements RouteCompletionStorage {}

class _MockRouteRepository extends Mock implements RouteRepository {}

/// Wiring smoke test: real controllers over mocked data, no platform
/// plugins (location off, no Geolocator) and no map tiles.
void main() {
  final t0 = DateTime.utc(2026, 10, 12, 8);

  GeofenceZone zone(String id, String name, double lon) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.31,
    longitude: lon,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026),
  );

  GeofenceLogEntry ev(GeofenceLogType type, String zoneId, int minutes) => GeofenceLogEntry(
    type: type,
    timestamp: t0.add(Duration(minutes: minutes)),
    zoneId: zoneId,
  );

  late ReceivePort port;

  Future<void> pumpScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final zonesRepo = _MockGeofenceRepository();
    final permissions = _MockPermissions();
    when(() => permissions.requestAll()).thenAnswer(
      (_) async => const PermissionsState(foregroundLocation: false, backgroundLocation: false, notifications: true),
    );
    when(() => zonesRepo.init()).thenAnswer((_) async => const ReconcileResult());
    when(() => zonesRepo.zones()).thenAnswer((_) async => [zone('home', 'Дом', 69.27), zone('work', 'Работа', 69.36)]);

    final logStorage = _MockLogStorage();
    final completionStorage = _MockCompletionStorage();
    when(() => logStorage.load()).thenAnswer(
      (_) async => [
        for (var i = 0; i < 3; i++) ...[
          ev(GeofenceLogType.exit, 'home', i * 120),
          ev(GeofenceLogType.enter, 'work', i * 120 + 20),
        ],
      ],
    );
    when(() => completionStorage.load()).thenAnswer((_) async => []);

    final routesRepo = _MockRouteRepository();
    when(() => routesRepo.routes()).thenAnswer(
      (_) async => [GeofenceRoute(id: 'r1', fromZoneId: 'work', toZoneId: 'home', createdAt: DateTime.utc(2026))],
    );
    when(() => routesRepo.dismissals()).thenThrow(Exception('boom'));

    await tester.pumpWidget(
      MaterialApp(
        home: GeofenceScreen(
          showMapTiles: false,
          createZonesController: () => GeofenceController(repository: zonesRepo, permissions: permissions),
          createLogController: () =>
              EventLogController(storage: logStorage, completionStorage: completionStorage, registerPort: () => port),
          createRouteController: (zones, log) => RouteController(
            repository: routesRepo,
            zones: () => zones.zones,
            logEntries: () => log.entries,
            inputs: Listenable.merge([zones, log]),
            now: () => t0.add(const Duration(days: 1)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() => port = ReceivePort());
  tearDown(() => port.close());

  testWidgets('three tabs; badge with the suggestion count', (tester) async {
    await pumpScreen(tester);

    expect(find.byType(Tab), findsNWidgets(3));
    expect(find.text('Маршруты'), findsOneWidget);
    final badge = tester.widget<Badge>(find.byType(Badge));
    expect(badge.isLabelVisible, isTrue);
    expect(find.descendant(of: find.byType(Badge), matching: find.text('1')), findsOneWidget);
  });

  testWidgets('route error is shown in the ErrorBar', (tester) async {
    await pumpScreen(tester);

    expect(find.byType(ErrorBar), findsOneWidget);
    expect(find.text('Ошибка: Exception: boom'), findsOneWidget);

    await tester.tap(find.byTooltip('Скрыть ошибку'));
    await tester.pumpAndSettle();
    expect(find.byType(ErrorBar), findsNothing);
  });

  testWidgets('delete zone confirm mentions its routes', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.byTooltip('Действия с зоной «Дом»'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Маршруты с этой зоной (1) тоже будут удалены.'), findsOneWidget);
  });

  testWidgets('routes tab shows the suggestion and the route', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.text('Маршруты'));
    await tester.pumpAndSettle();

    expect(find.text('Подсказка: Дом → Работа'), findsOneWidget);
    expect(find.text('Работа → Дом'), findsOneWidget);
    expect(find.text('Маршруты: 1 из 20'), findsOneWidget);
  });
}
