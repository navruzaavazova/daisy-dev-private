import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class HealthRefreshController {
  HealthRefreshController(this.context);
  final BuildContext context;

  void reloadAll() {
    context.read<AiInsightsBloc>().add(
          FetchAiInsightsEvent(category: 3),
        );
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));

    context.read<GetSubCategoryStatsBloc>().add(
          SetGetSubCategoryStatsEvent(
            categoryId: 3,
            startTime: startDate,
            endTime: endDate,
          ),
        );
    context.read<GetEventsListBloc>().add(
          const FetchEventsListWithUpdateEvent(
            category: "3",
          ),
        );
    context.read<DailyStatsBloc>().add(
          SetDailyStatsEvent(
            categoryId: 3,
            startTime: DateTime.now().subtract(
              Duration(
                days: DateTime.now().weekday - 1,
              ),
            ),
            endTime: DateTime.now().add(
              const Duration(
                days: 6,
              ),
            ),
          ),
        );
    // ... остальные блоки
  }
}
