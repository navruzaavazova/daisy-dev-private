import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Светлый переключатель периодов из нового макета отчётов.
///
/// От [ReportSegmentedController] отличается только палитрой (тёмная плашка на
/// светлой подложке вместо белой на прозрачной), но именно палитра и завязана
/// на тёмную тему старого экрана — отсюда отдельный виджет.
class OverviewSegmentedControl extends StatefulWidget {
  const OverviewSegmentedControl({
    super.key,
    required this.segments,
    required this.onSegmentChosen,
    this.initialIndex = 0,
    this.height,
  });

  final List<String> segments;
  final ValueChanged<int> onSegmentChosen;
  final int initialIndex;
  final double? height;

  @override
  State<OverviewSegmentedControl> createState() => _OverviewSegmentedControlState();
}

class _OverviewSegmentedControlState extends State<OverviewSegmentedControl> {
  late int _selectedIndex = widget.initialIndex;

  static const Duration _animation = Duration(milliseconds: 200);

  void _select(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
    widget.onSegmentChosen(index);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final count = widget.segments.length;
    final radius = BorderRadius.circular(24.r);

    return CommonContainer(
      borderColor: color.containerColors.gray50,
      borderWidth: 5,
      height: widget.height ?? 40.5.h,
      bgColor: color.containerColors.gray100,
      borderRadius: 100.r,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final segmentWidth = constraints.maxWidth / count;

          return Stack(
            children: [
              AnimatedPositioned(
                duration: _animation,
                curve: Curves.easeOut,
                left: (segmentWidth * _selectedIndex) + 5,
                width: segmentWidth - 10,

                top: (constraints.maxHeight - 32.5.h) / 2,
                height: 32.5.h,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color.containerColors.secondary800,
                    borderRadius: radius,
                  ),
                ),
              ),
              Row(
                children: List.generate(count, (index) {
                  final isSelected = index == _selectedIndex;

                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _select(index),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: _animation,
                          style: isSelected
                              ? textStyle.body.sfMBody14.copyWith(
                                  color: color.textColors.textWhite,
                                )
                              : textStyle.body.sfMBody14,
                          child: Text(widget.segments[index]),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          );
        },
      ),
    );
  }
}
