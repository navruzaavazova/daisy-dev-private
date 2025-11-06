import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomSegmentedControl extends StatefulWidget {
  const CustomSegmentedControl({
    required this.segment1,
    required this.segment2,
    required this.onSegmentChosen,
    required this.height,
    this.width = double.infinity,
    this.segment3,
    this.selectedSegment, // <-- добавлено
    super.key,
  });

  final String segment1;
  final String segment2;
  final String? segment3;
  final ValueChanged<String> onSegmentChosen;
  final double height;
  final double width;
  final String? selectedSegment; // <-- добавлено

  @override
  State<CustomSegmentedControl> createState() =>
      _CustomSegmentedControlState();
}

class _CustomSegmentedControlState extends State<CustomSegmentedControl> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _updateSelectedIndexFromSegment();
  }

  @override
  void didUpdateWidget(covariant CustomSegmentedControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    // если selectedSegment обновился — пересчитать индекс
    if (oldWidget.selectedSegment != widget.selectedSegment) {
      _updateSelectedIndexFromSegment();
    }
  }

  void _updateSelectedIndexFromSegment() {
    final segments = [
      widget.segment1,
      widget.segment2,
      if (widget.segment3 != null) widget.segment3!,
    ];

    if (widget.selectedSegment != null) {
      final idx = segments.indexOf(widget.selectedSegment!);
      if (idx != -1) {
        selectedIndex = idx;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final segments = [
      widget.segment1,
      widget.segment2,
      if (widget.segment3 != null) widget.segment3!,
    ];

    final count = segments.length;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Container(
      height: widget.height,
      width: widget.width,
      decoration: BoxDecoration(
        color: color.colorTransparent.transparent,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: color.switcherColors.white),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                left: (width / count) * selectedIndex,
                width: width / count,
                top: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: color.switcherColors.white,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              Row(
                children: List.generate(count, (index) {
                  final isSelected = index == selectedIndex;

                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        widget.onSegmentChosen(segments[index]);
                      },
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 150),
                          style: isSelected
                              ? textStyle.body.sbBody9.copyWith(
                                  color: color.textColors.textWarmBlack,
                                )
                              : textStyle.body.rBody9,
                          child: Text(segments[index]),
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
