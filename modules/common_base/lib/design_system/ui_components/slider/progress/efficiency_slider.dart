import 'package:flutter/material.dart';

class EfficiencyLevel extends StatelessWidget {
  final int value;
  final double width;
  final double height;
  final double borderWidth;
  final Color fillColor;
  final Color bgColor;

  const EfficiencyLevel({
    super.key,
    required this.value,
    required this.width,
    required this.height,
    required this.borderWidth, required this.fillColor, required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    double borderRadius = height / 2;
    const double borderWidth = 2;


    final double progress = (value.clamp(0, 100)) / 100.0;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          // Бордер
          Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(color: fillColor, width: borderWidth),
            ),
          ),
          // Фон
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(borderWidth),
              child: Container(
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius:
                      BorderRadius.circular(borderRadius - borderWidth),
                ),
              ),
            ),
          ),
          // Прогресс
          Positioned(
            left: borderWidth,
            top: borderWidth,
            bottom: borderWidth,
            child: ClipRRect(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(borderRadius - borderWidth),
                right: Radius.circular(
                    progress >= 1 ? (borderRadius - borderWidth) : 0),
              ),
              child: Container(
                width: (width - borderWidth * 2) * progress,
                color: fillColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
