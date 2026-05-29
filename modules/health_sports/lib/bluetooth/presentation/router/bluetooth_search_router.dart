import 'package:flutter/material.dart';

abstract interface class BluetoothSearchRouter {
  void back(BuildContext context);
  Future<String?> navigateToBluetoothPairing(BuildContext context, String deviceType);
  void backWithResult(BuildContext context, String deviceType);
}
