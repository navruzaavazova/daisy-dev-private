import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TodayStatisticsBarItem {
  const TodayStatisticsBarItem({
    required this.day,
    required this.value,
    required this.progress,
  });

  final String day;
  final String value;
  final double progress;
}

class TodayStatistics extends StatelessWidget {
  const TodayStatistics({
    super.key,
    required this.title,
    required this.items,
    this.onSelected,
    this.onTapAdd,
    this.onTapCalendar,
    this.initialSelectedIndex = 0,
  });

  final String title;
  final List<TodayStatisticsBarItem> items;
  final ValueChanged<int>? onSelected;
  final VoidCallback? onTapAdd;
  final VoidCallback? onTapCalendar;
  final int initialSelectedIndex;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return CommonContainer(
      borderRadius: 12.8.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.button.bgSub,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 6.6.h,
          horizontal: 14.w,
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 10.4.h,
                right: 11.w,
                bottom: 17.h,
              ),
              child: TodayStatisticsHeader(
                title: title,
                onTapAdd: onTapAdd,
                onTapCalendar: onTapCalendar,
              ),
            ),
            SingleLine(
              width: double.infinity,
              height: 1,
              color: color.button.bgGrey200,
            ),
            SizedBox(height: 16.h),
            TodayStatisticsBars(
              items: items,
              initialSelectedIndex: initialSelectedIndex,
              onSelected: onSelected,
            ),
          ],
        ),
      ),
    );
  }
}

class TodayStatisticsHeader extends StatelessWidget {
  const TodayStatisticsHeader({
    super.key,
    required this.title,
    this.onTapAdd,
    this.onTapCalendar,
  });

  final String title;
  final VoidCallback? onTapAdd;
  final VoidCallback? onTapCalendar;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            style: textStyle.body.cDSBBody21,
          ),
        ),
        GestureDetector(
          onTap: onTapAdd,
          child: CommonContainer(
            width: 35.w,
            height: 35.h,
            borderRadius: 23,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSub,
            child: Padding(
              padding: EdgeInsets.all(9),
              child: asset.workAddPlus.svg(
                width: 15.8.w,
                height: 15.8.h,
              ),
            ),
          ),
        ),
        SizedBox(width: 11.w),
        GestureDetector(
          onTap: onTapCalendar,
          child: CommonContainer(
            width: 35.w,
            height: 35.h,
            borderRadius: 23,
            borderColor: color.button.bgSecondary,
            bgColor: color.button.bgSub,
            child: Padding(
              padding: EdgeInsets.all(9),
              child: asset.workCalendar.svg(
                width: 15.8.w,
                height: 15.8.h,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class TodayStatisticsBars extends StatefulWidget {
  const TodayStatisticsBars({
    super.key,
    required this.items,
    this.onSelected,
    this.initialSelectedIndex = 0,
  });

  final List<TodayStatisticsBarItem> items;
  final ValueChanged<int>? onSelected;
  final int initialSelectedIndex;

  @override
  State<TodayStatisticsBars> createState() => _TodayStatisticsBarsState();
}

class _TodayStatisticsBarsState extends State<TodayStatisticsBars> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = _normalizedSelectedIndex(widget.initialSelectedIndex);
  }

  @override
  void didUpdateWidget(covariant TodayStatisticsBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (selectedIndex >= widget.items.length) {
      selectedIndex = _normalizedSelectedIndex(widget.initialSelectedIndex);
    }
  }

  int _normalizedSelectedIndex(int index) {
    if (widget.items.isEmpty) return 0;
    return index.clamp(0, widget.items.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.items.length, (index) {
        final item = widget.items[index];

        return TodayStatisticsBar(
          item: item,
          isSelected: selectedIndex == index,
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
            widget.onSelected?.call(index);
          },
        );
      }),
    );
  }
}

class TodayStatisticsBar extends StatelessWidget {
  const TodayStatisticsBar({
    super.key,
    required this.item,
    required this.onTap,
    required this.isSelected,
  });

  final TodayStatisticsBarItem item;
  final VoidCallback onTap;
  final bool isSelected;

  String get progressText => '${(item.progress * 100).toStringAsFixed(0)}%';

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final icon = Assets.icons;
    final progress = item.progress.clamp(0.0, 1.0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 35.w,
            height: 74.h,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF4F3),
              borderRadius: BorderRadius.circular(999),
              border: isSelected
                  ? Border.all(color: const Color(0xFF198A43), width: 1)
                  : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: FractionallySizedBox(
                      heightFactor: progress,
                      widthFactor: 1,
                      child: Container(
                        color: const Color(0xFFBDECCB),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.day,
                          style: textStyle.body.sfLBody12.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.value,
                          style: textStyle.body.sfSBBody12.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        if (progress < 1.0)
          Text(
            progressText,
            style: textStyle.body.sfMBody10,
          ),
        if (progress == 1.0)
          icon.workCheckDouble.svg(
            width: 14.w,
            height: 14.h,
          ),
      ],
    );
  }
}
