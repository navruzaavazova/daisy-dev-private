import 'package:flutter/material.dart';

abstract interface class GarminSyncRouter {
  Future<void> navigateToGarminWebView(BuildContext context, String url);
  void back(BuildContext context);
  void navigateToHealthDashboard(BuildContext context);
}
