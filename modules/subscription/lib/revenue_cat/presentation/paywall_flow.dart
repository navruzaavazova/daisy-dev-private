import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/revenue_cat/domain/domain.dart';
import 'package:subscription/revenue_cat/presentation/paywall_coordinator.dart';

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
