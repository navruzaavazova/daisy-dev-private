import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:health_sports/bluetooth/data/bluetooth_service.dart';
import 'package:health_sports/bluetooth/domain/bluetooth_device_type.dart';
import 'package:health_sports/bluetooth/domain/scanned_device.dart';
import 'package:health_sports/bluetooth/presentation/bloc/bluetooth_connection_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _MockBluetoothService extends Mock implements IBluetoothService {}

class _MockScanResult extends Mock implements ScanResult {}

class _MockBluetoothDevice extends Mock implements BluetoothDevice {}

ScanResult _fakeScanResult({required String id, required String name}) {
  final result = _MockScanResult();
  final device = _MockBluetoothDevice();
  when(() => result.device).thenReturn(device);
  when(() => device.remoteId).thenReturn(DeviceIdentifier(id));
  when(() => device.platformName).thenReturn(name);
  when(() => device.isConnected).thenReturn(false);
  when(() => device.connectionState)
      .thenAnswer((_) => const Stream.empty());
  return result;
}

BluetoothDevice _fakeSystemDevice({
  required String id,
  required String name,
  bool isConnected = false,
}) {
  final device = _MockBluetoothDevice();
  when(() => device.remoteId).thenReturn(DeviceIdentifier(id));
  when(() => device.platformName).thenReturn(name);
  when(() => device.isConnected).thenReturn(isConnected);
  when(() => device.connectionState)
      .thenAnswer((_) => const Stream.empty());
  return device;
}

