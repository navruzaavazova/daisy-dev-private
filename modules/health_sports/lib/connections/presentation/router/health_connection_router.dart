import 'package:flutter/material.dart';

abstract interface class HealthConnectionRouter {
  void back(BuildContext context);
  Future<String?> navigateToBluetoothSearch(BuildContext context);
  void navigateToDeviceConnection({
    required BuildContext context,
    required bool isGarmin,
  });
  Future<void> navigateToHealthDashboard(BuildContext context);
}
