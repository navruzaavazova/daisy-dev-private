import 'package:flutter/material.dart';

abstract class MoneyRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);

  /// Opens the goal-creation flow (the finance interaction flow). Returns when
  /// the flow screen is popped, so the caller can refresh the goals list.
  Future<void> navigateToCreateGoal(BuildContext context);
  void navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  });
}
