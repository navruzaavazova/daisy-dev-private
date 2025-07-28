import 'package:common_base/extensions/build_context_ex.dart';
import 'package:flutter/material.dart';

class DailySegmentedControl extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onDaySelected;

  const DailySegmentedControl({
    super.key,
    this.selectedIndex = 0,
    required this.onDaySelected,
  });

  @override
  State<DailySegmentedControl> createState() => _DailySegmentedControlState();
}

class _DailySegmentedControlState extends State<DailySegmentedControl> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    final days = const ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

    final size = 18.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(days.length, (i) {
        final isSelected = i == selectedIndex;
        return Padding(
          padding: EdgeInsets.only(right: 3, top: 5),
          child: GestureDetector(
            onTap: () {
              setState(() => selectedIndex = i);
              widget.onDaySelected(i);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: isSelected
                    ? color.switcherColors.white
                    : Colors.transparent,
                border: Border.all(
                  color: color.switcherColors.white,
                  width: 1,
                ),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 150),
                  style: isSelected
                      ? textStyle.body.sbBody9
                          .copyWith(color: color.textColors.textWarmBlack)
                      : textStyle.body.rBody9,
                  child: Text(days[i]),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
