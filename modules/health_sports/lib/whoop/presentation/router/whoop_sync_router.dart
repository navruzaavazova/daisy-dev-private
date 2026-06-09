import 'package:flutter/material.dart';

abstract interface class WhoopSyncRouter {
  Future<void> navigateToWhoopWebView(BuildContext context, String url);
  void back(BuildContext context);
}
