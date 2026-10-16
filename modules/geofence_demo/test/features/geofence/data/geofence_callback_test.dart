import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_callback.dart';
import 'package:geofence_demo/features/geofence/data/geofence_log_storage.dart';
import 'package:geofence_demo/features/geofence/data/geofence_route_storage.dart';
import 'package:geofence_demo/features/geofence/data/geofence_zone_storage.dart';
import 'package:geofence_demo/features/geofence/data/route_completion_storage.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/route_completion.dart';
import 'package:mocktail/mocktail.dart';
import 'package:native_geofence/native_geofence.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _MockLogStorage extends Mock implements GeofenceLogStorage {}

class _MockZoneStorage extends Mock implements GeofenceZoneStorage {}

class _MockRouteStorage extends Mock implements GeofenceRouteStorage {}

class _MockCompletionStorage extends Mock implements RouteCompletionStorage {}

typedef _Notification = ({int id, String title});

void main() {
  late GeofenceLogStorage logStorage;
  late GeofenceZoneStorage zoneStorage;
  late GeofenceRouteStorage routeStorage;
  late RouteCompletionStorage completionStorage;
  late List<_Notification> notifications;
  var now = DateTime.utc(2026, 10, 9, 12);

  GeofenceZone zone(String id, String name) => GeofenceZone(
    id: id,
    name: name,
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: 150,
    createdAt: DateTime.utc(2026),
  );

  ActiveGeofence active(String id) => ActiveGeofence(
    id: id,
    location: const Location(latitude: 41.3, longitude: 69.2),
    radiusMeters: 150,
    triggers: const {GeofenceEvent.enter, GeofenceEvent.exit},
    androidSettings: null,
  );

  GeofenceCallbackParams params(GeofenceEvent event, {List<String> zoneIds = const ['home'], Location? location}) =>
      GeofenceCallbackParams(geofences: [for (final id in zoneIds) active(id)], event: event, location: location);

  Future<List<GeofenceLogEntry>> handle(
    GeofenceCallbackParams p, {
    GeofenceLogStorage? logOverride,
    GeofenceZoneStorage? zonesOverride,
    GeofenceRouteStorage? routesOverride,
    RouteCompletionStorage? completionsOverride,
    GeofenceNotifier? notify,
    bool suppressInitialExit = false,
  }) => handleGeofenceEvent(
    p,
    logStorage: logOverride ?? logStorage,
    zoneStorage: zonesOverride ?? zoneStorage,
    routeStorage: routesOverride ?? routeStorage,
    completionStorage: completionsOverride ?? completionStorage,
    notify: notify ?? ({required id, required title}) async => notifications.add((id: id, title: title)),
    suppressInitialExit: suppressInitialExit,
    now: () => now,
  );

  List<String> titles() => notifications.map((n) => n.title).toList();

  setUpAll(() {
    registerFallbackValue(GeofenceLogEntry(type: GeofenceLogType.enter, timestamp: DateTime(0), zoneId: null));
    registerFallbackValue(<GeofenceLogEntry>[]);
    registerFallbackValue(<RouteCompletion>[]);
  });

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    logStorage = GeofenceLogStorage();
    zoneStorage = GeofenceZoneStorage();
    routeStorage = GeofenceRouteStorage();
    completionStorage = RouteCompletionStorage();
    await zoneStorage.save(zone('home', 'Дом'));
    await zoneStorage.save(zone('work', 'Работа'));
    await routeStorage.save(
      GeofenceRoute(id: 'r1', fromZoneId: 'home', toZoneId: 'work', createdAt: DateTime.utc(2026)),
    );
    notifications = [];
    now = DateTime.utc(2026, 10, 9, 12);
  });

  group('single zone', () {
    test('enter is logged with zone, name, location and notified', () async {
      final accepted = await handle(
        params(GeofenceEvent.enter, location: const Location(latitude: 41.3, longitude: 69.2)),
      );

      expect(accepted.single.type, GeofenceLogType.enter);
      expect(titles(), ['Вы вошли в зону «Дом»']);
      final log = await logStorage.load();
      expect(log.single.type, GeofenceLogType.enter);
      expect(log.single.zoneId, 'home');
      expect(log.single.zoneName, 'Дом');
      expect(log.single.latitude, 41.3);
      expect(log.single.timestamp, now);
    });

    test('exit is logged and notified', () async {
      final accepted = await handle(params(GeofenceEvent.exit));

      expect(accepted.single.type, GeofenceLogType.exit);
      expect(titles(), ['Вы вышли из зоны «Дом»']);
      expect((await logStorage.load()).single.latitude, isNull);
    });

    test('dwell is ignored', () async {
      final accepted = await handle(params(GeofenceEvent.dwell));

      expect(accepted, isEmpty);
      expect(notifications, isEmpty);
      expect(await logStorage.load(), isEmpty);
    });

    test('duplicate event is neither logged nor notified twice', () async {
      await handle(params(GeofenceEvent.enter));
      now = now.add(const Duration(seconds: 2));
      final second = await handle(params(GeofenceEvent.enter));

      expect(second, isEmpty);
      expect(notifications, hasLength(1));
      expect(await logStorage.load(), hasLength(1));
    });

    test('full enter → exit → enter cycle', () async {
      for (final event in [GeofenceEvent.enter, GeofenceEvent.exit, GeofenceEvent.enter]) {
        await handle(params(event));
        now = now.add(const Duration(minutes: 1));
      }

      expect(titles(), ['Вы вошли в зону «Дом»', 'Вы вышли из зоны «Дом»', 'Вы вошли в зону «Дом»']);
      expect((await logStorage.load()).map((e) => e.type), [
        GeofenceLogType.enter,
        GeofenceLogType.exit,
        GeofenceLogType.enter,
      ]);
    });

    test('log storage failure still shows notification', () async {
      final broken = _MockLogStorage();
      when(() => broken.addAll(any())).thenThrow(Exception('disk full'));

      final accepted = await handle(params(GeofenceEvent.enter), logOverride: broken);

      expect(accepted.single.zoneId, 'home');
      expect(titles(), ['Вы вошли в зону «Дом»']);
    });

    test('notification failure still logs the event', () async {
      final accepted = await handle(
        params(GeofenceEvent.exit),
        notify: ({required id, required title}) async => throw Exception('no permission'),
      );

      expect(accepted, hasLength(1));
      expect(await logStorage.load(), hasLength(1));
    });
  });

  group('multiple zones', () {
    test('one entry and notification per zone, distinct ids', () async {
      final accepted = await handle(params(GeofenceEvent.enter, zoneIds: ['home', 'work']));

      expect(accepted.map((e) => e.zoneId), ['home', 'work']);
      expect(titles(), ['Вы вошли в зону «Дом»', 'Вы вошли в зону «Работа»']);
      expect(notifications[0].id, isNot(notifications[1].id));
      expect(await logStorage.load(), hasLength(2));
    });

    test('same event of two zones within 30 s notifies both', () async {
      await handle(params(GeofenceEvent.enter, zoneIds: ['home']));
      now = now.add(const Duration(seconds: 1));
      await handle(params(GeofenceEvent.enter, zoneIds: ['work']));

      expect(titles(), ['Вы вошли в зону «Дом»', 'Вы вошли в зону «Работа»']);
      expect(notifications[0].id, isNot(notifications[1].id));
    });

    test('unknown zone falls back to generic text, keeps zoneId', () async {
      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['deleted']));

      expect(titles(), ['Вы вышли из зоны']);
      expect(accepted.single.zoneId, 'deleted');
      expect(accepted.single.zoneName, isNull);
    });

    test('zone storage failure falls back to generic text', () async {
      final broken = _MockZoneStorage();
      when(() => broken.loadById()).thenThrow(Exception('corrupted'));

      final accepted = await handle(params(GeofenceEvent.enter), zonesOverride: broken);

      expect(titles(), ['Вы вошли в зону']);
      expect(accepted.single.zoneId, 'home');
      expect(await logStorage.load(), hasLength(1));
    });

    test('empty geofences produce one zone-less entry', () async {
      final accepted = await handle(params(GeofenceEvent.enter, zoneIds: const []));

      expect(accepted.single.zoneId, isNull);
      expect(titles(), ['Вы вошли в зону']);
      expect((await logStorage.load()).single.zoneId, isNull);
    });

    test('repeated ids in one event are collapsed', () async {
      final accepted = await handle(params(GeofenceEvent.enter, zoneIds: ['home', 'work', 'home']));

      expect(accepted.map((e) => e.zoneId), ['home', 'work']);
      expect(notifications, hasLength(2));
    });

    test('failed notification does not block the next one', () async {
      final shown = <String>[];
      await handle(
        params(GeofenceEvent.enter, zoneIds: ['home', 'work']),
        notify: ({required id, required title}) async {
          if (title.contains('Дом')) throw Exception('boom');
          shown.add(title);
        },
      );

      expect(shown, ['Вы вошли в зону «Работа»']);
    });

    test('name snapshot survives rename', () async {
      await handle(params(GeofenceEvent.enter));
      await zoneStorage.save(zone('home', 'Квартира'));
      now = now.add(const Duration(minutes: 1));
      await handle(params(GeofenceEvent.exit));

      expect((await logStorage.load()).map((e) => e.zoneName), ['Квартира', 'Дом']);
      expect(titles(), ['Вы вошли в зону «Дом»', 'Вы вышли из зоны «Квартира»']);
    });
  });

  group('routes', () {
    const routeTitle = 'Маршрут «Дом → Работа» пройден за 23 мин';

    Future<void> exitHome() => handle(params(GeofenceEvent.exit, zoneIds: ['home']));
    Future<void> enterWork() => handle(params(GeofenceEvent.enter, zoneIds: ['work']));
    void wait(Duration d) => now = now.add(d);

    /// exit home, 23 min later enter work.
    Future<void> commute() async {
      await exitHome();
      wait(const Duration(minutes: 23));
      await enterWork();
    }

    test('exit home, enter work after 23 min completes the route', () async {
      final departedAt = now;
      await commute();

      expect(titles(), ['Вы вышли из зоны «Дом»', 'Вы вошли в зону «Работа»', routeTitle]);
      final stored = await completionStorage.load();
      expect(stored.single.routeId, 'r1');
      expect(stored.single.routeName, 'Дом → Работа');
      expect(stored.single.departedAt, departedAt);
      expect(stored.single.arrivedAt, now);
      expect(notifications.last.id, routeNotificationId('r1', departedAt));
    });

    test('duplicate enter (+2 s) gives no second completion', () async {
      await commute();
      wait(const Duration(seconds: 2));
      await enterWork();

      expect(titles().where((t) => t == routeTitle), hasLength(1));
      expect(await completionStorage.load(), hasLength(1));
    });

    test('re-entering work 5 min after leaving it gives nothing', () async {
      await commute();
      wait(const Duration(minutes: 5));
      await handle(params(GeofenceEvent.exit, zoneIds: ['work']));
      wait(const Duration(minutes: 5));
      await enterWork();

      expect(titles().where((t) => t.startsWith('Маршрут')), hasLength(1));
      expect(await completionStorage.load(), hasLength(1));
    });

    test('61 minutes is outside the window', () async {
      await exitHome();
      wait(const Duration(minutes: 61));
      await enterWork();

      expect(titles(), hasLength(2));
      expect(await completionStorage.load(), isEmpty);
    });

    test('overlap completes the route on exit', () async {
      await handle(params(GeofenceEvent.enter, zoneIds: ['home']));
      wait(const Duration(minutes: 10));
      await enterWork();
      wait(const Duration(minutes: 5));
      await exitHome();

      expect(titles(), [
        'Вы вошли в зону «Дом»',
        'Вы вошли в зону «Работа»',
        'Вы вышли из зоны «Дом»',
        'Маршрут «Дом → Работа» пройден меньше чем за минуту',
      ]);
    });

    test('no routes: the log is not read again', () async {
      await routeStorage.clear();
      final log = _MockLogStorage();
      when(
        () => log.addAll(any()),
      ).thenAnswer((i) => logStorage.addAll(i.positionalArguments.first as List<GeofenceLogEntry>));

      await handle(params(GeofenceEvent.exit), logOverride: log);
      wait(const Duration(minutes: 23));
      await handle(params(GeofenceEvent.enter, zoneIds: ['work']), logOverride: log);

      expect(titles(), hasLength(2));
      verifyNever(() => log.load());
    });

    test('routeStorage.load failure keeps zone notifications', () async {
      final broken = _MockRouteStorage();
      when(() => broken.load()).thenThrow(Exception('corrupted'));

      final accepted = await handle(params(GeofenceEvent.enter), routesOverride: broken);

      expect(accepted, hasLength(1));
      expect(titles(), ['Вы вошли в зону «Дом»']);
    });

    test('completionStorage.addAll failure still notifies', () async {
      final broken = _MockCompletionStorage();
      when(() => broken.addAll(any())).thenThrow(Exception('disk full'));

      await exitHome();
      wait(const Duration(minutes: 23));
      await handle(params(GeofenceEvent.enter, zoneIds: ['work']), completionsOverride: broken);

      expect(titles().last, routeTitle);
    });

    test('route notification failure is swallowed, completion stored', () async {
      await exitHome();
      wait(const Duration(minutes: 23));
      final accepted = await handle(
        params(GeofenceEvent.enter, zoneIds: ['work']),
        notify: ({required id, required title}) async {
          if (title.startsWith('Маршрут')) throw Exception('boom');
          notifications.add((id: id, title: title));
        },
      );

      expect(accepted, hasLength(1));
      expect(titles().last, 'Вы вошли в зону «Работа»');
      expect(await completionStorage.load(), hasLength(1));
    });

    test('log addAll failure skips the routes step', () async {
      final brokenLog = _MockLogStorage();
      when(() => brokenLog.addAll(any())).thenThrow(Exception('disk full'));
      final routes = _MockRouteStorage();

      await handle(params(GeofenceEvent.enter), logOverride: brokenLog, routesOverride: routes);

      expect(titles(), ['Вы вошли в зону «Дом»']);
      verifyNever(() => routes.load());
    });

    test('two routes completed at once get distinct ids', () async {
      await zoneStorage.save(zone('gym', 'Спортзал'));
      await routeStorage.save(
        GeofenceRoute(id: 'r2', fromZoneId: 'gym', toZoneId: 'work', createdAt: DateTime.utc(2026)),
      );

      await exitHome();
      wait(const Duration(minutes: 3));
      await handle(params(GeofenceEvent.exit, zoneIds: ['gym']));
      wait(const Duration(minutes: 20));
      await enterWork();

      final routeNotifications = notifications.where((n) => n.title.startsWith('Маршрут')).toList();
      expect(
        routeNotifications.map((n) => n.title),
        unorderedEquals([routeTitle, 'Маршрут «Спортзал → Работа» пройден за 20 мин']),
      );
      expect(routeNotifications[0].id, isNot(routeNotifications[1].id));
    });

    test('only the reverse route exists: nothing', () async {
      await routeStorage.clear();
      await routeStorage.save(
        GeofenceRoute(id: 'r_back', fromZoneId: 'work', toZoneId: 'home', createdAt: DateTime.utc(2026)),
      );

      await commute();

      expect(titles(), hasLength(2));
      expect(await completionStorage.load(), isEmpty);
    });

    test('custom name is in the title', () async {
      await routeStorage.save(
        GeofenceRoute(id: 'r1', fromZoneId: 'home', toZoneId: 'work', name: 'На работу', createdAt: DateTime.utc(2026)),
      );

      await commute();

      expect(titles().last, 'Маршрут «На работу» пройден за 23 мин');
    });

    test('zone storage failure gives a generic route title', () async {
      final broken = _MockZoneStorage();
      when(() => broken.loadById()).thenThrow(Exception('corrupted'));

      await handle(params(GeofenceEvent.exit), zonesOverride: broken);
      wait(const Duration(minutes: 23));
      await handle(params(GeofenceEvent.enter, zoneIds: ['work']), zonesOverride: broken);

      expect(titles().last, 'Маршрут пройден за 23 мин');
    });
  });

  group('initial exit (iOS)', () {
    // `now` is 30 s after the zone was created.
    Future<void> saveFresh(String id, String name, {Duration age = const Duration(seconds: 30)}) => zoneStorage.save(
      GeofenceZone(
        id: id,
        name: name,
        latitude: 41.3,
        longitude: 69.2,
        radiusMeters: 150,
        createdAt: now.subtract(age),
      ),
    );

    test('exit for a just created zone with no log entries is dropped', () async {
      await saveFresh('fresh', 'Дача');

      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['fresh']), suppressInitialExit: true);

      expect(accepted, isEmpty);
      expect(notifications, isEmpty);
      expect(await logStorage.load(), isEmpty);
    });

    test('without the option the same exit is logged and notified', () async {
      await saveFresh('fresh', 'Дача');

      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['fresh']));

      expect(accepted.single.type, GeofenceLogType.exit);
      expect(titles(), ['Вы вышли из зоны «Дача»']);
      expect(await logStorage.load(), hasLength(1));
    });

    test('exit after an enter of the same zone is accepted', () async {
      await saveFresh('fresh', 'Дача', age: const Duration(seconds: 10));
      await handle(params(GeofenceEvent.enter, zoneIds: ['fresh']), suppressInitialExit: true);
      now = now.add(const Duration(seconds: 20));

      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['fresh']), suppressInitialExit: true);

      expect(accepted.single.type, GeofenceLogType.exit);
      expect(titles(), ['Вы вошли в зону «Дача»', 'Вы вышли из зоны «Дача»']);
    });

    test('exit for a zone older than the window is accepted', () async {
      await saveFresh('fresh', 'Дача', age: initialExitWindow);

      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['fresh']), suppressInitialExit: true);

      expect(accepted.single.type, GeofenceLogType.exit);
      expect(titles(), ['Вы вышли из зоны «Дача»']);
    });

    test('enter is never suppressed', () async {
      await saveFresh('fresh', 'Дача');

      final accepted = await handle(params(GeofenceEvent.enter, zoneIds: ['fresh']), suppressInitialExit: true);

      expect(accepted.single.type, GeofenceLogType.enter);
      expect(titles(), ['Вы вошли в зону «Дача»']);
    });

    test('exit for an unknown zone is accepted', () async {
      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['ghost']), suppressInitialExit: true);

      expect(accepted.single.zoneId, 'ghost');
      expect(titles(), ['Вы вышли из зоны']);
    });

    test('only the fresh zone of a batch is dropped', () async {
      await saveFresh('fresh', 'Дача');

      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['home', 'fresh']), suppressInitialExit: true);

      expect(accepted.map((e) => e.zoneId), ['home']);
      expect(titles(), ['Вы вышли из зоны «Дом»']);
    });

    /// Route home → work. `home` was just created while the user is outside
    /// of it, so its exit is the initial state report; 10 min later the user
    /// really enters `work`.
    Future<void> initialExitThenEnterWork({required bool suppress}) async {
      await saveFresh('home', 'Дом');
      await handle(params(GeofenceEvent.exit, zoneIds: ['home']), suppressInitialExit: suppress);
      now = now.add(const Duration(minutes: 10));
      await handle(params(GeofenceEvent.enter, zoneIds: ['work']), suppressInitialExit: suppress);
    }

    test('a dropped exit does not start a route', () async {
      await initialExitThenEnterWork(suppress: true);

      expect(await completionStorage.load(), isEmpty);
      expect(titles(), ['Вы вошли в зону «Работа»']);
    });

    test('control: without the option the same initial exit completes the route', () async {
      await initialExitThenEnterWork(suppress: false);

      expect((await completionStorage.load()).single.routeId, 'r1');
      expect(titles(), contains(startsWith('Маршрут «Дом → Работа» пройден')));
    });

    test('event before createdAt (clock moved back): the exit is not suppressed', () async {
      await saveFresh('fresh', 'Дача', age: const Duration(seconds: -5));

      final accepted = await handle(params(GeofenceEvent.exit, zoneIds: ['fresh']), suppressInitialExit: true);

      expect(accepted.single.type, GeofenceLogType.exit);
      expect(titles(), ['Вы вышли из зоны «Дача»']);
    });

    test('unreadable log: the exit is kept rather than lost', () async {
      await saveFresh('fresh', 'Дача');
      final log = _MockLogStorage();
      when(() => log.load()).thenThrow(Exception('disk'));
      when(() => log.addAll(any())).thenAnswer((i) async => i.positionalArguments.first as List<GeofenceLogEntry>);

      final accepted = await handle(
        params(GeofenceEvent.exit, zoneIds: ['fresh']),
        logOverride: log,
        suppressInitialExit: true,
      );

      expect(accepted, hasLength(1));
      expect(titles(), ['Вы вышли из зоны «Дача»']);
    });
  });

  group('UTC timestamps', () {
    test('local now is stored as UTC and still completes the route', () async {
      now = DateTime(2026, 10, 9, 12);
      await handle(params(GeofenceEvent.exit));
      now = now.add(const Duration(minutes: 23));
      await handle(params(GeofenceEvent.enter, zoneIds: ['work']));

      final log = await logStorage.load();
      expect(log.every((e) => e.timestamp.isUtc), isTrue);
      expect(log.first.timestamp, now.toUtc());
      final completion = (await completionStorage.load()).single;
      expect(completion.departedAt.isUtc, isTrue);
      expect(completion.arrivedAt.isUtc, isTrue);
      expect(titles().last, 'Маршрут «Дом → Работа» пройден за 23 мин');
    });
  });

  group('routeNotificationId', () {
    final departedAt = DateTime.utc(2026, 10, 9, 12);

    test('is deterministic and fits a positive 31-bit int', () {
      final id = routeNotificationId('r1', departedAt);

      expect(id, routeNotificationId('r1', departedAt));
      expect(id, inInclusiveRange(0, 0x7FFFFFFF));
      expect(routeNotificationId('r_${'x' * 30}', departedAt), inInclusiveRange(0, 0x7FFFFFFF));
    });

    test('differs for another departure', () {
      expect(
        routeNotificationId('r1', departedAt.add(const Duration(milliseconds: 1))),
        isNot(routeNotificationId('r1', departedAt)),
      );
    });
  });

  group('geofenceNotificationTitle', () {
    test('covers all combinations', () {
      expect(geofenceNotificationTitle(GeofenceLogType.enter, 'Дом'), 'Вы вошли в зону «Дом»');
      expect(geofenceNotificationTitle(GeofenceLogType.exit, 'Дом'), 'Вы вышли из зоны «Дом»');
      expect(geofenceNotificationTitle(GeofenceLogType.enter, null), 'Вы вошли в зону');
      expect(geofenceNotificationTitle(GeofenceLogType.exit, null), 'Вы вышли из зоны');
    });
  });

  group('geofenceNotificationId', () {
    final at = DateTime.utc(2026, 10, 9, 12);

    test('is deterministic and fits a positive 31-bit int', () {
      final ids = [
        for (final zoneId in ['home', 'work', null, 'z_${'x' * 30}'])
          for (final type in GeofenceLogType.values) geofenceNotificationId(zoneId, type, at),
      ];

      for (final id in ids) {
        expect(id, inInclusiveRange(0, 0x7FFFFFFF));
      }
      expect(
        geofenceNotificationId('home', GeofenceLogType.enter, at),
        geofenceNotificationId('home', GeofenceLogType.enter, at),
      );
    });

    test('matches a reference FNV-1a value', () {
      // Precomputed independently (Python) for
      // 'home|enter|1791547200000' -> FNV-1a 32 & 0x7FFFFFFF.
      expect(geofenceNotificationId('home', GeofenceLogType.enter, at), 1686643490);
    });

    test('differs for zones and for types', () {
      final home = geofenceNotificationId('home', GeofenceLogType.enter, at);

      expect(geofenceNotificationId('work', GeofenceLogType.enter, at), isNot(home));
      expect(geofenceNotificationId('home', GeofenceLogType.exit, at), isNot(home));
    });
  });
}
