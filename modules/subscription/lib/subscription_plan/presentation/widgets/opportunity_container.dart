import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class OpportunityContainer extends StatelessWidget {
  const OpportunityContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 22.h,
        horizontal: 20.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 12.h,
        children: [
          IconTextRow(
            icon: asset.aiRequest.svg(
              width: 21.w,
              height: 22.h,
            ),
            text: locale.unlimitedAIRequest,
          ),
          IconTextRow(
            icon: asset.aiReports.svg(
              width: 20.w,
              height: 22.h,
            ),
            text: locale.aiReportsRecommendations,
          ),
          IconTextRow(
            icon: asset.dataExport.svg(
              width: 22.w,
              height: 20.h,
            ),
            text: locale.dataExport,
          ),
          IconTextRow(
            icon: asset.activityHistory.svg(
              width: 22.w,
              height: 20.h,
            ),
            text: locale.extendedActivityHistory,
          ),
          IconTextRow(
            icon: asset.flexibleGoals.svg(
              width: 22.w,
              height: 20.h,
            ),
            text: locale.flexibleGoalSetting,
          ),
          IconTextRow(
            icon: asset.apiSource.svg(
              width: 22.w,
              height: 20.h,
            ),
            text: locale.multipleApiIntegration,
          ),
          UpgradeCost(price: 5, period: 'mo')
        ],
      ),
    );
  }
}
