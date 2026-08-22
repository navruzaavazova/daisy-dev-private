import 'package:ai_assistant/ai_assistant.dart';
import 'package:flutter/widgets.dart';
import 'package:subscription/subscription.dart';

class AiLimitRouterImpl implements AiLimitRouter {
  const AiLimitRouterImpl();

  @override
  Future<bool> showPaywall(BuildContext context) async {
    // navigateOnSuccess: false — после покупки юзер продолжает в ИИ, а не
    // уезжает на экран результата оплаты.
    final result = await showDaisyPaywall(context, navigateOnSuccess: false);
    return result.isSuccessfulPurchase;
  }
}
