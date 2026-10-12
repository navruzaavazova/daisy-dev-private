import 'dart:async';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/features/geofence/data/geofence_log_storage.dart';
import 'package:geofence_demo/features/geofence/data/route_completion_storage.dart';
import 'package:geofence_demo/features/geofence/domain/geofence_log_entry.dart';
import 'package:geofence_demo/features/geofence/domain/route_completion.dart';
import 'package:geofence_demo/features/geofence/presentation/event_log_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockLogStorage extends Mock implements GeofenceLogStorage {}

class _MockCompletionStorage extends Mock implements RouteCompletionStorage {}

void main() {
  late _MockLogStorage storage;
  late _MockCompletionStorage completionStorage;
  late ReceivePort port;
  late int registrations;
  late EventLogController controller;
  late bool disposed;

  GeofenceLogEntry entry(String zoneId) =>
      GeofenceLogEntry(type: GeofenceLogType.enter, timestamp: DateTime(2026, 10, 9), zoneId: zoneId, zoneName: 'Дом');

  RouteCompletion completion(String routeId) => RouteCompletion(
    routeId: routeId,
    fromZoneId: 'z_1',
    toZoneId: 'z_2',
    departedAt: DateTime(2026, 10, 9, 8),
    arrivedAt: DateTime(2026, 10, 9, 8, 23),
  );

  void disposeController() {
    disposed = true;
    controller.dispose();
  }

  setUp(() {
    storage = _MockLogStorage();
    completionStorage = _MockCompletionStorage();
    port = ReceivePort();
    registrations = 0;
    disposed = false;
    when(() => storage.load()).thenAnswer((_) async => [entry('z_1')]);
    when(() => storage.clear()).thenAnswer((_) async {});
    when(() => completionStorage.load()).thenAnswer((_) async => [completion('r_1')]);
    when(() => completionStorage.clear()).thenAnswer((_) async {});
    controller = EventLogController(
      storage: storage,
      completionStorage: completionStorage,
      registerPort: () {
        registrations++;
        return port;
      },
    );
  });

  tearDown(() {
    if (!disposed) controller.dispose();
    port.close();
  });

  test('init loads entries', () async {
    await controller.init();

    expect(controller.entries.map((e) => e.zoneId), ['z_1']);
  });

  test('repeated init registers the port once', () async {
    await controller.init();
    await controller.init();

    expect(registrations, 1);
    verify(() => storage.load()).called(2);
  });

  test('message from the callback isolate reloads entries', () async {
    await controller.init();
    when(() => storage.load()).thenAnswer((_) async => [entry('z_2'), entry('z_1')]);

    port.sendPort.send('enter');
    await pumpEventQueue();

    verify(() => storage.load()).called(2);
    expect(controller.entries.map((e) => e.zoneId), ['z_2', 'z_1']);
  });

  test('only the latest reload is applied', () async {
    final slow = Completer<List<GeofenceLogEntry>>();
    when(() => storage.load()).thenAnswer((_) => slow.future);
    final first = controller.reload();
    when(() => storage.load()).thenAnswer((_) async => [entry('z_new')]);
    final second = controller.reload();

    await second;
    slow.complete([entry('z_old')]);
    await first;

    expect(controller.entries.map((e) => e.zoneId), ['z_new']);
  });

  test('clear wipes storage and list', () async {
    await controller.init();
    when(() => storage.load()).thenAnswer((_) async => []);

    await controller.clear();

    verify(() => storage.clear()).called(1);
    expect(controller.entries, isEmpty);
  });

  test('reload error keeps old entries', () async {
    await controller.init();
    when(() => storage.load()).thenThrow(Exception('disk'));

    await expectLater(controller.reload(), completes);

    expect(controller.entries.map((e) => e.zoneId), ['z_1']);
  });

  test('no reload after dispose', () async {
    await controller.init();
    final sendPort = port.sendPort;

    disposeController();
    sendPort.send('enter');
    await pumpEventQueue();

    verify(() => storage.load()).called(1);
  });

  group('route completions', () {
    test('init loads both lists', () async {
      await controller.init();

      expect(controller.entries.map((e) => e.zoneId), ['z_1']);
      expect(controller.completions.map((c) => c.routeId), ['r_1']);
    });

    test('message from the callback isolate reloads both', () async {
      await controller.init();
      when(() => completionStorage.load()).thenAnswer((_) async => [completion('r_2'), completion('r_1')]);

      port.sendPort.send('enter');
      await pumpEventQueue();

      verify(() => storage.load()).called(2);
      verify(() => completionStorage.load()).called(2);
      expect(controller.completions.map((c) => c.routeId), ['r_2', 'r_1']);
    });

    test('failure of one list leaves the other updated', () async {
      await controller.init();
      when(() => completionStorage.load()).thenThrow(Exception('disk'));
      when(() => storage.load()).thenAnswer((_) async => [entry('z_2')]);

      await controller.reload();

      expect(controller.entries.map((e) => e.zoneId), ['z_2']);
      expect(controller.completions.map((c) => c.routeId), ['r_1']);

      when(() => storage.load()).thenThrow(Exception('disk'));
      when(() => completionStorage.load()).thenAnswer((_) async => [completion('r_3')]);

      await controller.reload();

      expect(controller.entries.map((e) => e.zoneId), ['z_2']);
      expect(controller.completions.map((c) => c.routeId), ['r_3']);
    });

    test('clear wipes both storages', () async {
      await controller.init();
      when(() => storage.load()).thenAnswer((_) async => []);
      when(() => completionStorage.load()).thenAnswer((_) async => []);

      await controller.clear();

      verify(() => storage.clear()).called(1);
      verify(() => completionStorage.clear()).called(1);
      expect(controller.entries, isEmpty);
      expect(controller.completions, isEmpty);
    });

    test('clear of one storage failing still clears the other', () async {
      when(() => storage.clear()).thenThrow(Exception('disk'));

      await controller.clear();

      verify(() => completionStorage.clear()).called(1);
    });
  });
}
