/// Состояние лимита ИИ-сессий текущего юзера.
///
/// `allowed` считает бэкенд: `is_pro || used < limit`. Клиент лимит
/// не хардкодит — и число, и период сброса конфигурируются на сервере.
class AiUsageModel {
  const AiUsageModel({
    required this.used,
    required this.limit,
    required this.allowed,
    required this.isPro,
    this.resetsAt,
  });

  final int used;
  final int limit;
  final bool allowed;
  final bool isPro;
  final DateTime? resetsAt;
}
