import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geofence_demo/core/permissions/permission_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  const granted = PermissionStatus.granted;
  const denied = PermissionStatus.denied;

  late List<Permission> requested;
  late List<Permission> read;
  late int accuracyCalls;

  PermissionService service({
    Map<Permission, PermissionStatus> statuses = const {},
    TargetPlatform platform = TargetPlatform.iOS,
    Future<LocationAccuracyStatus> Function()? accuracy,
  }) => PermissionService(
    request: (p) async {
      requested.add(p);
      return statuses[p] ?? granted;
    },
    status: (p) async {
      read.add(p);
      return statuses[p] ?? granted;
    },
    accuracy: () {
      accuracyCalls++;
      return (accuracy ?? () async => LocationAccuracyStatus.precise)();
    },
    platform: () => platform,
  );

  setUp(() {
    requested = [];
    read = [];
    accuracyCalls = 0;
  });

  group('requestAll', () {
    test('asks when-in-use, then always, then notifications', () async {
      final state = await service().requestAll();

      expect(requested, [Permission.locationWhenInUse, Permission.locationAlways, Permission.notification]);
      expect(state.foregroundLocation, isTrue);
      expect(state.backgroundLocation, isTrue);
      expect(state.notifications, isTrue);
      expect(state.preciseLocation, isTrue);
      expect(state.readyForBackground, isTrue);
    });

    test('denied foreground: always is not requested', () async {
      final state = await service(statuses: {Permission.locationWhenInUse: denied}).requestAll();

      expect(requested, [Permission.locationWhenInUse, Permission.notification]);
      expect(state.foregroundLocation, isFalse);
      expect(state.backgroundLocation, isFalse);
      expect(state.readyForBackground, isFalse);
    });

    test('iOS: denied foreground does not read the accuracy', () async {
      final state = await service(statuses: {Permission.locationWhenInUse: denied}).requestAll();

      expect(accuracyCalls, 0);
      expect(state.preciseLocation, isTrue);
    });

    test('iOS: always still pending (denied) is reported as not granted', () async {
      // permission_handler answers `denied` while the system "Always" prompt is still open.
      final state = await service(statuses: {Permission.locationAlways: denied}).requestAll();

      expect(state.foregroundLocation, isTrue);
      expect(state.backgroundLocation, isFalse);
      expect(state.readyForBackground, isFalse);
    });

    test('provisional notifications count as granted', () async {
      final state = await service(statuses: {Permission.notification: PermissionStatus.provisional}).requestAll();

      expect(state.notifications, isTrue);
    });

    test('iOS: reduced accuracy makes the state not ready', () async {
      final state = await service(accuracy: () async => LocationAccuracyStatus.reduced).requestAll();

      expect(state.preciseLocation, isFalse);
      expect(state.readyForBackground, isFalse);
    });
  });

  group('current', () {
    test('reads statuses without requesting', () async {
      final state = await service(statuses: {Permission.locationAlways: PermissionStatus.permanentlyDenied}).current();

      expect(requested, isEmpty);
      expect(read, [Permission.locationWhenInUse, Permission.locationAlways, Permission.notification]);
      expect(state.foregroundLocation, isTrue);
      expect(state.backgroundLocation, isFalse);
    });

    test('iOS: reduced accuracy', () async {
      final state = await service(accuracy: () async => LocationAccuracyStatus.reduced).current();

      expect(accuracyCalls, 1);
      expect(state.preciseLocation, isFalse);
      expect(state.readyForBackground, isFalse);
    });

    test('iOS: precise and unknown accuracy count as precise', () async {
      for (final status in [LocationAccuracyStatus.precise, LocationAccuracyStatus.unknown]) {
        final state = await service(accuracy: () async => status).current();

        expect(state.preciseLocation, isTrue, reason: '$status');
      }
    });

    test('iOS: accuracy failure counts as precise', () async {
      final state = await service(accuracy: () async => throw Exception('no plugin')).current();

      expect(state.preciseLocation, isTrue);
      expect(state.readyForBackground, isTrue);
    });

    test('iOS: accuracy is not read without foreground location', () async {
      final state = await service(statuses: {Permission.locationWhenInUse: denied}).current();

      expect(accuracyCalls, 0);
      expect(state.preciseLocation, isTrue);
    });

    test('Android: accuracy is never read', () async {
      final android = service(platform: TargetPlatform.android, accuracy: () async => LocationAccuracyStatus.reduced);

      final requestedState = await android.requestAll();
      final currentState = await android.current();

      expect(accuracyCalls, 0);
      expect(requestedState.preciseLocation, isTrue);
      expect(currentState.preciseLocation, isTrue);
    });
  });

  test('preciseLocation defaults to true', () {
    const state = PermissionsState(foregroundLocation: true, backgroundLocation: true, notifications: true);

    expect(state.preciseLocation, isTrue);
    expect(state.readyForBackground, isTrue);
  });
}
