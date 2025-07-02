import 'package:common_base/common_base.dart';
import 'package:flutter/widgets.dart';
import 'package:main/main.dart';

class BuildPetal extends StatelessWidget {
  const BuildPetal({
    super.key,
    required this.targetSize,
    required this.colorGrade,
    required this.angleDeg,
    required this.iconAlignment,
    required this.icon,
  });
  final int targetSize;
  final int colorGrade;
  final double angleDeg;
  final AlignmentGeometry iconAlignment;
  final Widget icon;

  Color colorFromGrade(int grade) {
  for (final entry in gradeColors.entries) {
    if (grade <= entry.key) return entry.value;
  }
  return gradeColors.values.last;
}


  @override
  Widget build(BuildContext context) {
    final color = colorFromGrade(colorGrade);
    if (targetSize <= 20) {
    return CustomPetal20(
      color: color,
      angle: angleDeg,
      icon: icon,
      iconAlignment: iconAlignment,
      size: 90,
    );
  } else if (targetSize <= 40) {
    return CustomPetal40(
      color: color,
      angle: angleDeg,
      icon: icon,
      iconAlignment: iconAlignment,
      size: 100,
    );
  } else if (targetSize <= 60) {
    return CustomPetal60(
      color: color,
      angle: angleDeg,
      icon: icon,
      iconAlignment: iconAlignment,
      size: 110,
    );
  } else if (targetSize <= 80) {
    return CustomPetal80(
      color: color,
      angle: angleDeg,
      icon: icon,
      iconAlignment: iconAlignment,
      size: 120,
    );
  } else {
    return CustomPetal100(
      color: color,
      angle: angleDeg,
      icon: icon,
      iconAlignment: iconAlignment,
      size: 140,
    );
  }
  }
}
