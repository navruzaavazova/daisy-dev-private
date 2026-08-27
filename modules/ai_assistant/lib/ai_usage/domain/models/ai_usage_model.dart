/// Остаток бесплатных ИИ-запросов.
///
/// Числа считает бэк: и лимит, и период сброса конфигурируются на сервере,
/// клиент их не хардкодит.
class AiQuota {
  const AiQuota({
    required this.limit,
    required this.used,
    this.resetsAt,
  });

  final int limit;
  final int used;

  /// Когда счётчик обнулится. Null — сервер не сказал.
  final DateTime? resetsAt;

  /// Не уходит в минус: бэк может насчитать used больше limit, если запросы
  /// прошли одновременно.
  int get remaining => used >= limit ? 0 : limit - used;

  bool get isExhausted => remaining == 0;
}

/// Что пользователю сейчас доступно по ИИ.
class AiUsageModel {
  const AiUsageModel({
    required this.isPro,
    this.quota,
  });

  final bool isPro;

  /// Null — квоты нет, то есть безлимит. Именно так бэк отвечает подписчику,
  /// и так же мы трактуем ответ, в котором лимит не пришёл: блокировать
  /// человека из-за неполного ответа хуже, чем пропустить лишний запрос.
  final AiQuota? quota;

  /// Пускать ли в ИИ.
  bool get allowed => quota?.isExhausted != true;
}
