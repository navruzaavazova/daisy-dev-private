import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class FreeOpportunities extends StatelessWidget {
  const FreeOpportunities({super.key, required this.aiFreeRequestCount});
  final int aiFreeRequestCount;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 30.h,
      ),
      child: Column(
        children: [
          OpportunityRow(
            icon: asset.aiRequest.svg(
              width: 21.w,
              height: 22.h,

            ),
            text: '$aiFreeRequestCount ${locale.requestAI}',
          ),
          SingleLine(
            width: double.infinity,
            height: 1.h,
            color: color.button.bgSecondary,
          ),
          RestrictRow(
            icon: asset.aiReports.svg(
              width: 20.w,
              height: 22.h,
              color: color.button.bgSecondary.withValues(
                alpha: 0.5,
              ),
            ),
            text: locale.aiReportsRecommendations,
          ),
          RestrictRow(
            icon: asset.dataExport.svg(
              width: 22.w,
              height: 20.h,
              color: color.button.bgSecondary.withValues(
                alpha: 0.5,
              ),
            ),
            text: locale.dataExport,
          ),
          RestrictRow(
            icon: asset.activityHistory.svg(
              width: 22.w,
              height: 20.h,
              color: color.button.bgSecondary.withValues(
                alpha: 0.5,
              ),
            ),
            text: locale.extendedActivityHistory,
          ),
          RestrictRow(
            icon: asset.flexibleGoals.svg(
              width: 22.w,
              height: 20.h,
              color: color.button.bgSecondary.withValues(
                alpha: 0.5,
              ),
            ),
            text: locale.flexibleGoalSetting,
          ),
          RestrictRow(
            icon: asset.apiSource.svg(
              width: 20.w,
              height: 18.h,
              color: color.button.bgSecondary.withValues(
                alpha: 0.5,
              ),
            ),
            text: locale.multipleApiIntegration,
          ),
        ],
      ),
    );
  }
}