void main() {
  late _MockBluetoothService mockBle;

  setUp(() {
    mockBle = _MockBluetoothService();
    when(() => mockBle.stopScan()).thenAnswer((_) async {});
    when(() => mockBle.bondedDevices()).thenAnswer((_) async => []);
    when(() => mockBle.systemDevices()).thenAnswer((_) async => []);
  });

  BluetoothConnectionBloc buildBloc() =>
      BluetoothConnectionBloc(bluetoothService: mockBle);

  void stubAdapterOn() {
    when(() => mockBle.adapterState)
        .thenAnswer((_) => Stream.value(BluetoothAdapterState.on));
  }

  void stubNoResults() {
    when(() => mockBle.scanResults).thenAnswer((_) => const Stream.empty());
  }

  void stubStartScan() {
    when(() => mockBle.startScan(timeout: any(named: 'timeout')))
        .thenAnswer((_) async {});
  }

  // ── Initial state ──────────────────────────────────────────────────────────

  test('initial state has phase=checking and empty devices', () {
    stubAdapterOn();
    final bloc = buildBloc();
    expect(bloc.state.phase, ScanPhase.checking);
    expect(bloc.state.devices, isEmpty);
    expect(bloc.state.connectionStatuses, isEmpty);
    bloc.close();
  });

  // ── Adapter already on ─────────────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'StartScan when adapter is on emits checking → scanning → done',
    build: () {
      stubAdapterOn();
      stubNoResults();
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    expect: () => [
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.checking),
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.scanning),
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.done),
    ],
  );

  // ── Adapter off ────────────────────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'StartScan when adapter is off emits checking → bluetoothOff',
    build: () {
      when(() => mockBle.adapterState)
          .thenAnswer((_) => Stream.value(BluetoothAdapterState.off));
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    expect: () => [
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.checking),
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.bluetoothOff),
    ],
  );

  // ── Adapter off then turns on ──────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'adapter turning on after bluetoothOff triggers scan',
    build: () {
      var callCount = 0;
      when(() => mockBle.adapterState).thenAnswer((_) {
        callCount++;
        if (callCount == 1) return Stream.value(BluetoothAdapterState.off);
        return Stream<BluetoothAdapterState>.fromFuture(
          Future.delayed(
            const Duration(milliseconds: 20),
            () => BluetoothAdapterState.on,
          ),
        );
      });
      stubNoResults();
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    wait: const Duration(milliseconds: 200),
    expect: () => [
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.checking),
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.bluetoothOff),
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.scanning),
      isA<BluetoothScanState>()
          .having((s) => s.phase, 'phase', ScanPhase.done),
    ],
  );

  // ── Known devices discovered ───────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'Whoop and Garmin devices are found with correct knownType',
    build: () {
      final whoopResult = _fakeScanResult(id: 'aa:bb:cc', name: 'WHOOP 4.0');
      final garminResult =
          _fakeScanResult(id: 'dd:ee:ff', name: 'Garmin Vivoactive 4');
      stubAdapterOn();
      when(() => mockBle.scanResults).thenAnswer(
        (_) => Stream.fromIterable([
          [whoopResult],
          [whoopResult, garminResult],
        ]),
      );
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    verify: (bloc) {
      expect(bloc.state.devices.length, 2);
      expect(
        bloc.state.devices
            .any((d) => d.knownType == BluetoothDeviceType.whoop),
        isTrue,
      );
      expect(
        bloc.state.devices
            .any((d) => d.knownType == BluetoothDeviceType.garmin),
        isTrue,
      );
    },
  );

  // ── Unknown device ─────────────────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'unknown device has knownType=null and preserves displayName',
    build: () {
      final unknownResult =
          _fakeScanResult(id: '11:22:33', name: 'Polar H10');
      stubAdapterOn();
      when(() => mockBle.scanResults)
          .thenAnswer((_) => Stream.value([unknownResult]));
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    verify: (bloc) {
      expect(bloc.state.devices.length, 1);
      expect(bloc.state.devices.first.knownType, isNull);
      expect(bloc.state.devices.first.displayName, 'Polar H10');
    },
  );

  // ── Deduplication ──────────────────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'same device appearing in multiple batches is not duplicated',
    build: () {
      final result = _fakeScanResult(id: 'aa:bb:cc', name: 'WHOOP 4.0');
      stubAdapterOn();
      when(() => mockBle.scanResults).thenAnswer(
        (_) => Stream.fromIterable([
          [result],
          [result],
          [result],
        ]),
      );
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    verify: (bloc) {
      expect(bloc.state.devices.length, 1);
    },
  );

  // ── Rescan resets state ────────────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'second StartScan resets devices and restarts scan',
    build: () {
      final result = _fakeScanResult(id: 'aa:bb:cc', name: 'WHOOP 4.0');
      stubAdapterOn();
      when(() => mockBle.scanResults)
          .thenAnswer((_) => Stream.value([result]));
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const StartScan());
      await Future<void>.delayed(const Duration(milliseconds: 30));
      bloc.add(const StartScan());
    },
    wait: const Duration(milliseconds: 200),
    verify: (bloc) {
      expect(bloc.state.devices.length, 1);
      expect(bloc.state.phase, ScanPhase.done);
    },
  );

  // ── System-connected devices ───────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'system-connected devices appear with isSystemConnected=true',
    build: () {
      final systemDevice =
          _fakeSystemDevice(id: 'aa:bb:cc', name: 'WHOOP 4.0');
      stubAdapterOn();
      stubNoResults();
      stubStartScan();
      when(() => mockBle.systemDevices())
          .thenAnswer((_) async => [systemDevice]);
      return buildBloc();
    },
    act: (bloc) => bloc.add(const StartScan()),
    verify: (bloc) {
      expect(bloc.state.devices.isNotEmpty, isTrue);
      expect(bloc.state.devices.first.isSystemConnected, isTrue);
      expect(bloc.state.devices.first.knownType, BluetoothDeviceType.whoop);
    },
  );

  // ── Connect / Disconnect ───────────────────────────────────────────────────

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'ConnectDevice sets status to connecting then connected on success',
    build: () {
      final ctrl = StreamController<BluetoothConnectionState>.broadcast();
      final device = _fakeSystemDevice(id: 'aa:bb:cc', name: 'WHOOP 4.0');
      // Emit connected from inside connect() so timing is deterministic
      when(() => device.connect(
            license: License.free,
            timeout: const Duration(seconds: 10),
          )).thenAnswer((_) async {
        ctrl.add(BluetoothConnectionState.connected);
      });
      when(() => device.connectionState).thenAnswer((_) => ctrl.stream);
      when(() => device.isConnected).thenReturn(false);
      when(() => mockBle.systemDevices()).thenAnswer((_) async => [device]);
      stubAdapterOn();
      stubNoResults();
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const StartScan());
      await Future<void>.delayed(const Duration(milliseconds: 100));
      bloc.add(const ConnectDevice('aa:bb:cc'));
    },
    wait: const Duration(milliseconds: 200),
    verify: (bloc) {
      expect(
        bloc.state.statusOf('aa:bb:cc'),
        BleConnectionStatus.connected,
      );
    },
  );

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'ConnectDevice sets status to error when connect throws',
    build: () {
      final device = _fakeSystemDevice(id: 'aa:bb:cc', name: 'WHOOP 4.0');
      when(() => device.connect(
            license: License.free,
            timeout: const Duration(seconds: 10),
          ))
          .thenThrow(Exception('BLE error'));
      when(() => device.connectionState)
          .thenAnswer((_) => const Stream.empty());
      when(() => device.isConnected).thenReturn(false);
      when(() => mockBle.systemDevices())
          .thenAnswer((_) async => [device]);
      stubAdapterOn();
      stubNoResults();
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const StartScan());
      await Future<void>.delayed(const Duration(milliseconds: 100));
      bloc.add(const ConnectDevice('aa:bb:cc'));
    },
    wait: const Duration(milliseconds: 200),
    verify: (bloc) {
      expect(
        bloc.state.statusOf('aa:bb:cc'),
        BleConnectionStatus.error,
      );
      expect(bloc.state.connectionError, isNotNull);
    },
  );

  blocTest<BluetoothConnectionBloc, BluetoothScanState>(
    'DisconnectDevice sets status to disconnected after disconnect',
    build: () {
      final device = _fakeSystemDevice(
          id: 'aa:bb:cc', name: 'WHOOP 4.0', isConnected: true);
      final ctrl = StreamController<BluetoothConnectionState>.broadcast();
      // Emit disconnected from inside disconnect() so timing is deterministic
      when(() => device.disconnect()).thenAnswer((_) async {
        ctrl.add(BluetoothConnectionState.disconnected);
      });
      when(() => device.connectionState).thenAnswer((_) => ctrl.stream);
      when(() => mockBle.systemDevices()).thenAnswer((_) async => [device]);
      stubAdapterOn();
      stubNoResults();
      stubStartScan();
      return buildBloc();
    },
    act: (bloc) async {
      bloc.add(const StartScan());
      await Future<void>.delayed(const Duration(milliseconds: 100));
      bloc.add(const DisconnectDevice('aa:bb:cc'));
    },
    wait: const Duration(milliseconds: 200),
    verify: (bloc) {
      expect(
        bloc.state.statusOf('aa:bb:cc'),
        BleConnectionStatus.disconnected,
      );
    },
  );

  // ── ScannedDevice.fromBle ──────────────────────────────────────────────────

  group('ScannedDevice.fromBle', () {
    test('detects whoop device', () {
      final d = ScannedDevice.fromBle(id: '1', name: 'WHOOP 4.0');
      expect(d.knownType, BluetoothDeviceType.whoop);
      expect(d.displayName, 'WHOOP 4.0');
    });

    test('detects garmin device', () {
      final d = ScannedDevice.fromBle(id: '2', name: 'Garmin Fenix 7');
      expect(d.knownType, BluetoothDeviceType.garmin);
    });

    test('detects apple device', () {
      final d = ScannedDevice.fromBle(id: '3', name: 'Apple Watch Series 9');
      expect(d.knownType, BluetoothDeviceType.apple);
    });

    test('unknown device has null knownType', () {
      final d = ScannedDevice.fromBle(id: '4', name: 'Polar H10');
      expect(d.knownType, isNull);
      expect(d.displayName, 'Polar H10');
    });

    test('empty name falls back to id', () {
      final d = ScannedDevice.fromBle(id: 'some-id', name: '');
      expect(d.displayName, 'some-id');
    });

    test('equality is based on id', () {
      final a = ScannedDevice.fromBle(id: 'same', name: 'Device A');
      final b = ScannedDevice.fromBle(id: 'same', name: 'Device B');
      expect(a, equals(b));
    });
  });
}
