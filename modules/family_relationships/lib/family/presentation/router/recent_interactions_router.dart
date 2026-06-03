import 'package:flutter/material.dart';

abstract class RecentInteractionsRouter {
  void back(BuildContext context);
  Future<void> navigateToCategoryDetail(
    BuildContext context, {
    required String title,
  });
}
