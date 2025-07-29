import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ProgressSlider extends StatelessWidget {
  final double value;

  const ProgressSlider({
    super.key,
    required this.value,
  });

  Color getSliderColor(double percent, ProgressColors color) {
    if (percent <= 20) {
      return color.lowColor;
    } else if (percent <= 66) {
      return color.mediumColor;
    } else {
      return color.highColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final contextColor = context.themes.colors.progressColors;
    final color = getSliderColor(
      value,
      contextColor,
    );
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: color,
        inactiveTrackColor: contextColor.lowColor,
        trackHeight: 5.h,
        thumbShape: RoundSliderThumbShape(
          enabledThumbRadius: 0,
        ),
        trackShape: CustomProgressHeightTrackShape(
          activeTrackHeight: 5.h,
          inactiveTrackHeight: 1.h,
        ),
        thumbColor: color,
        overlayShape: RoundSliderOverlayShape(overlayRadius: 1),
      ),
      child: Slider(
        value: value,
        min: 0,
        max: 100,
        onChanged: (_) {},
      ),
    );
  }
}
