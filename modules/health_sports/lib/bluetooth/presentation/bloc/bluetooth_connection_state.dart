part of 'bluetooth_connection_bloc.dart';

enum ScanPhase { checking, bluetoothOff, scanning, done }

enum BleConnectionStatus { disconnected, connecting, connected, disconnecting, error }

@freezed
abstract class BluetoothScanState with _$BluetoothScanState {
  const factory BluetoothScanState({
    @Default(ScanPhase.checking) ScanPhase phase,
    @Default([]) List<ScannedDevice> devices,
    @Default({}) Map<String, BleConnectionStatus> connectionStatuses,
    String? connectionError,
  }) = _BluetoothScanState;

  const BluetoothScanState._();

  bool get isScanning =>
      phase == ScanPhase.checking || phase == ScanPhase.scanning;

  BleConnectionStatus statusOf(String deviceId) =>
      connectionStatuses[deviceId] ?? BleConnectionStatus.disconnected;
}
