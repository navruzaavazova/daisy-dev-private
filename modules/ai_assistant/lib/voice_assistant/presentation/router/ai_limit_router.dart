import 'package:flutter/material.dart';

/// Что делать, когда бэк отказал по лимиту ИИ.
///
/// Пейвол живёт в модуле подписки, а ai_assistant от него не зависит и
/// зависеть не должен: экран знает только, что кому-то надо показать
/// предложение и сказать, купили или нет. Реализация — в navigation, где
/// подписка уже под рукой.
abstract interface class AiLimitRouter {
  /// Показывает пейвол. true — покупка прошла, работу можно продолжать.
  Future<bool> showPaywall(BuildContext context);
}
