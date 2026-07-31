import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/revenue_cat/domain/domain.dart';
import 'package:subscription/revenue_cat/presentation/paywall_coordinator.dart';
import 'package:subscription/revenue_cat/service/revenue_cat_service.dart';

/// Универсальная точка входа для показа RevenueCat Paywall из любого модуля.
///
/// Пример — исчерпан лимит запросов к ИИ:
/// ```dart
/// final result = await showDaisyPaywall(context);
/// if (result.isSuccessfulPurchase) {
///   // повторить запрос
/// }
/// ```
Future<PaywallFlowResult> showDaisyPaywall(
  BuildContext context, {
  PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
  bool navigateOnSuccess = true,
  bool navigateOnError = false,
}) =>
    DiGetter.get<PaywallCoordinator>().show(
      context: context,
      router: PaywallRouterImpl(),
      mode: mode,
      navigateOnSuccess: navigateOnSuccess,
      navigateOnError: navigateOnError,
    );

/// Точка входа «Подписка»: показывает нужный экран по статусу подписчика.
///
/// - Free → RevenueCat Paywall (пейвол из дашборда).
/// - Pro  → RevenueCat Customer Center (управление подпиской, отмена, restore).
///
/// Статус берётся из RevenueCat (единственный источник правды по подписке),
/// не из бэкенда. Если SDK не сконфигурирован — [isProActive] вернёт false и
/// откроется пейвол (который тоже no-op без ключа).
Future<void> openDaisySubscription(
  BuildContext context, {
  PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
}) async {
  final service = DiGetter.get<RevenueCatService>();

  if (await service.isProActive()) {
    await service.presentCustomerCenter();
    return;
  }

  if (context.mounted) {
    await showDaisyPaywall(context, mode: mode);
  }
}
