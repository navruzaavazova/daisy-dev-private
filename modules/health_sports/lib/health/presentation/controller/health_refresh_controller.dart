import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class HealthRefreshController {
  HealthRefreshController(this.context);
  final BuildContext context;

  void reloadAll() {
    context.read<GetSubCategoryStatsBloc>().add(SetGetSubCategoryStatsEvent(
        startTime: DateTime.now().toUtc(),
        endTime: DateTime.now().toUtc(),
        categoryId: 2));

         context.read<AiInsightsBloc>().add(
          FetchAiInsightsEvent(category: 2),
        );

    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));

      context.read<GetHealthStatsBloc>().add(
          SetGetHealthStatsEvent(
            startTime: DateTime.now().toUtc().subtract(
                  Duration(
                    hours: -5,
                  ),
                ),
          ),
        );

    context.read<GetActivitiesBloc>().add(
          FetchActivitiesEvent(categoryId: 2), // Leisure category
        );
  }
}
