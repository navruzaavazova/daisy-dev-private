import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomSegmentedControl extends StatefulWidget {
  final String segment1;
  final String segment2;
  final String? segment3;
  final ValueChanged<String> onSegmentChosen;

  const CustomSegmentedControl({
    super.key,
    required this.segment1,
    required this.segment2,
    this.segment3,
    required this.onSegmentChosen,
  });

  @override
  State<CustomSegmentedControl> createState() => _CustomSegmentedControlState();
}

class _CustomSegmentedControlState extends State<CustomSegmentedControl> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final segments = [
      widget.segment1,
      widget.segment2,
      if (widget.segment3 != null) widget.segment3!
    ];

    final count = segments.length;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Container(
      height: 20,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: color.colorTransparent.transparent,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: color.switcherColors.white,
        ),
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
                    borderRadius: BorderRadius.circular(30),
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
