import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

/// Модель для одного бара
class HealthIconBarData {
  const HealthIconBarData({
    required this.done,
    required this.total,
    required this.label,
  });

  final int done;
  final int total;
  final String label;
}

/// Отдельный виджет для сабкатегорий здоровья
class HealthSubCategoryBars extends StatefulWidget {
  const HealthSubCategoryBars({
    super.key,
    required this.categoryId,
  });

  final int categoryId;

  @override
  State<HealthSubCategoryBars> createState() => _HealthSubCategoryBarsState();
}

class _HealthSubCategoryBarsState extends State<HealthSubCategoryBars> {
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final startDate = now.subtract(Duration(days: now.weekday - 1));
    final endDate = startDate.add(const Duration(days: 6));

    context.read<GetSubCategoryStatsBloc>().add(
          SetGetSubCategoryStatsEvent(
            categoryId: widget.categoryId,
            startTime: startDate,
            endTime: endDate,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;

    return BlocBuilder<GetSubCategoryStatsBloc, GetSubCategoryStatsState>(
      builder: (context, state) {
        final categories = state.subCategoryStats ?? [];
        final hasData = categories.isNotEmpty;

        if (state.status.isLoading) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: CircularProgressIndicator(
                color: color.button.bgSecondary,
                strokeWidth: 2,
              ),
            ),
          );
        }

        if (state.status.isError) {
          return Text(
            "Error loading data",
            style: textStyle.body.rBody12.copyWith(
              color: color.textColors.textWhite,
            ),
          );
        }

        if (!hasData) {
          return Text(
            "No data",
            style: textStyle.body.rBody12.copyWith(
              color: color.textColors.textWhite,
            ),
          );
        }

        final bars = categories.map((sub) {
          final done = sub.completed;
          final total = sub.total == 0 ? 1 : sub.total;
          return HealthIconBarData(
            done: done ?? 0,
            total: total ?? 0,
            label: sub.subCategoryName ?? 'Unknown',
          );
        }).toList();

        final globalMax =
            bars.map((b) => b.total).reduce((a, b) => a > b ? a : b);

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10.w,
          children: bars.map((bar) {
            return _HealthIconBar(
              bar: bar,
              globalMax: globalMax,
            );
          }).toList(),
        );
      },
    );
  }
}

/// Внутренний элемент — одиночный бар
class _HealthIconBar extends StatelessWidget {
  const _HealthIconBar({
    required this.bar,
    required this.globalMax,
  });

  final HealthIconBarData bar;
  final int globalMax;

  @override
  Widget build(BuildContext context) {
    final icon = _getIconForLabel(bar.label);
    return IconBar(
      icon: icon,
      done: bar.done,
      total: bar.total,
      globalMax: globalMax,
    );
  }

  Widget _getIconForLabel(String label) {
    final icons = Assets.icons;
    final lower = label.toLowerCase();
    if (lower.contains('sleep')) return icons.sleepIcon.svg();
    if (lower.contains('activity')) return icons.runIcon.svg();
    if (lower.contains('heart') || lower.contains('health')) {
      return icons.heartIcon.svg();
    }
    if (lower.contains('kcal') || lower.contains('calorie')) {
      return icons.kcalIcon.svg();
    }
    return icons.runIcon.svg();
  }
}
