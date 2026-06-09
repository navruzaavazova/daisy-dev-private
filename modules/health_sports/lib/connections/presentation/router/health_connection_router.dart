import 'package:flutter/material.dart';

abstract interface class HealthConnectionRouter {
  void back(BuildContext context);
  Future<String?> navigateToBluetoothSearch(BuildContext context);
  Future<bool?> navigateToDeviceConnection({
    required BuildContext context,
    required bool isGarmin,
  });
  Future<void> navigateToHealthDashboard(BuildContext context);
}
