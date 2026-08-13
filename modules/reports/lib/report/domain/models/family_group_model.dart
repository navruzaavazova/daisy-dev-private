/// Круг общения пользователя (Family, Parents, Friends, …).
///
/// Список динамический — приходят те группы, что человек создал сам, поэтому их
/// может быть сколько угодно, включая ноль.
class FamilyGroupModel {
  const FamilyGroupModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.interactionScore,
    this.lastContactedAt,
  });

  final int id;
  final String name;

  /// Слаг иконки с бэкенда. В ассет резолвится на UI — см.
  /// `FamilyGroupVisuals`.
  final String icon;

  /// HEX с бэкенда. Сейчас на UI не используется: палитра карточек берётся из
  /// дизайн-системы по индексу, чтобы плитки не разъезжались со светлой темой.
  final String color;

  /// 0–100: насколько человек «на связи» с группой за последние 7 дней.
  final int interactionScore;

  /// Локальное время последнего взаимодействия (с бэка приходит UTC).
  final DateTime? lastContactedAt;
}
