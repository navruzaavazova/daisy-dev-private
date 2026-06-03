import 'package:health_sports/bluetooth/domain/bluetooth_device_type.dart';

class ScannedDevice {
  const ScannedDevice({
    required this.id,
    required this.displayName,
    this.knownType,
    this.isSystemConnected = false,
  });

  final String id;
  final String displayName;
  final BluetoothDeviceType? knownType;
  final bool isSystemConnected;

  factory ScannedDevice.fromBle({
    required String id,
    required String name,
    bool isSystemConnected = false,
  }) {
    final lower = name.toLowerCase();
    BluetoothDeviceType? type;
    if (lower.contains('whoop')) type = BluetoothDeviceType.whoop;
    if (lower.contains('garmin')) type = BluetoothDeviceType.garmin;
    if (lower.contains('apple')) type = BluetoothDeviceType.apple;
    return ScannedDevice(
      id: id,
      displayName: name.isNotEmpty ? name : id,
      knownType: type,
      isSystemConnected: isSystemConnected,
    );
  }

  @override
  bool operator ==(Object other) => other is ScannedDevice && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
