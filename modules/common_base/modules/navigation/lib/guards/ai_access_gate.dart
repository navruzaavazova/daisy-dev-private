import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/widgets.dart';
import 'package:subscription/subscription.dart';

/// Гейт перед входом в ИИ-взаимодействие: пускать ли юзера.
///
/// Ничего не тратит — лимит расходует только успешно завершённая сессия
/// (см. `UsageReportingSubmitter`). Порядок проверок:
/// 1. Pro на клиенте — без сети и без лага RevenueCat-webhook после покупки.
/// 2. Счётчик сессий — источник правды бэкенд.
/// 3. Лимит исчерпан → paywall; покупка сразу разблокирует.
///
/// Сбой проверки (офлайн, 500) — fail-open: пускаем. Цена — максимум одна
/// неучтённая сессия, зато фича не ломается без сети.
Future<bool> ensureAiAccess(BuildContext context) async {
  if (await DiGetter.get<RevenueCatService>().isProActive()) return true;

  final result = await DiGetter.get<CheckAiUsageUseCase>().call(NoParams());
  final allowed = result.fold(
    onFailure: (_) => true,
    onSuccess: (usage) => usage.allowed,
  );
  if (allowed) return true;

  if (!context.mounted) return false;
  // navigateOnSuccess: false — после покупки юзер продолжает в ИИ,
  // а не уезжает на экран результата оплаты.
  final paywall = await showDaisyPaywall(context, navigateOnSuccess: false);
  return paywall.isSuccessfulPurchase;
}
