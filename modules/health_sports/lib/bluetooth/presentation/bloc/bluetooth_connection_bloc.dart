import 'dart:async';
import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:health_sports/bluetooth/data/bluetooth_service.dart';
import 'package:health_sports/bluetooth/domain/scanned_device.dart';

part 'bluetooth_connection_bloc.freezed.dart';
part 'bluetooth_connection_event.dart';
part 'bluetooth_connection_state.dart';

class BluetoothConnectionBloc
    extends BaseBloc<BluetoothConnectionEvent, BluetoothScanState> {
  BluetoothConnectionBloc({required IBluetoothService bluetoothService})
      : _ble = bluetoothService,
        super(const BluetoothScanState()) {
    on<StartScan>(_onStartScan);
    on<TurnOnBluetooth>(_onTurnOnBluetooth);
    on<ConnectDevice>(_onConnectDevice);
    on<DisconnectDevice>(_onDisconnectDevice);
    on<_BluetoothAdapterReady>(_onAdapterReady);
    on<_ScanResultsUpdated>(_onScanResultsUpdated);
    on<_ScanCompleted>(_onScanCompleted);
    on<_DeviceConnectionChanged>(_onDeviceConnectionChanged);
  }

  final IBluetoothService _ble;

  // Internal device map — not in state to keep flutter_blue_plus out of domain
  final _deviceMap = <String, BluetoothDevice>{};
  final _connectionSubs = <String, StreamSubscription>{};

  // True once any device has successfully connected this session.
  // Read by the screen to decide whether to signal "cleared" on back.
  bool hadSuccessfulConnection = false;

  @override
  Future<void> close() {
    for (final s in _connectionSubs.values) {
      s.cancel();
    }
    _connectionSubs.clear();
    _ble.stopScan().ignore();
    return super.close();
  }

  void _clearSubs() {
    for (final s in subs) {
      s?.cancel();
    }
    subs.clear();
  }

  void _storeDevice(BluetoothDevice device, {required bool isSystemConnected}) {
    final id = device.remoteId.str;
    _deviceMap[id] = device;

    // Subscribe to connection state changes
    _connectionSubs[id]?.cancel();
    _connectionSubs[id] = device.connectionState.listen((cs) {
      if (!isClosed) {
        add(_DeviceConnectionChanged(
          id,
          cs == BluetoothConnectionState.connected,
        ));
      }
    });

    // Seed initial status for already-connected devices
    if (isSystemConnected && device.isConnected) {
      add(_DeviceConnectionChanged(id, true));
    }
  }

  // ── StartScan ──────────────────────────────────────────────────────────────

  Future<void> _onStartScan(
    StartScan event,
    Emitter<BluetoothScanState> emit,
  ) async {
    _clearSubs();
    emit(const BluetoothScanState());

    final adapterState = await _ble.adapterState.first;
    if (isClosed) return;

    if (adapterState == BluetoothAdapterState.on) {
      add(const _BluetoothAdapterReady());
    } else {
      emit(state.copyWith(phase: ScanPhase.bluetoothOff));
      subs.add(
        _ble.adapterState.listen((s) {
          if (s == BluetoothAdapterState.on && !isClosed) {
            add(const _BluetoothAdapterReady());
          }
        }),
      );
    }
  }

  // ── AdapterReady ───────────────────────────────────────────────────────────

  Future<void> _onAdapterReady(
    _BluetoothAdapterReady event,
    Emitter<BluetoothScanState> emit,
  ) async {
    // Pre-populate: bonded (Android) + system-connected (both platforms)
    final bonded = await _ble.bondedDevices();
    final system = await _ble.systemDevices();
    final seenIds = <String>{};
    final preConnected = <ScannedDevice>[];

    for (final d in [...bonded, ...system]) {
      if (d.platformName.isEmpty) continue;
      if (!seenIds.add(d.remoteId.str)) continue;
      preConnected.add(ScannedDevice.fromBle(
        id: d.remoteId.str,
        name: d.platformName,
        isSystemConnected: true,
      ));
      _storeDevice(d, isSystemConnected: true);
    }

    emit(state.copyWith(
      phase: ScanPhase.scanning,
      devices: preConnected,
    ));

    try {
      await _ble.stopScan();
    } catch (_) {}

    subs.add(
      _ble.scanResults.listen((results) {
        if (!isClosed) add(_ScanResultsUpdated(results));
      }),
    );

    try {
      await _ble.startScan(timeout: const Duration(seconds: 15));
    } catch (_) {}

    if (!isClosed) add(const _ScanCompleted());
  }

  // ── ScanResultsUpdated ─────────────────────────────────────────────────────

  void _onScanResultsUpdated(
    _ScanResultsUpdated event,
    Emitter<BluetoothScanState> emit,
  ) {
    final seen = {for (final d in state.devices) d.id};
    final updated = List<ScannedDevice>.from(state.devices);
    var changed = false;

    for (final r in event.results) {
      final name = r.device.platformName;
      if (name.isEmpty) continue;
      final id = r.device.remoteId.str;
      if (!seen.add(id)) continue;

      updated.add(ScannedDevice.fromBle(id: id, name: name));
      _storeDevice(r.device, isSystemConnected: false);
      changed = true;
    }

    if (changed) emit(state.copyWith(devices: updated));
  }

  // ── ScanCompleted ──────────────────────────────────────────────────────────

  void _onScanCompleted(
    _ScanCompleted event,
    Emitter<BluetoothScanState> emit,
  ) {
    emit(state.copyWith(phase: ScanPhase.done));
  }

  // ── TurnOnBluetooth ────────────────────────────────────────────────────────

  void _onTurnOnBluetooth(
    TurnOnBluetooth event,
    Emitter<BluetoothScanState> emit,
  ) {
    if (Platform.isAndroid) _ble.turnOn();
  }

  // ── ConnectDevice ──────────────────────────────────────────────────────────

  Future<void> _onConnectDevice(
    ConnectDevice event,
    Emitter<BluetoothScanState> emit,
  ) async {
    final device = _deviceMap[event.deviceId];
    if (device == null) return;

    emit(state.copyWith(
      connectionStatuses: {
        ...state.connectionStatuses,
        event.deviceId: BleConnectionStatus.connecting,
      },
      connectionError: null,
    ));

    try {
      await device.connect(
        license: License.free,
        timeout: const Duration(seconds: 10),
      );
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          connectionStatuses: {
            ...state.connectionStatuses,
            event.deviceId: BleConnectionStatus.error,
          },
          connectionError: e.toString(),
        ));
      }
    }
  }

  // ── DisconnectDevice ───────────────────────────────────────────────────────

  Future<void> _onDisconnectDevice(
    DisconnectDevice event,
    Emitter<BluetoothScanState> emit,
  ) async {
    final device = _deviceMap[event.deviceId];
    if (device == null) return;

    emit(state.copyWith(
      connectionStatuses: {
        ...state.connectionStatuses,
        event.deviceId: BleConnectionStatus.disconnecting,
      },
      connectionError: null,
    ));

    try {
      await device.disconnect();
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          connectionStatuses: {
            ...state.connectionStatuses,
            event.deviceId: BleConnectionStatus.error,
          },
          connectionError: e.toString(),
        ));
      }
    }
  }

  // ── _DeviceConnectionChanged ───────────────────────────────────────────────

  void _onDeviceConnectionChanged(
    _DeviceConnectionChanged event,
    Emitter<BluetoothScanState> emit,
  ) {
    if (event.isConnected) hadSuccessfulConnection = true;
    final status = event.isConnected
        ? BleConnectionStatus.connected
        : BleConnectionStatus.disconnected;
    emit(state.copyWith(
      connectionStatuses: {
        ...state.connectionStatuses,
        event.deviceId: status,
      },
    ));
  }
}
