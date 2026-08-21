import 'package:reports/reports.dart';

/// Блок «Family / Relationships».
class FamilyRelationshipsModel {
  const FamilyRelationshipsModel({
    required this.groups,
    this.overallPercentage,
    this.recentInteraction,
  });

  /// Общий процент по всем группам. Бэкенд считает его **только для
  /// `weekly`** — на `monthly`/`overall` всегда `null`.
  final double? overallPercentage;

  final RecentInteractionModel? recentInteraction;

  /// Пустой список — валидное состояние: у человека просто нет групп.
  final List<FamilyGroupModel> groups;
}
