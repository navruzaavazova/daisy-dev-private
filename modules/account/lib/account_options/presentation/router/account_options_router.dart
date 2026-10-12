import 'package:flutter/material.dart';

abstract class AccountOptionsRouter {
  void navigateToStart(BuildContext context);

  void navigateToSubscriptionStatus(BuildContext context);

  void navigateToHelloDaisy(BuildContext context);

  void navigateToBack(BuildContext context);

  void navigateToCalendar(BuildContext context);

  void navigateToHealthProvider(BuildContext context);

  void navigateToEditProfile(BuildContext context);

  void navigateToSettings(BuildContext context);

  /// Отчёты и экспорт данных — платная функция, гейт живёт внутри экрана.
  void navigateToReports(BuildContext context);

  /// Hidden geofence demo (FeatureFlags.geofenceDemo).
  void navigateToGeofenceDemo(BuildContext context);
}
