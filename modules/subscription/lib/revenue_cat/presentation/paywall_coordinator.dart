import 'package:flutter/material.dart';
import 'package:subscription/revenue_cat/domain/domain.dart';
import 'package:subscription/revenue_cat/presentation/router/paywall_router.dart';

/// Оркестратор показа RevenueCat Paywall и навигации после покупки.
///
/// Вызывается с «края» (экран, роутер) — из любого места приложения,
/// где нужно показать пейвол: лимит запросов, онбординг, настройки и т.д.
class PaywallCoordinator {
  const PaywallCoordinator({required ShowPaywallUseCase showPaywallUseCase})
      : _showPaywallUseCase = showPaywallUseCase;

  final ShowPaywallUseCase _showPaywallUseCase;

  Future<PaywallFlowResult> show({
    required BuildContext context,
    required PaywallRouter router,
    PaywallPresentationMode mode = PaywallPresentationMode.ifNeeded,
    bool navigateOnSuccess = true,
    bool navigateOnError = false,
  }) async {
    final result = await _showPaywallUseCase(ShowPaywallParams(mode: mode));

    return result.fold(
      onFailure: (_) {
        if (context.mounted && navigateOnError) {
          router.navigateToPaymentFailure(context: context);
        }
        return PaywallFlowResult.error;
      },
      onSuccess: (flowResult) {
        if (!context.mounted) return flowResult;

        if (flowResult.isSuccessfulPurchase && navigateOnSuccess) {
          router.navigateToPaymentSuccess(context: context);
        } else if (flowResult == PaywallFlowResult.error && navigateOnError) {
          router.navigateToPaymentFailure(context: context);
        }

        return flowResult;
      },
    );
  }
}
