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

  /// Экран уведомлений — по колокольчику в топбаре.
  void navigateToNotifications(BuildContext context);

  /// Флоу добавления активности отдыха (голосом или руками).
  Future<void> navigateToRelaxInteraction(BuildContext context);
  Future<void> navigateToEvents({
    required BuildContext context,
    required String categoryName,
    required int categoryId,
  });
}
