import 'package:flutter/material.dart';

abstract class NotificationsRouter {
  void back(BuildContext context);

  /// Переход по deep_link уведомления (если бэк его прислал).
  void openDeepLink(BuildContext context, String deepLink);
}
