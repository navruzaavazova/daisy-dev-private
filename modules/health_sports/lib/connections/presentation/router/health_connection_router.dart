import 'package:flutter/material.dart';

abstract interface class HealthConnectionRouter {
  void back(BuildContext context);
  void navigateToBluetoothSearch(BuildContext context);
  void navigateToDeviceConnection({
    required BuildContext context,
    required bool isGarmin,
  });
}
