
import 'package:common_base/common_base.dart';
import 'package:flutter/widgets.dart';

class BuildPetal extends StatelessWidget {
  const BuildPetal({
    super.key,
    required this.targetSize,
    required this.colorGrade,
    required this.angleDeg,
  });
  final int targetSize;
  final int colorGrade;
  final double angleDeg;

  Color colorFromGrade(int grade, BuildContext context) {
    final gradeColors = context.themes.colors.petalColors.gradeColors;
    for (final entry in gradeColors.entries) {
      if (grade <= entry.key) return entry.value;
    }
    return gradeColors.values.last;
  }

  @override
  Widget build(BuildContext context) {
    final color = colorFromGrade(colorGrade, context);
    if (targetSize <= 20) {
      return CustomPetal20(
        color: color,
        angle: angleDeg,
        size: 95,
      );
    } else if (targetSize <= 40) {
      return CustomPetal40(
        color: color,
        angle: angleDeg,
        size: 100,
      );
    } else if (targetSize <= 60) {
      return CustomPetal60(
        color: color,
        angle: angleDeg,
        size: 110,
      );
    } else if (targetSize <= 80) {
      return CustomPetal80(
        color: color,
        angle: angleDeg,
        size: 120,
      );
    } else {
      return CustomPetal100(
        color: color,
        angle: angleDeg,
        size: 130,
        borderColor:
            context.themes.colors.petalColors.petal100.withValues(alpha: 0.5),
      );
    }
  }
}
