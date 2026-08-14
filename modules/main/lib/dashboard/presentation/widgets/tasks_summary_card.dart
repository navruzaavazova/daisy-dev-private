import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/dashboard/presentation/models/dashboard_category.dart';

/// Карточка сводки категории с тремя показателями.
///
/// Контент-агностична: заголовок, подзаголовок и метрики целиком приходят от
/// [DashboardCategory] выбранного лепестка — карточка только рисует.
class TasksSummaryCard extends StatelessWidget {
  const TasksSummaryCard({
    super.key,
    required this.title,
    required this.metrics,
    required this.onOpen,
    this.subtitle,
  }) : assert(metrics.length == 3, 'Карточка рассчитана ровно на три метрики');

  final String title;
  final String? subtitle;
  final List<CategoryMetric> metrics;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final icons = Assets.icons;

    return CommonContainer(
      borderColor: colors.colorTransparent.transparent,
      borderRadius: 16.r,
      bgColor: colors.bgColors.bgWhite,
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h, bottom: 9.h),
        child: Column(
          spacing: 5.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: textStyles.body.cDSBBody14),
                ),
                GestureDetector(
                  onTap: onOpen,
                  behavior: HitTestBehavior.opaque,
                  child: icons.ndGoModule.svg(width: 16.w, height: 16.h),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final metric in metrics)
                  Expanded(
                    child: _Metric(
                      label: metric.label,
                      value: metric.value,
                      icon: metric.icon,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final SvgGenImage icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textStyles.body.sfLBody12.copyWith(
            fontSize: 13.sp,
            color: colors.textColors.textGrey700,
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          spacing: 6.w,
          children: [
            icon.svg(width: 14.w, height: 14.h),
            Flexible(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textStyles.body.sfMBody10.copyWith(
                  fontSize: 12.sp,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
