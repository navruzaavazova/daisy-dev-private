import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

class AccountOptionsRouterImpl implements AccountOptionsRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToStart(BuildContext context) => context.router.replaceAll(
        [CreateAccountScreenRoute()],
      );

  @override
  void navigateToSubscriptionStatus({required BuildContext context, required bool isPro}) =>
      context.router.push(
        SubscriptionStatusScreenRoute(),
      );

  @override
  void navigateToCalendar(BuildContext context) => context.router.push(
        GoogleCalendarScreenRoute(),
      );

  @override
  void navigateToHealthProvider(BuildContext context) =>
      context.router.push(HealthProviderScreenRoute());

  @override
  void navigateToEditProfile(BuildContext context) {
    context.router.push(
      EditProfileScreenRoute(),
    );
  }

  @override
  void navigateToSettings(BuildContext context) => context.router.push(SettingsScreenRoute());

  @override
  void navigateToHelloDaisy(BuildContext context) =>
      context.router.push(HelloDaisyProScreenRoute());
}
