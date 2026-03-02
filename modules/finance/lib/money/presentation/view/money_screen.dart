import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyScreen extends StatelessWidget {
  const MoneyScreen({
    super.key,
    required this.router,
  });
  final MoneyRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgCadmiumGreen,

      body: Padding(
        padding: EdgeInsets.all(
          10.h,
        ),
        child: Column(
          spacing: 10.h,
          children: [
            CommonContainer(
              borderRadius: 15.r,
              borderColor: color.containerColors.pastelBgColor.withValues(
                alpha: 0.7,
              ),
              bgColor: color.containerColors.bgColor,
              child: FinancialDashboard(
                navigateToAllTransaction: () =>
                    router.navigateToTransaction(context),
              ),
            ),
            UpcomingWidget(
              navigateToAllUpcoming: () => router.navigateToUpcoming(context),
            ),
            FinancialGoalsWidget(navigateToGoals: (){})
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsetsGeometry.only(
          bottom: 55.h,
        ),
        child: FloatingActionButton(
          onPressed: () => router.navigateToEvents(
            categoryName: locale.finance,
            context: context,
            categoryId: 1,
          ),
          backgroundColor: color.button.bgSecondary,
          shape: CircleBorder(),
          child: asset.plus.svg(
            width: 24.w,
            height: 24.h,
            color: color.button.bgPrimary,
          ),
        ),
      ),
      bottomSheet: Container(
        color: color.bgColors.bgCadmiumGreen,
        padding: EdgeInsets.only(
          left: 10.w,
          right: 10.w,
          top: 5.h,
          bottom: 20.h,
        ),
        child: const AssistantTextField(),
      ),
    );
  }
}
