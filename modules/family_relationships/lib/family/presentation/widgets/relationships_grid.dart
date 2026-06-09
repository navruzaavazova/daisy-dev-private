import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class RelationshipsGrid extends StatefulWidget {
  const RelationshipsGrid({super.key});

  @override
  State<RelationshipsGrid> createState() => _RelationshipsGridState();
}

class _RelationshipsGridState extends State<RelationshipsGrid> {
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
    final icons = Assets.icons;

    return BlocBuilder<GetSubCategoryStatsBloc, GetSubCategoryStatsState>(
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

        final family = safeFind(categories, 9);
        final parents = safeFind(categories, 10);
        final friends = safeFind(categories, 8);
        final relatives = safeFind(categories, 11);

        return GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 1.05,
          ),
          children: [
            _RelationshipCard(
              label: locale.family,
              percent: family?.completionRatePercentage?.toInt() ?? 0,
              bgColor: color.button.blue100,
              icon: icons.icFamilyNew,
            ),
            _RelationshipCard(
              label: locale.parents,
              percent: parents?.completionRatePercentage?.toInt() ?? 0,
              bgColor: color.containerColors.greenHealth,
              icon: icons.icParents,
            ),
            _RelationshipCard(
              label: locale.friends,
              percent: friends?.completionRatePercentage?.toInt() ?? 0,
              bgColor: color.containerColors.purpleHealth,
              icon: icons.icFirends,
            ),
            _RelationshipCard(
              label: locale.relatives,
              percent: relatives?.completionRatePercentage?.toInt() ?? 0,
              bgColor: color.containerColors.yellowHealth,
              icon: icons.icRelatives,
            ),
          ],
        );
      },
    );
  }
}

class _RelationshipCard extends StatelessWidget {
  const _RelationshipCard({
    required this.label,
    required this.percent,
    required this.bgColor,
    required this.icon,
  });

  final String label;
  final int percent;
  final Color bgColor;
  final SvgGenImage icon;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      padding: EdgeInsets.all(14.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: icon.svg(width: 24.w, height: 24.h),
                ),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Icon(
                  Icons.more_horiz,
                  color: Colors.black.withValues(alpha: 0.4),
                  size: 20,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(label, style: textStyle.body.rBody14),
          SizedBox(height: 2.h),
          Text('$percent%', style: textStyle.body.sbBody32),
        ],
      ),
    );
  }
}
