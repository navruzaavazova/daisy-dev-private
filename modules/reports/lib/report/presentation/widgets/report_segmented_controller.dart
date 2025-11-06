import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ReportSegmentedController extends StatefulWidget {
  const ReportSegmentedController({
    required this.segment1,
    required this.segment2,
    required this.onSegmentChosen,
    required this.height,
    required this.selectedSegment,
    this.width = double.infinity,
    this.segment3,
    super.key,
  });

  final String segment1;
  final String segment2;
  final String? segment3;
  final String selectedSegment;
  final ValueChanged<String> onSegmentChosen;
  final double height;
  final double width;

  @override
  State<ReportSegmentedController> createState() =>
      _ReportSegmentedControllerState();
}

class _ReportSegmentedControllerState extends State<ReportSegmentedController> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _updateSelectedIndex();
  }

  @override
  void didUpdateWidget(covariant ReportSegmentedController oldWidget) {
    super.didUpdateWidget(oldWidget);
    // если родитель сменил selectedSegment — обновляем выделение
    if (oldWidget.selectedSegment != widget.selectedSegment) {
      _updateSelectedIndex();
    }
  }

  void _updateSelectedIndex() {
    final segments = [
      widget.segment1,
      widget.segment2,
      if (widget.segment3 != null) widget.segment3!,
    ];

    // ищем индекс по тексту сегмента
    final index = segments.indexOf(widget.selectedSegment);
    if (index != -1) {
      selectedIndex = index;
    } else {
      selectedIndex = 0;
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
        borderRadius: BorderRadius.circular(21.r),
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
                    borderRadius: BorderRadius.circular(21.r),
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
                              ? textStyle.body.sbBody14.copyWith(
                                  color: color.textColors.textWarmBlack,
                                )
                              : textStyle.body.rBody14,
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
