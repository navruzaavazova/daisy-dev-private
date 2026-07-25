import 'package:flutter/material.dart';

abstract class LeisureRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);
  Future<void> navigateToLeisureActivity({
    required BuildContext context,
    required categoryId,
    required categoryName,
  });
  /// Полный список активностей досуга.
  Future<void> navigateToLeisureActivities(BuildContext context);
  Future<void> navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  });
}
