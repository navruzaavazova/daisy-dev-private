/// Последнее взаимодействие с кем-либо из кругов общения.
class RecentInteractionModel {
  const RecentInteractionModel({
    required this.id,
    required this.interactionType,
    required this.interactionTypeDisplay,
    required this.title,
    required this.occurredAt,
    this.personId,
    this.personDisplayName,
  });

  final int id;

  /// Машинный тип: `call`, `message`, …
  final String interactionType;

  /// Он же, но уже человекочитаемый с бэкенда — на UI берём именно его.
  final String interactionTypeDisplay;

  final String title;

  /// Локальное время (с бэка приходит UTC instant).
  final DateTime occurredAt;

  final int? personId;
  final String? personDisplayName;
}
