import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Horizontal week strip ending at today (today = rightmost bar).
/// Tapping a bar reports the picked [DateTime] (00:00 local) upward.
///
/// Counts/progress are still placeholders — once the bar-summary endpoint
/// lands, swap [_BarData] for a real model and feed it via a stream/bloc.
class WorkBars extends StatefulWidget {
  const WorkBars({
    super.key,
    this.onSelected,
    this.initialSelected,
  });

  /// Fires the picked day at midnight local time.
  final ValueChanged<DateTime>? onSelected;

  /// Pre-selected day; defaults to today.
  final DateTime? initialSelected;

  @override
  State<WorkBars> createState() => _WorkBarsState();
}

class _WorkBarsState extends State<WorkBars> {
  static const int _dayCount = 7;

  late List<DateTime> _days;
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _days = _buildTrailingWeek(DateTime.now());
    final preselected = widget.initialSelected != null
        ? _stripTime(widget.initialSelected!)
        : _days.last;
    _selectedIndex = _days.indexWhere((d) => d == preselected);
    if (_selectedIndex == -1) _selectedIndex = _days.length - 1;
  }

  /// Last 7 days inclusive — today is the rightmost element.
  static List<DateTime> _buildTrailingWeek(DateTime anchor) {
    final today = _stripTime(anchor);
    return List<DateTime>.generate(
      _dayCount,
      (i) => today.subtract(Duration(days: _dayCount - 1 - i)),
    );
  }

  static DateTime _stripTime(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(_days.length, (index) {
        final day = _days[index];
        return WorkBar(
          day: DateFormat('E').format(day).substring(0, 1),
          value: day.day.toString(),
          progress: 0,
          isSelected: _selectedIndex == index,
          onTap: () {
            if (_selectedIndex == index) return;
            setState(() => _selectedIndex = index);
            widget.onSelected?.call(day);
          },
        );
      }),
    );
  }
}

class WorkBar extends StatelessWidget {
  const WorkBar({
    super.key,
    required this.day,
    required this.value,
    required this.progress,
    required this.onTap,
    required this.isSelected,
  });

  final String day;
  final String value;
  final double progress;
  final bool isSelected;
  final VoidCallback onTap;

  String get progressText => '${(progress * 100).toStringAsFixed(0)}%';

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final icon = Assets.icons;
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
                      heightFactor: progress.clamp(0.0, 1.0),
                      widthFactor: 1,
                      child: Container(color: const Color(0xFFBDECCB)),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          day,
                          style: textStyle.body.sfLBody12.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          value,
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
          Text(progressText, style: textStyle.body.sfMBody10)
        else
          icon.workCheckDouble.svg(width: 14.w, height: 14.h),
      ],
    );
  }
}
