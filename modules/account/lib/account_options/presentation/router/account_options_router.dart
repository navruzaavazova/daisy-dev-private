import 'package:flutter/material.dart';

abstract class AccountOptionsRouter {
  void navigateToStart(BuildContext context);

  void navigateToSubscriptionStatus({required BuildContext context, required bool isPro});

  void navigateToHelloDaisy(BuildContext context);

  void navigateToBack(BuildContext context);

  void navigateToCalendar(BuildContext context);

  void navigateToHealthProvider(BuildContext context);

  void navigateToEditProfile(BuildContext context);

  void navigateToSettings(BuildContext context);
}
