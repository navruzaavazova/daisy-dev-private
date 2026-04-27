import 'package:flutter/material.dart';

class EfficiencyLevel extends StatelessWidget {
  const EfficiencyLevel({
    super.key,
    required this.value,
    this.width,
    required this.height,
    required this.borderWidth,
    required this.fillColor,
    required this.bgColor,
    required this.borderColor,
    this.maxValue,
    this.child,
  });
  final int value;
  final double? width;
  final double height;
  final double borderWidth;
  final Color fillColor;
  final Color bgColor;
  final Color borderColor;
  final int? maxValue;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    double borderRadius = height / 2;
    final double? progress = maxValue == null
        ? null
        : (value.clamp(0, maxValue!)) / maxValue!.clamp(1, double.infinity);

    return LayoutBuilder(
      builder: (context, constraints) {
        final effectiveWidth = width ?? constraints.maxWidth;
        return SizedBox(
          width: effectiveWidth,
          height: height,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // рамка
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(borderRadius),
                  border: Border.all(color: borderColor, width: borderWidth),
                ),
              ),
              // фон
              Positioned.fill(
                child: Padding(
                  padding: EdgeInsets.all(borderWidth),
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius:
                          BorderRadius.circular(borderRadius - borderWidth),
                    ),
                  ),
                ),
              ),
              // прогресс (только если maxValue != null)
              if (progress != null && progress > 0)
                Positioned(
                  left: borderWidth,
                  top: borderWidth,
                  bottom: borderWidth,
                  child: ClipRRect(
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(borderRadius - borderWidth),
                      right: Radius.circular(
                        progress >= 1 ? (borderRadius - borderWidth) : 0,
                      ),
                    ),
                    child: Container(
                      width: (effectiveWidth - borderWidth * 2) * progress,
                      color: fillColor,
                    ),
                  ),
                ),
              if (child != null) child!,
            ],
          ),
        );
      },
    );
  }
}
