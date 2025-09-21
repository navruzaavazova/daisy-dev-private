
import 'dart:math' as math;

import 'package:flutter/material.dart';

class CustomProgressHeightTrackShape extends SliderTrackShape {

  const CustomProgressHeightTrackShape({
    this.activeTrackHeight = 12,
    this.inactiveTrackHeight = 6,
  });
  final double activeTrackHeight;
  final double inactiveTrackHeight;

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = math.max(activeTrackHeight, inactiveTrackHeight);
    final double trackLeft = offset.dx;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isEnabled = false,
    bool isDiscrete = false,
    required TextDirection textDirection,
  }) {
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    final Paint inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor!;
    final Paint activePaint = Paint()..color = sliderTheme.activeTrackColor!;

    final Rect fullInactiveRect = Rect.fromLTWH(
      trackRect.left,
      trackRect.top + (trackRect.height - inactiveTrackHeight) / 2,
      trackRect.width,
      inactiveTrackHeight,
    );
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
          fullInactiveRect, Radius.circular(inactiveTrackHeight / 2)),
      inactivePaint,
    );
    final Rect activeRect = Rect.fromLTRB(
      trackRect.left,
      trackRect.top + (trackRect.height - activeTrackHeight) / 2,
      thumbCenter.dx,
      trackRect.top +
          (trackRect.height - activeTrackHeight) / 2 +
          activeTrackHeight,
    );
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
          activeRect, Radius.circular(activeTrackHeight / 2)),
      activePaint,
    );
  }
}
