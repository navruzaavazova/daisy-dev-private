import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/dashboard/presentation/models/petal_ui.dart';

/// Карточка сводки категории с тремя показателями.
///
/// Контент-агностична: заголовок и метрики целиком приходят из
/// [DashboardPetalSummary] верхнего лепестка — карточка только рисует и не
/// знает, какая это категория.
class TasksSummaryCard extends StatelessWidget {
  const TasksSummaryCard({
    super.key,
    required this.title,
    required this.metrics,
    required this.onOpen,
  }) : assert(metrics.length == 3, 'Карточка рассчитана ровно на три метрики');

  final String title;
  final List<CategoryMetric> metrics;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final icons = Assets.icons;

    return GestureDetector(
      onTap: onOpen,
      child: CommonContainer(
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
                  icons.ndGoModule.svg(width: 16.w, height: 16.h),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (index, metric) in metrics.indexed)
                    Expanded(
                      child: _Metric(
                        label: metric.label,
                        value: metric.value,
                        icon: metric.icon,
                        alignment: _slotAlignment(index, metrics.length),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Anchors each slot to its own edge of the row: first to the left, last to the
/// right, anything between centred.
///
/// Derived from position rather than assigned per slot, so the card still knows
/// nothing about which category it is drawing — and adding or removing a slot
/// would not need this revisited.
///
/// The columns deliberately stay equal thirds instead of hugging their content.
/// Letting them size to content would reflow the whole row every time a value
/// changed — a Timing slot going from `—` to `18:06 – 19:06` would shove the
/// other two labels sideways, and these values change on rotation, on every
/// save, and on day rollover.
CrossAxisAlignment _slotAlignment(int index, int count) {
  if (index == 0) return CrossAxisAlignment.start;
  if (index == count - 1) return CrossAxisAlignment.end;
  return CrossAxisAlignment.center;
}

MainAxisAlignment _rowAlignment(CrossAxisAlignment alignment) =>
    switch (alignment) {
      CrossAxisAlignment.end => MainAxisAlignment.end,
      CrossAxisAlignment.center => MainAxisAlignment.center,
      _ => MainAxisAlignment.start,
    };

TextAlign _textAlign(CrossAxisAlignment alignment) => switch (alignment) {
      CrossAxisAlignment.end => TextAlign.end,
      CrossAxisAlignment.center => TextAlign.center,
      _ => TextAlign.start,
    };

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.icon,
    this.alignment = CrossAxisAlignment.start,
  });

  final String label;
  final String value;
  final SvgGenImage icon;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          label,
          textAlign: _textAlign(alignment),
          style: textStyles.body.sfLBody12.copyWith(
            fontSize: 13.sp,
            color: colors.textColors.textGrey700,
          ),
        ),
        SizedBox(height: 4.h),
        // The icon+value pair is anchored by the Row rather than by the Column:
        // the Row fills the slot, so the Column's crossAxisAlignment alone would
        // have no effect on it.
        Row(
          spacing: 6.w,
          mainAxisAlignment: _rowAlignment(alignment),
          children: [
            icon.svg(width: 14.w, height: 14.h),
            Flexible(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: _textAlign(alignment),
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
