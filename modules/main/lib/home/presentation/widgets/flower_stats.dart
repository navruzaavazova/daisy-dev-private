import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class FlowerStats extends StatefulWidget {
  const FlowerStats({super.key, required this.router});
  final HomeRouter router;

  @override
  State<FlowerStats> createState() => _FlowerStatsState();
}

class _FlowerStatsState extends State<FlowerStats> {
  @override
  void initState() {
    super.initState();
    context.read<CategoryStatsBloc>().add(
          SetCategoryStatsEvent(
            startTime: DateTime.now().toUtc().subtract(
                  Duration(
                    days: 30,
                  ),
                ),
            endTime: DateTime.now().toUtc(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;

    return BlocBuilder<CategoryStatsBloc, CategoryStatsState>(
      builder: (context, state) {
        final categories = state.categoryStats;
        final work = categories?.firstWhere((e) => e.categoryId == 1);
        final family = categories?.firstWhere((e) => e.categoryId == 3);
        final health = categories?.firstWhere((e) => e.categoryId == 2);
        final leisure = categories?.firstWhere((e) => e.categoryId == 4);
        final money = categories?.firstWhere((e) => e.categoryId == 5);

        int colorFor(CategoryStatsResponseModel? data) {
          if (data == null || data.total == 0) return 0;
          final ratio = data.completed / data.total;
          return (ratio * 100).round();
        }

        int percFor(CategoryStatsResponseModel? data) =>
            data?.completionRatePercentage.toInt() ?? 0;

        return Column(
          children: [
            DaisyFlower(
              navigateToWork: () => widget.router.navigateToWork(context),
              navigateToFamily: () => widget.router.navigateToFamily(context),
              navigateToHealth: () => widget.router.navigateToHealth(context),
              navigateToLeisure: () => widget.router.navigateToLeisure(context),
              navigateToMoney: () => widget.router.navigateToFinance(context),
              workColor: colorFor(work),
              workPerc: percFor(work),
              familyColor: colorFor(family),
              familyPerc: percFor(family),
              healthColor: colorFor(health),
              healthPerc: percFor(health),
              moneyColor: colorFor(money),
              moneyPerc: percFor(money),
              leisureColor: colorFor(leisure),
              leisurePerc: percFor(leisure),
            ),
            CustomButton(
              onPressed: () => showModalBottomSheet(
                context: context,
                builder: (sheetContext) =>  VoiceAssistantSheet(
                  sheetContext: sheetContext,
                ),
              ),
              borderRadius: 50.r,
              borderColor: color.button.greenBorder.withValues(alpha: 0.7),
              buttonColor: color.button.bgSecondary,
              height: 65.h,
              width: 65.w,
              child: asset.voiceIcon.svg(
                width: 20.w,
                height: 32.h,
              ),
            ),
            SizedBox(
              height: 11.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonContainer(
                    width: 173.w,
                    height: 142.h,
                    borderRadius: 15.r,
                    borderColor:
                        color.containerColors.greenBorderColor.withValues(
                      alpha: 0.7,
                    ),
                    bgColor: color.containerColors.bgColor,
                    child: ProgressWidget(),
                  ),
                  CommonContainer(
                    width: 173.h,
                    height: 142.h,
                    borderRadius: 15.r,
                    borderColor:
                        color.containerColors.greenBorderColor.withValues(
                      alpha: 0.7,
                    ),
                    bgColor: color.containerColors.bgColor,
                    child: DynamicsWidget(),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
