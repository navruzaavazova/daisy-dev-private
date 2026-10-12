import 'package:account/account.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

class AccountOptionsRouterImpl implements AccountOptionsRouter {
  @override
  void navigateToBack(BuildContext context) => context.router.pop();

  @override
  void navigateToStart(BuildContext context) => context.router.replaceAll(
        [CreateAccountScreenRoute()],
      );

  @override
  void navigateToSubscriptionStatus(BuildContext context) => _openSubscription(context);

  /// Pro → сразу Customer Center (управление подпиской), Free → промо-воронка
  /// Hello Daisy Pro. Статус берём из RevenueCat (источник правды).
  Future<void> _openSubscription(BuildContext context) async {
    final service = DiGetter.get<RevenueCatService>();

    if (await service.isProActive()) {
      await service.presentCustomerCenter();
      // В Customer Center можно отменить подписку — статус мог измениться.
      refreshDaisyProStatus();
      return;
    }

    if (context.mounted) {
      context.router.push(HelloDaisyProScreenRoute());
    }
  }

  @override
  void navigateToCalendar(BuildContext context) => context.router.push(
        GoogleCalendarScreenRoute(),
      );

  @override
  void navigateToHealthProvider(BuildContext context) => context.router.push(HealthProviderScreenRoute());

  @override
  void navigateToEditProfile(BuildContext context) {
    context.router.push(
      EditProfileScreenRoute(),
    );
  }

  @override
  void navigateToSettings(BuildContext context) => context.router.push(SettingsScreenRoute());

  @override
  void navigateToReports(BuildContext context) => context.router.push(ReportScreenRoute());

  @override
  void navigateToHelloDaisy(BuildContext context) => context.router.push(HelloDaisyProScreenRoute());

  @override
  void navigateToGeofenceDemo(BuildContext context) => context.router.push(const GeofenceDemoScreenRoute());
}
