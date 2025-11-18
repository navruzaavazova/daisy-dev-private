import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LeisureRefreshController {
  LeisureRefreshController(this.context);
  final BuildContext context;

  void reloadAll() {
    context.read<BalanceStatsBloc>().add(SetBalanceStatsEvent(period: 'week'));


    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));
     context.read<AiInsightsBloc>().add(
          FetchAiInsightsEvent(
            category: 4,
          ),
        );

    context.read<GetSubCategoryStatsBloc>().add(
          SetGetSubCategoryStatsEvent(
            categoryId: 4, // Leisure & Recreation
            startTime: startDate,
            endTime: endDate,
          ),
        );
    context.read<GetActivitiesBloc>().add(
          FetchActivitiesEvent(categoryId: 4), // Leisure category
        );
  }
}
