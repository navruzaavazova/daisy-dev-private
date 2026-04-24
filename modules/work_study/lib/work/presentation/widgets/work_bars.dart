import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:work_study/work_study.dart';

class WorkBars extends StatefulWidget {
  const WorkBars({super.key, this.onSelected});
  final ValueChanged<int>? onSelected;

  @override
  State<WorkBars> createState() => _WorkBarsState();
}

class _WorkBarsState extends State<WorkBars> {
  int selectedIndex = 0;
  final items = [
    {
      'day': 'S',
      'value': '16',
      'progress': 1.0,
    },
    {
      'day': 'M',
      'value': '10',
      'progress': 0.5,
    },
    {
      'day': 'T',
      'value': '15',
      'progress': 0.7,
    },
    {
      'day': 'W',
      'value': '12',
      'progress': 0.4,
    },
    {
      'day': 'T',
      'value': '18',
      'progress': 0.6,
    },
    {
      'day': 'F',
      'value': '20',
      'progress': 0.8,
    },
    {
      'day': 'S',
      'value': '14',
      'progress': 0.3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final locale = context.workLocale;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(items.length, (index) {
        final item = items[index];
        return WorkBar(
          day: item[locale.day] as String,
          value: item[locale.value] as String,
          progress: item[locale.progress] as double,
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
          child: Column(
            children: [
              Container(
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
                          child: Container(
                            color: const Color(0xFFBDECCB),
                          ),
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(day,
                                style: textStyle.body.sfLBody12.copyWith(
                                    color: color.textColors.textGrey800)),
                            const SizedBox(height: 5),
                            Text(
                              value,
                              style: textStyle.body.sfSBBody12.copyWith(
                                  color: color.textColors.textGrey800),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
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
          )
      ],
    );
  }
}
