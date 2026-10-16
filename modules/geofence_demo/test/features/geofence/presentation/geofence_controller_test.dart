import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/core/permissions/permission_service.dart';
import 'package:geofence_demo/features/geofence/data/geofence_repository.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_zone_exception.dart';
import 'package:geofence_demo/features/geofence/presentation/geofence_controller.dart';
import 'package:geofence_demo/features/geofence/presentation/zone_draft.dart';
import 'package:latlong2/latlong.dart';
import 'package:mocktail/mocktail.dart';
import 'package:native_geofence/native_geofence.dart';

class _MockRepository extends Mock implements GeofenceRepository {}

class _MockPermissions extends Mock implements PermissionService {}

void main() {
  late _MockRepository repository;
  late _MockPermissions permissions;
  late GeofenceController controller;

  const point = LatLng(41.3111, 69.2797);
  const other = LatLng(41.32, 69.29);
  // Foreground location is off so init() doesn't hit Geolocator.
  const noLocation = PermissionsState(foregroundLocation: false, backgroundLocation: false, notifications: true);

  GeofenceZone zone(String id, String name, {double radius = 150}) => GeofenceZone(
    id: id,
    name: name,
    latitude: point.latitude,
    longitude: point.longitude,
    radiusMeters: radius,
    createdAt: DateTime.utc(2026, 10, 9, 12),
  );

  When<Future<GeofenceZone>> whenAddZone() => when(
    () => repository.addZone(
      name: any(named: 'name'),
      latitude: any(named: 'latitude'),
      longitude: any(named: 'longitude'),
      radiusMeters: any(named: 'radiusMeters'),
    ),
  );

  void verifyAddZoneNever() => verifyNever(
    () => repository.addZone(
      name: any(named: 'name'),
      latitude: any(named: 'latitude'),
      longitude: any(named: 'longitude'),
      radiusMeters: any(named: 'radiusMeters'),
    ),
  );

  Future<void> initWith(List<GeofenceZone> zones) async {
    when(() => repository.zones()).thenAnswer((_) async => zones);
    await controller.init();
  }

  setUp(() {
    repository = _MockRepository();
    permissions = _MockPermissions();

    when(() => repository.init()).thenAnswer((_) async => const ReconcileResult());
    when(() => repository.zones()).thenAnswer((_) async => []);
    whenAddZone().thenAnswer(
      (i) async => zone('z_new', i.namedArguments[#name] as String, radius: i.namedArguments[#radiusMeters] as double),
    );
    when(() => repository.removeZone(any())).thenAnswer((_) async {});
    when(() => repository.removeAllZones()).thenAnswer((_) async {});
    when(() => permissions.requestAll()).thenAnswer((_) async => noLocation);
    when(() => permissions.current()).thenAnswer((_) async => noLocation);

    controller = GeofenceController(repository: repository, permissions: permissions);
  });

  tearDown(() => controller.dispose());

  group('init', () {
    test('requests permissions before repository init', () async {
      await controller.init();

      verifyInOrder([() => permissions.requestAll(), () => repository.init(), () => repository.zones()]);
    });

    test('loads zones', () async {
      await initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа')]);

      expect(controller.zones.map((z) => z.id), ['z_1', 'z_2']);
      expect(controller.initialized, isTrue);
      expect(controller.busy, isFalse);
      expect(controller.error, isNull);
      expect(controller.permissionsState, noLocation);
    });

    test('failed ids become unregistered zones', () async {
      when(() => repository.init()).thenAnswer((_) async => const ReconcileResult(failedIds: ['z_2']));

      await initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа')]);

      expect(controller.unregisteredZoneIds, {'z_2'});
      expect(controller.error, 'Не удалось восстановить зон: 1');
    });

    test('failed reconcile still loads zones', () async {
      when(() => repository.init()).thenThrow(NativeGeofenceException(code: NativeGeofenceErrorCode.pluginInternal));

      await initWith([zone('z_1', 'Дом')]);

      expect(controller.zones, hasLength(1));
      expect(controller.error, contains('pluginInternal'));
      expect(controller.busy, isFalse);
    });

    test('failed zones read leaves list empty', () async {
      when(() => repository.zones()).thenThrow(Exception('disk'));

      await controller.init();

      expect(controller.zones, isEmpty);
      expect(controller.error, isNotNull);
      expect(controller.initialized, isTrue);
      expect(controller.busy, isFalse);
    });
  });

  group('draft', () {
    test('cannot start before init', () {
      expect(controller.startDraft(point), isFalse);
      expect(controller.draft, isNull);
    });

    test('created with default radius, second call moves center', () async {
      await controller.init();

      expect(controller.startDraft(point), isTrue);
      expect(controller.draft, const ZoneDraft(center: point, radiusMeters: 150));

      controller.setDraftRadius(250);
      expect(controller.startDraft(other), isTrue);
      expect(controller.draft, const ZoneDraft(center: other, radiusMeters: 250));
    });

    test('start clears selection', () async {
      await initWith([zone('z_1', 'Дом')]);
      controller.selectZone('z_1');

      controller.startDraft(point);

      expect(controller.selectedZoneId, isNull);
    });

    test('radius is clamped to 100..300 m', () async {
      await controller.init();
      controller.startDraft(point);

      controller.setDraftRadius(50);
      expect(controller.draft?.radiusMeters, GeofenceController.minRadius);

      controller.setDraftRadius(1000);
      expect(controller.draft?.radiusMeters, GeofenceController.maxRadius);
    });

    test('radius without draft is a no-op', () async {
      await controller.init();
      var notified = false;
      controller.addListener(() => notified = true);

      controller.setDraftRadius(200);

      expect(controller.draft, isNull);
      expect(notified, isFalse);
    });

    test('cancel removes draft', () async {
      await controller.init();
      controller.startDraft(point);

      controller.cancelDraft();

      expect(controller.draft, isNull);
    });

    test('limit of 20 zones blocks drafts', () async {
      await initWith([for (var i = 0; i < 20; i++) zone('z_$i', 'Зона $i')]);

      expect(controller.limitReached, isTrue);
      expect(controller.canAddZone, isFalse);
      expect(controller.startDraft(point), isFalse);
      expect(controller.draft, isNull);
    });
  });

  group('saveDraft', () {
    setUp(() async {
      await initWith([zone('z_1', 'Работа')]);
      controller
        ..startDraft(point)
        ..setDraftRadius(200);
    });

    test('adds zone to the end and selects it', () async {
      final result = await controller.saveDraft('Дом');

      expect(result, isNull);
      verify(
        () => repository.addZone(name: 'Дом', latitude: point.latitude, longitude: point.longitude, radiusMeters: 200),
      ).called(1);
      expect(controller.zones.map((z) => z.id), ['z_1', 'z_new']);
      expect(controller.draft, isNull);
      expect(controller.selectedZoneId, 'z_new');
    });

    test('duplicate name keeps draft and global error', () async {
      whenAddZone().thenThrow(const DuplicateZoneNameException('Дом'));

      final result = await controller.saveDraft('Дом');

      expect(result, 'Зона «Дом» уже существует');
      expect(controller.draft, isNotNull);
      expect(controller.error, isNull);
      expect(controller.busy, isFalse);
    });

    test('missing background permission keeps draft', () async {
      whenAddZone().thenThrow(
        NativeGeofenceException(code: NativeGeofenceErrorCode.missingBackgroundLocationPermission),
      );

      final result = await controller.saveDraft('Дом');

      expect(result, 'Нет фонового доступа к геолокации («Всегда»)');
      expect(controller.draft, isNotNull);
    });

    test('limit reached reloads zones', () async {
      whenAddZone().thenThrow(const ZoneLimitReachedException(20));
      clearInteractions(repository);

      final result = await controller.saveDraft('Дом');

      expect(result, 'Можно отслеживать не больше 20 зон');
      verify(() => repository.zones()).called(1);
    });

    test('dialog error leaves existing global error untouched', () async {
      when(() => repository.removeZone(any())).thenThrow(Exception('boom'));
      await controller.deleteZone('z_1');
      final globalError = controller.error;
      whenAddZone().thenThrow(const DuplicateZoneNameException('Дом'));

      await controller.saveDraft('Дом');

      expect(globalError, contains('boom'));
      expect(controller.error, globalError);
    });

    test('without draft returns error and does not add', () async {
      controller.cancelDraft();

      final result = await controller.saveDraft('Дом');

      expect(result, isNotNull);
      verifyAddZoneNever();
    });

    test('second call while first is in flight is rejected', () async {
      final completer = Completer<GeofenceZone>();
      whenAddZone().thenAnswer((_) => completer.future);

      final first = controller.saveDraft('Дом');
      final second = await controller.saveDraft('Дача');
      completer.complete(zone('z_new', 'Дом'));

      expect(await first, isNull);
      expect(second, isNotNull);
      verify(
        () => repository.addZone(
          name: any(named: 'name'),
          latitude: any(named: 'latitude'),
          longitude: any(named: 'longitude'),
          radiusMeters: any(named: 'radiusMeters'),
        ),
      ).called(1);
    });

    test('busy is true while request is in flight', () async {
      final completer = Completer<GeofenceZone>();
      whenAddZone().thenAnswer((_) => completer.future);

      final future = controller.saveDraft('Дом');
      expect(controller.busy, isTrue);

      completer.complete(zone('z_new', 'Дом'));
      await future;
      expect(controller.busy, isFalse);
    });
  });

  group('renameZone', () {
    setUp(() => initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа'), zone('z_3', 'Дача')]));

    test('replaces name in place', () async {
      when(() => repository.renameZone('z_2', 'Офис')).thenAnswer((_) async => zone('z_2', 'Офис'));

      final result = await controller.renameZone('z_2', 'Офис');

      expect(result, isNull);
      expect(controller.zones.map((z) => z.name), ['Дом', 'Офис', 'Дача']);
    });

    test('zone not found reloads zones', () async {
      when(() => repository.renameZone(any(), any())).thenThrow(const ZoneNotFoundException('z_2'));
      when(() => repository.zones()).thenAnswer((_) async => [zone('z_1', 'Дом')]);

      final result = await controller.renameZone('z_2', 'Офис');

      expect(result, 'Зона не найдена');
      expect(controller.zones.map((z) => z.id), ['z_1']);
    });
  });

  group('deleteZone', () {
    setUp(() async {
      when(() => repository.init()).thenAnswer((_) async => const ReconcileResult(failedIds: ['z_1']));
      await initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа')]);
      controller.selectZone('z_1');
    });

    test('removes zone, selection and unregistered id', () async {
      await controller.deleteZone('z_1');

      verify(() => repository.removeZone('z_1')).called(1);
      expect(controller.zones.map((z) => z.id), ['z_2']);
      expect(controller.selectedZoneId, isNull);
      expect(controller.unregisteredZoneIds, isEmpty);
      expect(controller.error, isNull);
    });

    test('OS error is reported and zone stays', () async {
      when(
        () => repository.removeZone(any()),
      ).thenThrow(NativeGeofenceException(code: NativeGeofenceErrorCode.pluginInternal));

      await controller.deleteZone('z_1');

      expect(controller.error, contains('pluginInternal'));
      expect(controller.zones, hasLength(2));
      expect(controller.busy, isFalse);
    });

    test('ignored while busy', () async {
      final completer = Completer<void>();
      when(() => repository.removeZone('z_2')).thenAnswer((_) => completer.future);

      final first = controller.deleteZone('z_2');
      await controller.deleteZone('z_1');
      completer.complete();
      await first;

      verifyNever(() => repository.removeZone('z_1'));
    });
  });

  group('deleteAllZones', () {
    test('clears zones, selection and unregistered ids', () async {
      when(() => repository.init()).thenAnswer((_) async => const ReconcileResult(failedIds: ['z_2']));
      await initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа')]);
      controller.selectZone('z_1');

      await controller.deleteAllZones();

      verify(() => repository.removeAllZones()).called(1);
      expect(controller.zones, isEmpty);
      expect(controller.selectedZoneId, isNull);
      expect(controller.unregisteredZoneIds, isEmpty);
    });

    test('canDeleteAll needs zones and an idle controller', () async {
      await controller.init();
      expect(controller.canDeleteAll, isFalse);

      await initWith([zone('z_1', 'Дом')]);
      expect(controller.canDeleteAll, isTrue);

      final completer = Completer<void>();
      when(() => repository.removeZone('z_1')).thenAnswer((_) => completer.future);
      final future = controller.deleteZone('z_1');
      expect(controller.canDeleteAll, isFalse);
      completer.complete();
      await future;
    });

    test('no-op without zones', () async {
      await controller.init();

      await controller.deleteAllZones();

      verifyNever(() => repository.removeAllZones());
    });

    test('error is reported and zones reloaded', () async {
      await initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа')]);
      when(() => repository.removeAllZones()).thenThrow(Exception('boom'));
      when(() => repository.zones()).thenAnswer((_) async => [zone('z_2', 'Работа')]);

      await controller.deleteAllZones();

      expect(controller.error, contains('boom'));
      expect(controller.zones.map((z) => z.id), ['z_2']);
    });
  });

  group('selectZone', () {
    setUp(() => initWith([zone('z_1', 'Дом'), zone('z_2', 'Работа')]));

    test('toggles selection', () {
      controller.selectZone('z_1');
      expect(controller.selectedZoneId, 'z_1');

      controller.selectZone('z_1');
      expect(controller.selectedZoneId, isNull);
    });

    test('unknown id clears selection', () {
      controller
        ..selectZone('z_1')
        ..selectZone('z_404');

      expect(controller.selectedZoneId, isNull);
    });

    test('no-op while a draft exists', () {
      controller
        ..startDraft(point)
        ..selectZone('z_1');

      expect(controller.selectedZoneId, isNull);
    });

    test('selectedZone returns the zone', () {
      controller.selectZone('z_2');

      expect(controller.selectedZone?.name, 'Работа');
    });
  });

  group('names', () {
    test('empty name and duplicate are rejected', () async {
      await initWith([zone('z_1', 'Дом')]);

      expect(controller.validateZoneName('  '), 'Название зоны: от 1 до 40 символов');
      expect(controller.validateZoneName('дом'), 'Зона «дом» уже существует');
      expect(controller.validateZoneName('Работа'), isNull);
    });

    test('own name is not a duplicate, in any case', () async {
      await initWith([zone('z_1', 'Дом')]);

      expect(controller.validateZoneName('Дом', exceptZoneId: 'z_1'), isNull);
      expect(controller.validateZoneName('ДОМ', exceptZoneId: 'z_1'), isNull);
    });

    test('suggests «Зона 1» for an empty list', () async {
      await controller.init();

      expect(controller.suggestZoneName(), 'Зона 1');
    });

    test('suggests the first free number', () async {
      await initWith([zone('z_1', 'Зона 1'), zone('z_3', 'Зона 3')]);

      expect(controller.suggestZoneName(), 'Зона 2');
    });
  });

  group('iOS', () {
    const granted = PermissionsState(foregroundLocation: true, backgroundLocation: true, notifications: true);

    late GeofenceController ios;

    setUp(() => ios = GeofenceController(repository: repository, permissions: permissions, isIos: true));
    tearDown(() => ios.dispose());

    test('saveDraft without foreground location returns a text and skips the repository', () async {
      await ios.init();
      ios.startDraft(point);

      final result = await ios.saveDraft('Дом');

      expect(result, 'Нет разрешения на геолокацию');
      verifyAddZoneNever();
      expect(ios.draft, isNotNull);
      expect(ios.busy, isFalse);
      expect(ios.error, isNull);
    });

    test('saveDraft works once foreground location is granted', () async {
      await ios.init();
      ios.startDraft(point);
      // Not through init(): with location granted it would call Geolocator.
      when(() => permissions.current()).thenAnswer((_) async => granted);
      await ios.onResumed();

      final result = await ios.saveDraft('Дом');

      expect(result, isNull);
      expect(ios.zones.single.name, 'Дом');
    });

    test('Android without foreground location still asks the repository', () async {
      await initWith([]);
      controller.startDraft(point);
      whenAddZone().thenThrow(NativeGeofenceException(code: NativeGeofenceErrorCode.missingLocationPermission));

      final result = await controller.saveDraft('Дом');

      expect(result, 'Нет разрешения на геолокацию');
      verify(
        () => repository.addZone(
          name: any(named: 'name'),
          latitude: any(named: 'latitude'),
          longitude: any(named: 'longitude'),
          radiusMeters: any(named: 'radiusMeters'),
        ),
      ).called(1);
    });
  });

  group('misc', () {
    test('resume replaces the preliminary result of requestAll', () async {
      // iOS: "Always" is reported as denied while its system prompt is still open.
      when(() => permissions.requestAll()).thenAnswer(
        (_) async => const PermissionsState(foregroundLocation: true, backgroundLocation: false, notifications: true),
      );
      when(() => permissions.current()).thenAnswer(
        (_) async => const PermissionsState(foregroundLocation: true, backgroundLocation: true, notifications: true),
      );
      await controller.requestPermissions();
      expect(controller.permissionsState!.readyForBackground, isFalse);

      await controller.onResumed();

      expect(controller.permissionsState!.readyForBackground, isTrue);
    });

    test('resume refreshes permissions and notifies', () async {
      var notified = false;
      controller.addListener(() => notified = true);

      await controller.onResumed();

      verify(() => permissions.current()).called(1);
      expect(notified, isTrue);
    });

    test('requestPermissions is a no-op while busy', () async {
      await initWith([zone('z_1', 'Дом')]);
      clearInteractions(permissions);
      final completer = Completer<void>();
      when(() => repository.removeZone('z_1')).thenAnswer((_) => completer.future);

      final future = controller.deleteZone('z_1');
      await controller.requestPermissions();
      completer.complete();
      await future;

      verifyNever(() => permissions.requestAll());
    });

    test('dismissError clears error', () async {
      when(() => repository.init()).thenThrow(Exception('boom'));
      await controller.init();
      expect(controller.error, isNotNull);

      controller.dismissError();

      expect(controller.error, isNull);
    });

    test('dispose during deleteZone does not throw', () async {
      final local = GeofenceController(repository: repository, permissions: permissions);
      when(() => repository.zones()).thenAnswer((_) async => [zone('z_1', 'Дом')]);
      await local.init();
      final completer = Completer<void>();
      when(() => repository.removeZone('z_1')).thenAnswer((_) => completer.future);

      final future = local.deleteZone('z_1');
      local.dispose();
      completer.complete();

      await expectLater(future, completes);
    });
  });
}
