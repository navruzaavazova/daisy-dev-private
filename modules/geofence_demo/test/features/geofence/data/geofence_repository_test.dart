import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_repository.dart';
import 'package:geofence_demo/features/geofence/data/geofence_route_storage.dart';
import 'package:geofence_demo/features/geofence/data/geofence_zone_storage.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_route.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone_exception.dart';
import 'package:mocktail/mocktail.dart';
import 'package:native_geofence/native_geofence.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _MockManager extends Mock implements NativeGeofenceManager {}

class _MockZoneStorage extends Mock implements GeofenceZoneStorage {}

class _MockRouteStorage extends Mock implements GeofenceRouteStorage {}

/// Real storage that counts saves.
class _SpyZoneStorage implements GeofenceZoneStorage {
  _SpyZoneStorage(this._inner);

  final GeofenceZoneStorage _inner;
  var saves = 0;

  @override
  Future<void> save(GeofenceZone zone) {
    saves++;
    return _inner.save(zone);
  }

  @override
  Future<List<GeofenceZone>> load() => _inner.load();

  @override
  Future<Map<String, GeofenceZone>> loadById() => _inner.loadById();

  @override
  Future<void> remove(String id) => _inner.remove(id);

  @override
  Future<void> clear() => _inner.clear();
}

void main() {
  late _MockManager manager;
  late GeofenceZoneStorage storage;
  late GeofenceRouteStorage routeStorage;
  late GeofenceRepository repository;
  late int nextId;
  final now = DateTime.utc(2026, 10, 9, 12);

  GeofenceRepository build({bool isAndroid = false}) => GeofenceRepository(
    manager: manager,
    zoneStorage: storage,
    routeStorage: routeStorage,
    now: () => now,
    generateId: () => 'z_${++nextId}',
    isAndroid: isAndroid,
  );

  ActiveGeofence active(String id, {double lat = 41.3, double lon = 69.2, double radius = 150}) => ActiveGeofence(
    id: id,
    location: Location(latitude: lat, longitude: lon),
    radiusMeters: radius,
    triggers: const {GeofenceEvent.enter, GeofenceEvent.exit},
    androidSettings: null,
  );

  GeofenceZone zone(String id, {String? name, double radius = 150}) => GeofenceZone(
    id: id,
    name: name ?? 'Зона $id',
    latitude: 41.3,
    longitude: 69.2,
    radiusMeters: radius,
    createdAt: now,
  );

  Future<GeofenceZone> add({String name = 'Дом', double lat = 41.3, double lon = 69.2, double radius = 150}) =>
      repository.addZone(name: name, latitude: lat, longitude: lon, radiusMeters: radius);

  /// Geofences passed to createGeofence, in call order.
  List<Geofence> created() => verify(() => manager.createGeofence(captureAny(), any())).captured.cast<Geofence>();

  NativeGeofenceException osError(NativeGeofenceErrorCode code) => NativeGeofenceException(code: code);

  setUpAll(() {
    registerFallbackValue(
      const Geofence(
        id: 'fallback',
        location: Location(latitude: 0, longitude: 0),
        radiusMeters: 1,
        triggers: {GeofenceEvent.enter},
        iosSettings: IosGeofenceSettings(),
        androidSettings: AndroidGeofenceSettings(initialTriggers: {}),
      ),
    );
    registerFallbackValue((GeofenceCallbackParams _) async {});
    registerFallbackValue(<String>{});
    registerFallbackValue(
      GeofenceZone(
        id: 'fallback',
        name: 'fallback',
        latitude: 0,
        longitude: 0,
        radiusMeters: 100,
        createdAt: DateTime.utc(2026),
      ),
    );
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance = InMemorySharedPreferencesAsync.empty();
    manager = _MockManager();
    storage = GeofenceZoneStorage();
    routeStorage = GeofenceRouteStorage();
    nextId = 0;
    // iOS by default: trusts the OS registry; Android has dedicated tests.
    repository = build();

    when(() => manager.initialize()).thenAnswer((_) async {});
    when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => []);
    when(() => manager.createGeofence(any(), any())).thenAnswer((_) async {});
    when(() => manager.removeGeofenceById(any())).thenAnswer((_) async {});
    when(() => manager.removeAllGeofences()).thenAnswer((_) async {});
  });

  group('addZone', () {
    test('stores zone and registers it with the same id', () async {
      final result = await add(radius: 200);

      expect(result, zone('z_1', name: 'Дом', radius: 200));
      expect(await storage.load(), [result]);
      final geofence = created().single;
      expect(geofence.id, 'z_1');
      expect(geofence.radiusMeters, 200);
      expect(geofence.location.latitude, 41.3);
      expect(geofence.triggers, {GeofenceEvent.enter, GeofenceEvent.exit});
      expect(geofence.iosSettings.initialTrigger, isTrue);
      expect(geofence.androidSettings.initialTriggers, {GeofenceEvent.enter});
      expect(geofence.androidSettings.notificationResponsiveness, Duration.zero);
    });

    test('trims the name', () async {
      final result = await add(name: '  Дом  ');

      expect(result.name, 'Дом');
    });

    test('zone is already stored when createGeofence is called', () async {
      List<GeofenceZone>? storedDuringCall;
      when(() => manager.createGeofence(any(), any())).thenAnswer((_) async {
        storedDuringCall = await storage.load();
      });

      await add();

      expect(storedDuringCall?.map((z) => z.id), ['z_1']);
    });

    test('rolls back storage if createGeofence fails', () async {
      final error = osError(NativeGeofenceErrorCode.missingBackgroundLocationPermission);
      when(() => manager.createGeofence(any(), any())).thenThrow(error);

      await expectLater(add(), throwsA(same(error)));
      expect(await storage.load(), isEmpty);
    });

    test('rollback failure does not mask the original error', () async {
      final error = osError(NativeGeofenceErrorCode.pluginInternal);
      when(() => manager.createGeofence(any(), any())).thenThrow(error);
      final brokenStorage = _MockZoneStorage();
      when(() => brokenStorage.load()).thenAnswer((_) async => []);
      when(() => brokenStorage.save(any())).thenAnswer((_) async {});
      when(() => brokenStorage.remove(any())).thenThrow(Exception('disk full'));
      repository = GeofenceRepository(
        manager: manager,
        zoneStorage: brokenStorage,
        generateId: () => 'z_1',
        isAndroid: false,
      );

      await expectLater(add(), throwsA(same(error)));
      verify(() => brokenStorage.remove('z_1')).called(1);
    });

    group('rejects invalid input without touching the OS', () {
      Future<void> expectRejected(Future<GeofenceZone> Function() call, Matcher matcher) async {
        await expectLater(call(), throwsA(matcher));
        verifyNever(() => manager.createGeofence(any(), any()));
      }

      test('empty name', () async {
        await expectRejected(() => add(name: '   '), isA<InvalidZoneNameException>());
      });

      test('too long name', () async {
        await expectRejected(() => add(name: 'a' * (GeofenceZone.maxNameLength + 1)), isA<InvalidZoneNameException>());
      });

      test('duplicate name, case-insensitive', () async {
        await storage.save(zone('z_0', name: 'Дом'));

        await expectRejected(() => add(name: 'дом'), isA<DuplicateZoneNameException>());
      });

      test('radius out of range', () async {
        await expectRejected(
          () => add(radius: 99),
          isA<InvalidZoneRadiusException>().having((e) => e.radiusMeters, 'radiusMeters', 99),
        );
        await expectRejected(() => add(radius: 301), isA<InvalidZoneRadiusException>());
      });

      test('NaN radius', () async {
        await expectRejected(() => add(radius: double.nan), isA<InvalidZoneRadiusException>());
      });

      test('invalid coordinates', () async {
        await expectRejected(() => add(lat: 91), isA<InvalidZoneLocationException>());
        await expectRejected(() => add(lon: -181), isA<InvalidZoneLocationException>());
      });
    });

    test('21st zone hits the limit', () async {
      for (var i = 0; i < GeofenceRepository.maxZones; i++) {
        await add(name: 'Зона $i');
      }
      clearInteractions(manager);

      await expectLater(
        add(name: 'Ещё одна'),
        throwsA(isA<ZoneLimitReachedException>().having((e) => e.max, 'max', 20)),
      );
      verifyNever(() => manager.createGeofence(any(), any()));
      expect(await storage.load(), hasLength(20));
    });
  });

  group('renameZone', () {
    test('changes the name, keeps the id, leaves the OS alone', () async {
      await storage.save(zone('z_0', name: 'Дом'));

      final renamed = await repository.renameZone('z_0', '  Работа ');

      expect(renamed.id, 'z_0');
      expect(renamed.name, 'Работа');
      expect(await storage.load(), [renamed]);
      verifyZeroInteractions(manager);
    });

    test('unknown id throws ZoneNotFoundException', () async {
      await expectLater(repository.renameZone('missing', 'Дом'), throwsA(isA<ZoneNotFoundException>()));
    });

    test('rejects a name of another zone, allows its own', () async {
      await storage.save(zone('z_0', name: 'Дом'));
      await storage.save(zone('z_1', name: 'Работа'));

      await expectLater(repository.renameZone('z_1', 'ДОМ'), throwsA(isA<DuplicateZoneNameException>()));
      final same = await repository.renameZone('z_0', 'дом');

      expect(same.name, 'дом');
    });
  });

  group('removeZone', () {
    test('removes from the OS first, then from storage', () async {
      await storage.save(zone('z_0'));
      bool? storedDuringCall;
      when(() => manager.removeGeofenceById('z_0')).thenAnswer((_) async {
        storedDuringCall = (await storage.loadById()).containsKey('z_0');
      });

      await repository.removeZone('z_0');

      expect(storedDuringCall, isTrue);
      expect(await storage.load(), isEmpty);
    });

    test('ignores geofenceNotFound', () async {
      await storage.save(zone('z_0'));
      when(() => manager.removeGeofenceById(any())).thenThrow(osError(NativeGeofenceErrorCode.geofenceNotFound));

      await repository.removeZone('z_0');

      expect(await storage.load(), isEmpty);
    });

    test('other OS error is rethrown, zone stays stored', () async {
      await storage.save(zone('z_0'));
      when(() => manager.removeGeofenceById(any())).thenThrow(osError(NativeGeofenceErrorCode.pluginInternal));

      await expectLater(repository.removeZone('z_0'), throwsA(isA<NativeGeofenceException>()));
      expect(await storage.load(), hasLength(1));
    });

    test('unknown zone is a no-op', () async {
      await repository.removeZone('missing');

      verifyNever(() => manager.removeGeofenceById(any()));
    });
  });

  test('removeAllZones clears the OS and storage', () async {
    await storage.save(zone('z_0'));
    await storage.save(zone('z_1'));

    await repository.removeAllZones();

    verify(() => manager.removeAllGeofences()).called(1);
    expect(await storage.load(), isEmpty);
  });

  group('routes cascade', () {
    GeofenceRoute route(String id, String from, String to) =>
        GeofenceRoute(id: id, fromZoneId: from, toZoneId: to, createdAt: now);

    RouteDismissal dismissal(String from, String to) =>
        RouteDismissal(fromZoneId: from, toZoneId: to, dismissedAt: now);

    setUp(() async {
      await storage.save(zone('z_0'));
      await storage.save(zone('z_1'));
      await storage.save(zone('z_2'));
      await routeStorage.save(route('r_01', 'z_0', 'z_1'));
      await routeStorage.save(route('r_20', 'z_2', 'z_0'));
      await routeStorage.save(route('r_12', 'z_1', 'z_2'));
      await routeStorage.writeDismissals([dismissal('z_1', 'z_0'), dismissal('z_2', 'z_1')]);
    });

    test('removeZone removes its routes and dismissals only', () async {
      await repository.removeZone('z_0');

      expect((await routeStorage.load()).map((r) => r.id), ['r_12']);
      expect(await routeStorage.loadDismissals(), [dismissal('z_2', 'z_1')]);
    });

    test('OS error leaves routes untouched', () async {
      when(() => manager.removeGeofenceById(any())).thenThrow(osError(NativeGeofenceErrorCode.pluginInternal));

      await expectLater(repository.removeZone('z_0'), throwsA(isA<NativeGeofenceException>()));
      expect(await routeStorage.load(), hasLength(3));
      expect(await routeStorage.loadDismissals(), hasLength(2));
    });

    test('removeForZone failure does not fail removeZone', () async {
      final broken = _MockRouteStorage();
      when(() => broken.removeForZone(any())).thenThrow(Exception('disk'));
      repository = GeofenceRepository(manager: manager, zoneStorage: storage, routeStorage: broken, isAndroid: false);

      await repository.removeZone('z_0');

      expect((await storage.loadById()).containsKey('z_0'), isFalse);
      verify(() => broken.removeForZone('z_0')).called(1);
    });

    test('removeAllZones removes all routes', () async {
      await repository.removeAllZones();

      expect(await routeStorage.load(), isEmpty);
      expect(await routeStorage.loadDismissals(), isEmpty);
    });

    test('init retains routes of stored zones', () async {
      final spy = _MockRouteStorage();
      when(() => spy.retainZones(any())).thenAnswer((_) async {});
      repository = GeofenceRepository(manager: manager, zoneStorage: storage, routeStorage: spy, isAndroid: false);

      await repository.init();

      verify(() => spy.retainZones({'z_0', 'z_1', 'z_2'})).called(1);
    });

    test('init drops routes of zones missing in storage', () async {
      await storage.remove('z_2');

      await repository.init();

      expect((await routeStorage.load()).map((r) => r.id), ['r_01']);
      expect(await routeStorage.loadDismissals(), [dismissal('z_1', 'z_0')]);
    });

    test('no retainZones if getRegisteredGeofences fails', () async {
      final spy = _MockRouteStorage();
      repository = GeofenceRepository(manager: manager, zoneStorage: storage, routeStorage: spy, isAndroid: false);
      when(() => manager.getRegisteredGeofences()).thenThrow(osError(NativeGeofenceErrorCode.pluginInternal));

      await expectLater(repository.init(), throwsA(isA<NativeGeofenceException>()));
      verifyNever(() => spy.retainZones(any()));
    });
  });

  group('init', () {
    test('initializes the plugin first', () async {
      await repository.init();

      verifyInOrder([() => manager.initialize(), () => manager.getRegisteredGeofences()]);
    });

    test('adopts legacy demo_zone without re-registering it', () async {
      when(
        () => manager.getRegisteredGeofences(),
      ).thenAnswer((_) async => [active('demo_zone', lat: 41.5, lon: 69.5, radius: 250)]);

      final result = await repository.init();

      expect(result.migratedLegacy, isTrue);
      expect(result.registeredIds, isEmpty);
      expect(result.removedOrphanIds, isEmpty);
      expect(await storage.load(), [
        GeofenceZone(
          id: 'demo_zone',
          name: 'Моя зона',
          latitude: 41.5,
          longitude: 69.5,
          radiusMeters: 250,
          createdAt: now,
        ),
      ]);
      verifyNever(() => manager.createGeofence(any(), any()));
      verifyNever(() => manager.removeGeofenceById(any()));
    });

    test('registers a stored zone missing in the OS silently', () async {
      await storage.save(zone('z_0'));

      final result = await repository.init();

      expect(result.registeredIds, ['z_0']);
      final geofence = created().single;
      expect(geofence.id, 'z_0');
      expect(geofence.iosSettings.initialTrigger, isFalse);
      expect(geofence.androidSettings.initialTriggers, isEmpty);
    });

    test('re-registers a zone whose parameters differ', () async {
      await storage.save(zone('z_0', radius: 200));
      when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('z_0', radius: 150)]);

      final result = await repository.init();

      expect(result.registeredIds, ['z_0']);
      expect(created().single.radiusMeters, 200);
    });

    test('leaves a matching zone alone', () async {
      await storage.save(zone('z_0'));
      when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('z_0', lat: 41.3 + 1e-7)]);

      final result = await repository.init();

      expect(result.registeredIds, isEmpty);
      verifyNever(() => manager.createGeofence(any(), any()));
      verifyNever(() => manager.removeGeofenceById(any()));
    });

    test('demo_zone already stored is not migrated again', () async {
      await storage.save(zone('demo_zone', name: 'Дом'));
      when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('demo_zone')]);
      final spy = _SpyZoneStorage(storage);
      repository = GeofenceRepository(manager: manager, zoneStorage: spy, now: () => now, isAndroid: false);

      final result = await repository.init();

      expect(result.migratedLegacy, isFalse);
      expect(spy.saves, 0);
      expect((await storage.load()).single.name, 'Дом');
    });

    test('orphan already gone (geofenceNotFound) counts as removed', () async {
      when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('z_old')]);
      when(() => manager.removeGeofenceById('z_old')).thenThrow(osError(NativeGeofenceErrorCode.geofenceNotFound));

      final result = await repository.init();

      expect(result.removedOrphanIds, ['z_old']);
    });

    test('orphan removal failure is swallowed and not reported', () async {
      when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('z_old'), active('z_old2')]);
      when(() => manager.removeGeofenceById('z_old')).thenThrow(osError(NativeGeofenceErrorCode.pluginInternal));

      final result = await repository.init();

      expect(result.removedOrphanIds, ['z_old2']);
    });

    group('Android', () {
      setUp(() => repository = build(isAndroid: true));

      test('re-registers a matching zone silently', () async {
        await storage.save(zone('z_0'));
        when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('z_0')]);

        final result = await repository.init();

        expect(result.registeredIds, ['z_0']);
        final geofence = created().single;
        expect(geofence.id, 'z_0');
        expect(geofence.iosSettings.initialTrigger, isFalse);
        expect(geofence.androidSettings.initialTriggers, isEmpty);
        verifyNever(() => manager.removeGeofenceById(any()));
      });

      test('migrates demo_zone and removes orphans as on iOS', () async {
        when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('demo_zone'), active('z_old')]);

        final result = await repository.init();

        expect(result.migratedLegacy, isTrue);
        expect(result.removedOrphanIds, ['z_old']);
        // Re-registered silently along with every other stored zone.
        expect(result.registeredIds, ['demo_zone']);
        expect(created().single.iosSettings.initialTrigger, isFalse);
        verifyNever(() => manager.removeGeofenceById('demo_zone'));
      });
    });

    test('removes orphan OS geofences', () async {
      await storage.save(zone('z_0'));
      when(() => manager.getRegisteredGeofences()).thenAnswer((_) async => [active('z_0'), active('z_old')]);

      final result = await repository.init();

      expect(result.removedOrphanIds, ['z_old']);
      verify(() => manager.removeGeofenceById('z_old')).called(1);
      verifyNever(() => manager.removeGeofenceById('z_0'));
    });

    test('failure of one zone is reported, others still register', () async {
      await storage.save(zone('z_0'));
      await storage.save(zone('z_1'));
      await storage.save(zone('z_2'));
      when(
        () => manager.createGeofence(any(that: isA<Geofence>().having((g) => g.id, 'id', 'z_1')), any()),
      ).thenThrow(osError(NativeGeofenceErrorCode.pluginInternal));

      final result = await repository.init();

      expect(result.failedIds, ['z_1']);
      expect(result.registeredIds, ['z_0', 'z_2']);
      expect(await storage.load(), hasLength(3));
    });

    test('getRegisteredGeofences failure is rethrown, nothing removed', () async {
      await storage.save(zone('z_0'));
      when(() => manager.getRegisteredGeofences()).thenThrow(osError(NativeGeofenceErrorCode.pluginInternal));

      await expectLater(repository.init(), throwsA(isA<NativeGeofenceException>()));
      verifyNever(() => manager.createGeofence(any(), any()));
      verifyNever(() => manager.removeGeofenceById(any()));
      verifyNever(() => manager.removeAllGeofences());
      expect(await storage.load(), hasLength(1));
    });
  });
}
