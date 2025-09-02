import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionOpportunity extends StatelessWidget {
  const SubscriptionOpportunity({super.key});

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;
    final color = context.themes.colors;
    return Column(
      spacing: 5.h,
      children: [
        OpportunityRow(
          icon: asset.aiRequest.svg(
            width: 21.w,
            height: 22.h,
          ),
          text: locale.unlimitedAIRequest,
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        OpportunityRow(
          icon: asset.aiReports.svg(
            width: 20.w,
            height: 22.h,
          ),
          text: locale.aiReportsRecommendations,
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        OpportunityRow(
          icon: asset.dataExport.svg(
            width: 22.w,
            height: 20.h,
          ),
          text: locale.dataExport,
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        OpportunityRow(
          icon: asset.activityHistory.svg(
            width: 22.w,
            height: 20.h,
          ),
          text: locale.extendedActivityHistory,
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        OpportunityRow(
          icon: asset.flexibleGoals.svg(
            width: 22.w,
            height: 20.h,
          ),
          text: locale.flexibleGoalSetting,
        ),
        SingleLine(
          width: double.infinity,
          height: 1.h,
          color: color.button.bgSecondary,
        ),
        OpportunityRow(
          icon: asset.apiSource.svg(
            width: 22.w,
            height: 20.h,
          ),
          text: locale.multipleApiIntegration,
        ),
      ],
    );
  }
}
