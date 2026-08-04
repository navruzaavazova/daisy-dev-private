import 'package:flutter/material.dart';

abstract interface class ReportRouter {
  void back(BuildContext context);
  void navigateToHistory(BuildContext context);
  void navigateToProfile(BuildContext context);

  /// Выход с экрана, когда пользователь отказался от подписки: отчёты ему
  /// всё равно не покажем, а держать его на заглушке смысла нет.
  void navigateToHome(BuildContext context);
}
