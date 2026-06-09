import 'dart:io';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';

abstract interface class IBluetoothService {
  Stream<BluetoothAdapterState> get adapterState;
  Stream<List<ScanResult>> get scanResults;
  Future<List<BluetoothDevice>> bondedDevices();
  Future<List<BluetoothDevice>> systemDevices();
  Future<void> startScan({Duration? timeout});
  Future<void> stopScan();
  void turnOn();
}

class FlutterBluePlusService implements IBluetoothService {
  @override
  Stream<BluetoothAdapterState> get adapterState => FlutterBluePlus.adapterState;

  @override
  Stream<List<ScanResult>> get scanResults => FlutterBluePlus.scanResults;

  @override
  Future<List<BluetoothDevice>> bondedDevices() async {
    if (Platform.isAndroid) return FlutterBluePlus.bondedDevices;
    return <BluetoothDevice>[];
  }

  @override
  Future<List<BluetoothDevice>> systemDevices() =>
      FlutterBluePlus.systemDevices([]);

  @override
  Future<void> startScan({Duration? timeout}) =>
      FlutterBluePlus.startScan(timeout: timeout);

  @override
  Future<void> stopScan() => FlutterBluePlus.stopScan();

  @override
  void turnOn() => FlutterBluePlus.turnOn();
}
