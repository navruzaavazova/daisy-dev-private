import 'package:flutter/material.dart';

abstract class LeisureActivityRouter {
  void navigateToBack(BuildContext context);
  void navigateToProfile(BuildContext context);

  /// Экран уведомлений — по колокольчику в топбаре.
  void navigateToNotifications(BuildContext context);
}
