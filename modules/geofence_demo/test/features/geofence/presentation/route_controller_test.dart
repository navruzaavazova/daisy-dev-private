import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/route_repository.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route_exception.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/presentation/route_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRouteRepository extends Mock implements RouteRepository {}

/// Stands in for `Listenable.merge([zonesController, logController])`.
class _Inputs extends ChangeNotifier {
  void changed() => notifyListeners();

  bool get listening => hasListeners;
}

final t0 = DateTime.utc(2026, 10, 12, 8);

GeofenceLogEntry ev(GeofenceLogType type, String zoneId, int minutes) => GeofenceLogEntry(
  type: type,
  timestamp: t0.add(Duration(minutes: minutes)),
  zoneId: zoneId,
);

/// Three home → work trips of 20 min.
final _threeTrips = [
  for (var i = 0; i < 3; i++) ...[
    ev(GeofenceLogType.exit, 'home', i * 120),
    ev(GeofenceLogType.enter, 'work', i * 120 + 20),
  ],
];

void main() {
  late _MockRouteRepository repository;
  late List<GeofenceZone> zones;
  late List<GeofenceLogEntry> log;
  late _Inputs inputs;
  late RouteController controller;
  late int notifications;
  final now = t0.add(const Duration(days: 1));

  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026),
  );

  GeofenceRoute route(String id, String from, String to, {String? name}) =>
      GeofenceRoute(id: id, fromZoneId: from, toZoneId: to, name: name, createdAt: DateTime.utc(2026));

  When<Future<GeofenceRoute>> whenAddRoute() => when(
    () => repository.addRoute(
      fromZoneId: any(named: 'fromZoneId'),
      toZoneId: any(named: 'toZoneId'),
      name: any(named: 'name'),
    ),
  );

  setUp(() {
    repository = _MockRouteRepository();
    zones = [zone('home', 'Дом'), zone('work', 'Работа'), zone('gym', 'Зал')];
    log = [];
    inputs = _Inputs();
    notifications = 0;

    when(() => repository.routes()).thenAnswer((_) async => []);
    when(() => repository.dismissals()).thenAnswer((_) async => []);
    whenAddRoute().thenAnswer(
      (i) async => route(
        'r_new',
        i.namedArguments[#fromZoneId] as String,
        i.namedArguments[#toZoneId] as String,
        name: i.namedArguments[#name] as String?,
      ),
    );
    when(() => repository.removeRoute(any())).thenAnswer((_) async {});
    when(() => repository.dismissSuggestion(any(), any())).thenAnswer((_) async {});

    controller = RouteController(
      repository: repository,
      zones: () => zones,
      logEntries: () => log,
      inputs: inputs,
      now: () => now,
    )..addListener(() => notifications++);
  });

  tearDown(() {
    controller.dispose();
    inputs.dispose();
  });

  group('init', () {
    test('loads routes and computes suggestions', () async {
      when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'work', 'home')]);
      log = _threeTrips;

      await controller.init();

      expect(controller.initialized, isTrue);
      expect(controller.routes.map((r) => r.id), ['r1']);
      expect(controller.suggestions.single.fromZoneId, 'home');
      expect(controller.suggestions.single.count, 3);
    });

    test('error goes to error, still initialized', () async {
      when(() => repository.routes()).thenThrow(Exception('disk'));

      await controller.init();

      expect(controller.initialized, isTrue);
      expect(controller.error, isNotNull);
      expect(controller.routes, isEmpty);
    });

    test('suggestion of an existing route is not shown', () async {
      when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);
      log = _threeTrips;

      await controller.init();

      expect(controller.suggestions, isEmpty);
    });

    test('dismissed suggestion is not shown', () async {
      when(
        () => repository.dismissals(),
      ).thenAnswer((_) async => [RouteDismissal(fromZoneId: 'home', toZoneId: 'work', dismissedAt: t0)]);
      log = _threeTrips;

      await controller.init();

      expect(controller.suggestions, isEmpty);
    });
  });

  test('route with a missing zone is hidden', () async {
    when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work'), route('r2', 'home', 'gone')]);

    await controller.init();

    expect(controller.routes.map((r) => r.id), ['r1']);
  });

  group('inputs', () {
    test('new log entries produce a suggestion', () async {
      await controller.init();
      expect(controller.suggestions, isEmpty);
      final before = notifications;

      log = _threeTrips;
      inputs.changed();

      expect(controller.suggestions, hasLength(1));
      expect(notifications, before + 1);
    });

    test('notify without changes does not notify listeners', () async {
      log = _threeTrips;
      await controller.init();
      final before = notifications;

      inputs.changed();
      inputs.changed();

      expect(notifications, before);
    });

    test('removed zone reloads routes', () async {
      when(
        () => repository.routes(),
      ).thenAnswer((_) async => [route('r1', 'home', 'work'), route('r2', 'gym', 'home')]);
      await controller.init();
      when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);

      zones = zones.where((z) => z.id != 'gym').toList();
      inputs.changed();
      // Hidden right away, before the reload completes.
      expect(controller.routes.map((r) => r.id), ['r1']);
      await pumpEventQueue();

      verify(() => repository.routes()).called(2);
      expect(controller.routesForZone('gym'), 0);
    });

    test('same zone set does not reload routes', () async {
      await controller.init();

      zones = [...zones];
      inputs.changed();
      await pumpEventQueue();

      verify(() => repository.routes()).called(1);
    });
  });

  group('addRoute', () {
    test('success appends the route and drops the suggestion', () async {
      when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'work', 'home')]);
      log = _threeTrips;
      await controller.init();
      expect(controller.suggestions, hasLength(1));

      final result = await controller.addRoute(fromZoneId: 'home', toZoneId: 'work');

      expect(result, isNull);
      expect(controller.routes.map((r) => r.id), ['r1', 'r_new']);
      expect(controller.suggestions, isEmpty);
      expect(controller.busy, isFalse);
    });

    test('DuplicateRouteException is a dialog text, not error', () async {
      await controller.init();
      whenAddRoute().thenThrow(const DuplicateRouteException('r1'));

      final result = await controller.addRoute(fromZoneId: 'home', toZoneId: 'work');

      expect(result, 'Такой маршрут уже существует');
      expect(controller.error, isNull);
    });

    test('second call while busy does not reach the repository', () async {
      await controller.init();
      final pending = Completer<GeofenceRoute>();
      whenAddRoute().thenAnswer((_) => pending.future);

      final first = controller.addRoute(fromZoneId: 'home', toZoneId: 'work');
      expect(controller.busy, isTrue);
      final second = await controller.addRoute(fromZoneId: 'home', toZoneId: 'gym');
      pending.complete(route('r1', 'home', 'work'));

      expect(second, 'Дождитесь завершения предыдущего действия');
      expect(await first, isNull);
      verify(
        () => repository.addRoute(
          fromZoneId: any(named: 'fromZoneId'),
          toZoneId: any(named: 'toZoneId'),
          name: any(named: 'name'),
        ),
      ).called(1);
    });
  });

  group('renameRoute', () {
    setUp(() {
      when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);
    });

    test('success replaces the route in place', () async {
      when(
        () => repository.renameRoute('r1', 'На работу'),
      ).thenAnswer((_) async => route('r1', 'home', 'work', name: 'На работу'));
      await controller.init();

      final result = await controller.renameRoute('r1', 'На работу');

      expect(result, isNull);
      expect(controller.routeName(controller.routes.single), 'На работу');
      expect(controller.customNameSubtitle(controller.routes.single), 'Дом → Работа');
    });

    test('RouteNotFoundException reloads routes', () async {
      when(() => repository.renameRoute(any(), any())).thenThrow(const RouteNotFoundException('r1'));
      await controller.init();
      when(() => repository.routes()).thenAnswer((_) async => []);

      final result = await controller.renameRoute('r1', 'x');

      expect(result, 'Маршрут не найден');
      expect(controller.routes, isEmpty);
    });
  });

  group('deleteRoute', () {
    setUp(() {
      when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);
    });

    test('success removes the route', () async {
      await controller.init();

      await controller.deleteRoute('r1');

      expect(controller.routes, isEmpty);
      expect(controller.error, isNull);
    });

    test('error goes to error', () async {
      when(() => repository.removeRoute(any())).thenThrow(Exception('disk'));
      await controller.init();

      await controller.deleteRoute('r1');

      expect(controller.routes, hasLength(1));
      expect(controller.error, isNotNull);

      controller.dismissError();
      expect(controller.error, isNull);
    });
  });

  test('acceptSuggestion creates the route with the automatic name', () async {
    log = _threeTrips;
    await controller.init();

    await controller.acceptSuggestion(controller.suggestions.single);

    verify(() => repository.addRoute(fromZoneId: 'home', toZoneId: 'work', name: null)).called(1);
    expect(controller.suggestions, isEmpty);
    expect(controller.routes, hasLength(1));
  });

  test('acceptSuggestion error goes to error', () async {
    log = _threeTrips;
    whenAddRoute().thenThrow(const RouteLimitReachedException(20));
    await controller.init();

    await controller.acceptSuggestion(controller.suggestions.single);

    expect(controller.error, 'Можно создать не больше 20 маршрутов');
  });

  group('dismissSuggestion', () {
    test('card disappears at once, dismissal is persisted', () async {
      log = _threeTrips;
      await controller.init();
      final pending = Completer<void>();
      when(() => repository.dismissSuggestion(any(), any())).thenAnswer((_) => pending.future);

      final future = controller.dismissSuggestion(controller.suggestions.single);

      expect(controller.suggestions, isEmpty);
      pending.complete();
      await future;
      verify(() => repository.dismissSuggestion('home', 'work')).called(1);
      // Stays hidden after further log changes.
      inputs.changed();
      expect(controller.suggestions, isEmpty);
    });

    test('error goes to error', () async {
      log = _threeTrips;
      when(() => repository.dismissSuggestion(any(), any())).thenThrow(Exception('disk'));
      await controller.init();

      await controller.dismissSuggestion(controller.suggestions.single);

      expect(controller.suggestions, isEmpty);
      expect(controller.error, isNotNull);
    });
  });

  test('validateNewRoute', () async {
    when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);
    await controller.init();

    expect(controller.validateNewRoute(null, 'work'), isNull);
    expect(controller.validateNewRoute('home', 'home'), 'Начало и конец маршрута должны отличаться');
    expect(controller.validateNewRoute('home', 'work'), 'Такой маршрут уже существует');
    expect(controller.validateNewRoute('work', 'home'), isNull);
  });

  test('validateRouteName checks the length only', () {
    expect(controller.validateRouteName(''), isNull);
    expect(controller.validateRouteName('a' * 40), isNull);
    expect(controller.validateRouteName('a' * 41), 'Название маршрута: до 40 символов');
  });

  group('canAddRoute', () {
    test('false before init, true after', () async {
      expect(controller.canAddRoute, isFalse);

      await controller.init();

      expect(controller.canAddRoute, isTrue);
    });

    test('false with one zone', () async {
      zones = [zone('home', 'Дом')];
      await controller.init();

      expect(controller.canAddRoute, isFalse);
    });

    test('false at 20 routes', () async {
      when(
        () => repository.routes(),
      ).thenAnswer((_) async => [for (var i = 0; i < 20; i++) route('r$i', 'home', 'work')]);
      await controller.init();

      expect(controller.limitReached, isTrue);
      expect(controller.canAddRoute, isFalse);
    });
  });

  test('routesForZone counts both directions', () async {
    when(
      () => repository.routes(),
    ).thenAnswer((_) async => [route('r1', 'home', 'work'), route('r2', 'work', 'home'), route('r3', 'gym', 'work')]);
    await controller.init();

    expect(controller.routesForZone('home'), 2);
    expect(controller.routesForZone('work'), 3);
    expect(controller.routesForZone('none'), 0);
  });

  test('names follow the current zone names', () async {
    when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);
    log = _threeTrips;
    await controller.init();
    final r = controller.routes.single;

    expect(controller.routeName(r), 'Дом → Работа');
    expect(controller.customNameSubtitle(r), isNull);
    zones = [zone('home', 'Квартира'), zone('work', 'Работа')];
    expect(controller.routeName(r), 'Квартира → Работа');
    expect(controller.autoName('work', 'home'), 'Работа → Квартира');
  });

  test('suggestionTitle', () async {
    log = _threeTrips;
    await controller.init();

    expect(controller.suggestionTitle(controller.suggestions.single), 'Дом → Работа');
  });

  test('dispose removes the inputs listener', () async {
    final local = _Inputs();
    final c = RouteController(repository: repository, zones: () => zones, logEntries: () => log, inputs: local);
    await c.init();

    c.dispose();

    // ChangeNotifier asserts on use after dispose; the listener must be gone.
    expect(local.listening, isFalse);
    expect(local.changed, returnsNormally);
    local.dispose();
  });

  test('an action finishing after dispose does not throw', () async {
    final local = RouteController(repository: repository, zones: () => zones, logEntries: () => log);
    await local.init();
    final pending = Completer<GeofenceRoute>();
    whenAddRoute().thenAnswer((_) => pending.future);

    final result = local.addRoute(fromZoneId: 'home', toZoneId: 'work');
    local.dispose();
    pending.complete(route('r1', 'home', 'work'));

    await expectLater(result, completion(isNull));
  });

  test('routeLines connect zone centers of visible routes', () async {
    when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work'), route('r2', 'home', 'gone')]);
    await controller.init();

    final lines = controller.routeLines;

    expect(lines, hasLength(1));
    expect(lines.single.from.latitude, 41.3);
  });

  test('limit counts the same routes as the list', () async {
    when(() => repository.routes()).thenAnswer(
      (_) async => [for (var i = 0; i < 19; i++) route('r$i', 'home', 'work'), route('orphan', 'home', 'gone')],
    );
    await controller.init();

    expect(controller.routes, hasLength(19));
    expect(controller.limitReached, isFalse);
    expect(controller.canAddRoute, isTrue);
  });

  test('stale reload does not overwrite a newer addRoute', () async {
    when(() => repository.routes()).thenAnswer((_) async => [route('r1', 'home', 'work')]);
    await controller.init();
    final staleReload = Completer<List<GeofenceRoute>>();
    when(() => repository.routes()).thenAnswer((_) => staleReload.future);

    // Zone set change starts a reload that reads storage before the add.
    zones = [...zones, zone('cafe', 'Кафе')];
    inputs.changed();
    final result = await controller.addRoute(fromZoneId: 'work', toZoneId: 'home');
    staleReload.complete([route('r1', 'home', 'work')]);
    await pumpEventQueue();

    expect(result, isNull);
    expect(controller.routes.map((r) => r.id), ['r1', 'r_new']);
  });
}
