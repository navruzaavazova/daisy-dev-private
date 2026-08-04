import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/revenue_cat/domain/domain.dart';
import 'package:subscription/revenue_cat/presentation/bloc/revenue_cat_bloc.dart';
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
  // Сорвавшаяся оплата без объяснения выглядит как «ничего не произошло»:
  // по умолчанию показываем экран с причиной. Отмена сюда не попадает.
  bool navigateOnError = true,
}) async {
  final result = await DiGetter.get<PaywallCoordinator>().show(
    context: context,
    router: PaywallRouterImpl(),
    mode: mode,
    navigateOnSuccess: navigateOnSuccess,
    navigateOnError: navigateOnError,
  );

  if (result != PaywallFlowResult.notPresented) refreshDaisyProStatus();

  return result;
}

/// Перечитать статус подписки в глобальном [RevenueCatBloc].
///
/// Нативные экраны RevenueCat (пейвол, Customer Center) меняют подписку, но
/// пуш CustomerInfo приходит с задержкой — в sandbox сплошь и рядом уже после
/// того, как пользователь вернулся на экран и увидел там прежний Free.
///
/// [DiGetter.safeGet] — чтобы не падать там, где DI поднят частично (тесты).
void refreshDaisyProStatus() => DiGetter.safeGet<RevenueCatBloc>()?.add(const RevenueCatRefreshRequested());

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
    // В Customer Center можно отменить подписку — статус мог измениться.
    refreshDaisyProStatus();
    return;
  }

  if (context.mounted) {
    await showDaisyPaywall(context, mode: mode);
  }
}
