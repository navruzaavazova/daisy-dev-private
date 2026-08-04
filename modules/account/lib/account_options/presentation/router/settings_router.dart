import 'package:flutter/material.dart';

abstract class SettingsRouter {
  void navigateToBack(BuildContext context);

  void navigateToPrivacyPolicy(BuildContext context);

  /// Opens the notifications feed.
  void navigateToNotifications(BuildContext context);

  void navigateToHelpSupport(BuildContext context);

  /// Opens the consolidated calendar-sync settings (Work + Family device
  /// mirroring, shared destination calendar).
  void navigateToCalendarSync(BuildContext context);
}
