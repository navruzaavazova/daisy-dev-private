import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:calendars/calendars.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class SettingsRouterImpl implements SettingsRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToCalendarSync(BuildContext context) => showCalendarSyncSettingsSheet(context);

  @override
  void navigateToPrivacyPolicy(BuildContext context) => context.router.push(PrivacyPolicyScreenRoute());

  @override
  void navigateToNotifications(BuildContext context) => context.router.push(NotificationsScreenRoute());

  @override
  void navigateToHelpSupport(BuildContext context) {
    // TODO: навигация на экран Help & Support, когда он будет создан
    // context.router.push(HelpSupportScreenRoute());
  }
}
