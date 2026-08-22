import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/widgets.dart';
import 'package:subscription/subscription.dart';

/// Гейт перед входом в ИИ-взаимодействие: пускать ли юзера.
///
/// Ничего не расходует — счётчик ведёт бэк, клиент только читает остаток.
/// Порядок проверок:
/// 1. Pro на клиенте — без сети и без лага RevenueCat-webhook после покупки.
/// 2. Остаток бесплатных запросов — источник правды бэкенд.
/// 3. Кончились → paywall; покупка сразу разблокирует.
///
/// Предупреждает заранее, но последним словом не является: между проверкой и
/// самим запросом остаток может кончиться, и тогда бэк ответит 429 — его
/// ловит `RateLimitFailure` уже внутри экрана.
Future<bool> ensureAiAccess(BuildContext context) async {
  if (await _hasAiAccess()) return true;

  if (!context.mounted) return false;
  // navigateOnSuccess: false — после покупки юзер продолжает в ИИ,
  // а не уезжает на экран результата оплаты.
  final paywall = await showDaisyPaywall(context, navigateOnSuccess: false);
  return paywall.isSuccessfulPurchase;
}

/// Сбой проверки (офлайн, 500, кривой ответ, неподнятый RevenueCat) —
/// fail-open: пускаем. Цена — один запрос сверх лимита, который всё равно
/// упрётся в 429 на бэке; зато фича не ломается там, где мы просто не смогли
/// узнать остаток.
///
/// Catch обязателен: `isProActive` бросает PlatformException, а use case
/// пробрасывает наружу всё, что не [Failure]. Раньше это улетало в `void
/// ... async` вызывающего — тап по кнопке молча не срабатывал.
Future<bool> _hasAiAccess() async {
  try {
    if (await DiGetter.get<RevenueCatService>().isProActive()) return true;

    final result = await DiGetter.get<CheckAiUsageUseCase>().call(NoParams());
    return result.fold(
      onFailure: (_) => true,
      onSuccess: (usage) => usage.allowed,
    );
  } catch (_) {
    return true;
  }
}
