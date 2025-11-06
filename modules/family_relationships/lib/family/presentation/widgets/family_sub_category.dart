import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class FamilySubCategory extends StatefulWidget {
  const FamilySubCategory({super.key});

  @override
  State<FamilySubCategory> createState() => _FamilySubCategoryState();
}

class _FamilySubCategoryState extends State<FamilySubCategory> {
  @override
  void initState() {
    super.initState();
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
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    final locale = context.familyLocale;
    return CommonContainer(
      borderRadius: 15.r,
      width: 172.w,
      height: 180.h,
      borderColor: color.containerColors.pastelBgColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.bgColor,
      child: BlocBuilder<GetSubCategoryStatsBloc, GetSubCategoryStatsState>(
        builder: (context, state) {
          final categories = state.subCategoryStats;
          SubCategoryStatsModel? safeFind(
              List<SubCategoryStatsModel>? list, int id) {
            if (list == null) return null;
            return list.firstWhere(
              (e) => e.subCategoryId == id,
              orElse: () => const SubCategoryStatsModel(
                subCategoryId: 0,
                subCategoryName: '',
                completed: 0,
                notCompleted: 0,
                total: 0,
                completionRatePercentage: 0,
                totalPlannedDuration: '00:00:00',
                totalActualSpentTime: '00:00:00',
                totalPlannedDurationInSeconds: 0,
                totalActualSpentTimeInSeconds: 0,
                totalPlannedDurationInMinutes: 0,
                totalActualSpentTimeInMinutes: 0,
                totalPlannedDurationInHours: 0,
                totalActualSpentTimeInHours: 0,
                efficiencyPercentage: 0,
                timeVarianceSeconds: 0,
                timeVarianceHours: 0,
              ),
            );
          }

          final friends = safeFind(categories, 8);
          final family = safeFind(categories, 9);
          final parents = safeFind(categories, 10);

          return ProportionalBlocks(
            height: 170.h,
            width: double.infinity,
            sections: [
              PercentSection(
                label: locale.family,
                percent: family?.completionRatePercentage?.toInt() ?? 30,
                color: color.containerColors.pastelBgColor,
              ),
              PercentSection(
                label: locale.parents,
                percent: parents?.completionRatePercentage?.toInt() ?? 40,
                color: color.containerColors.pantoneBgColor,
              ),
              PercentSection(
                label: locale.friends,
                percent: friends?.completionRatePercentage?.toInt() ?? 30,
                color: color.containerColors.bgColor,
              ),
            ],
          );
        },
      ),
    );
  }
}
