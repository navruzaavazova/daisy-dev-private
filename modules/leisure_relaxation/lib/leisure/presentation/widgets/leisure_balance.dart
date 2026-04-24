import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureBalance extends StatefulWidget {
  const LeisureBalance({super.key});

  @override
  State<LeisureBalance> createState() => _LeisureBalanceState();
}

class _LeisureBalanceState extends State<LeisureBalance> {
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));

    context.read<GetSubCategoryStatsBloc>().add(
          SetGetSubCategoryStatsEvent(
            categoryId: 4, // Leisure & Recreation
            startTime: startDate,
            endTime: endDate,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

    return Padding(
      padding: EdgeInsets.only(
        top: 12.h,
        bottom: 18.h,
        left: 15.w,
        right: 16.w,
      ),
      child: BlocBuilder<GetSubCategoryStatsBloc, GetSubCategoryStatsState>(
        builder: (context, state) {
          final categories = state.subCategoryStats ?? [];

          return Column(
            spacing: 8.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${locale.rememberBalance}:',
                style: textStyle.body.sbBody14,
              ),
              if (categories.isEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Text(
                    "No Data",
                    style: textStyle.body.rBody12.copyWith(
                      color: context.themes.colors.textColors.textWhite,
                    ),
                  ),
                )
              else
                ...categories.map((sub) {
                  final percent =
                      sub.completionRatePercentage?.clamp(0, 100).toDouble();
                  return LeisureActivitySlider(
                    title: sub.subCategoryName ?? 'Unknown',
                    value: percent?.toInt() ?? 0,
                    maxValue: 100,
                  );
                }),
            ],
          );
        },
      ),
    );
  }
}
