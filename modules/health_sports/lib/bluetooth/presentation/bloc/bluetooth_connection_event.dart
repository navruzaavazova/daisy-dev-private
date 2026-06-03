part of 'bluetooth_connection_bloc.dart';

@immutable
sealed class BluetoothConnectionEvent {
  const BluetoothConnectionEvent();
}

final class StartScan extends BluetoothConnectionEvent {
  const StartScan();
}

final class TurnOnBluetooth extends BluetoothConnectionEvent {
  const TurnOnBluetooth();
}

final class ConnectDevice extends BluetoothConnectionEvent {
  const ConnectDevice(this.deviceId);
  final String deviceId;
}

final class DisconnectDevice extends BluetoothConnectionEvent {
  const DisconnectDevice(this.deviceId);
  final String deviceId;
}

final class _BluetoothAdapterReady extends BluetoothConnectionEvent {
  const _BluetoothAdapterReady();
}

final class _ScanResultsUpdated extends BluetoothConnectionEvent {
  const _ScanResultsUpdated(this.results);
  final List<ScanResult> results;
}

final class _ScanCompleted extends BluetoothConnectionEvent {
  const _ScanCompleted();
}

final class _DeviceConnectionChanged extends BluetoothConnectionEvent {
  const _DeviceConnectionChanged(this.deviceId, this.isConnected);
  final String deviceId;
  final bool isConnected;
}
