import 'package:flutter/material.dart';

abstract interface class BluetoothPairingRouter {
  void back(BuildContext context);
  void backWithDevice(BuildContext context, String deviceType);
}
