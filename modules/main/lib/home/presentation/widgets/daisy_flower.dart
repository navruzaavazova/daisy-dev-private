import 'dart:math' as math;
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import 'package:main/main.dart';

class DaisyFlower extends StatelessWidget {
  const DaisyFlower({
    super.key,
    this.navigateToWork,
    this.navigateToFamily,
    this.navigateToMoney,
    this.navigateToHealth,
    this.navigateToLeisure,
    required this.familyColor,
    required this.familyPerc,
    required this.workColor,
    required this.workPerc,
    required this.moneyColor,
    required this.moneyPerc,
    required this.healthColor,
    required this.healthPerc,
    required this.leisureColor,
    required this.leisurePerc,
  });

  final Function()? navigateToWork;
  final Function()? navigateToFamily;
  final Function()? navigateToMoney;
  final Function()? navigateToHealth;
  final Function()? navigateToLeisure;

  final int workColor;
  final int familyColor;
  final int moneyColor;
  final int healthColor;
  final int leisureColor;

  final int workPerc;
  final int familyPerc;
  final int moneyPerc;
  final int healthPerc;
  final int leisurePerc;

  static double petalSizeMax = 125.w;
  static double iconSize = 27;

  static double gap = -5;

  static double hitBoxSize = 110.w;

  static double R(double pS, double gap) =>
      (pS + gap) / (2 * math.sin(math.pi / 5));

  double get _center => R(petalSizeMax, gap) + petalSizeMax / 2;

  static const List<double> iconAngles = [
    272.6, // top
    347, // top-right
    54, // bottom-right
    129, // bottom-left
    198, // top-left
  ];

  @override
  Widget build(BuildContext context) {
    final double radius = R(petalSizeMax, gap);

    final petals = <_PetalSpec>[
      _PetalSpec(
        color: workColor,
        percentage: workPerc,
        angle: 270,
        onTap: navigateToWork,
      ),
      _PetalSpec(
        color: healthColor,
        percentage: healthPerc,
        angle: 342,
        onTap: navigateToHealth,
      ),
      _PetalSpec(
        color: familyColor,
        percentage: familyPerc,
        angle: 54,
        onTap: navigateToFamily,
      ),
      _PetalSpec(
        color: moneyColor,
        percentage: moneyPerc,
        angle: 126,
        onTap: navigateToMoney,
      ),
      _PetalSpec(
        color: leisureColor,
        percentage: leisurePerc,
        angle: 198,
        onTap: navigateToLeisure,
      ),
    ];
    final assets = Assets.icons;
    final iconWidgets = [
      assets.workIcon.svg(width: 22.w, height: 19.h),
      assets.healthIcon.svg(width: 26.w, height: 22.4.h),
      assets.homeIcon.svg(width: 24.w, height: 22.h),
      assets.moneyIcon.svg(width: 26.w, height: 26.h),
      assets.restIcon.svg(width: 27.w, height: 27.h),
    ];

    final double iconRadius = R(petalSizeMax, gap);

    return Center(
      child: SizedBox(
        width: _center * 2,
        height: _center * 2,
        child: Stack(
          alignment: Alignment.center,
          children: [
            for (final p in petals)
              DaisyPetal(
                petalSizeMax: petalSizeMax,
                petalColor: p.color,
                angle: p.angle,
                targetSize: p.percentage,
              ),
            for (int i = 0; i < 5; i++)
              _buildPentagonIcon(
                angleDeg: iconAngles[i],
                radius: i == 1
                    ? iconRadius * 0.69
                    : i == 0
                        ? iconRadius * 0.71
                        : iconRadius * 0.74,
                center: _center,
                icon: iconWidgets[i],
              ),
            for (final p in petals)
              _buildPetalHitBox(
                angleDeg: p.angle,
                radius: radius,
                center: _center,
                size: hitBoxSize,
                onTap: p.onTap,
              ),
          ],
        ),
      ),
    );
  }

  /// Прозрачная зона поверх лепестка
  Widget _buildPetalHitBox({
    required double angleDeg,
    required double radius,
    required double center,
    required double size,
    required VoidCallback? onTap,
  }) {
    final angleRad = angleDeg * math.pi / 180.0;
    final dx = radius * math.cos(angleRad);
    final dy = radius * math.sin(angleRad);

    return Positioned(
      left: center + dx - size / 2,
      top: center + dy - size / 2,
      width: size,
      height: size,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onTap,
        child: const SizedBox.expand(),
      ),
    );
  }

  Widget _buildPentagonIcon({
    required double angleDeg,
    required double radius,
    required double center,
    required Widget icon,
  }) {
    final angleRad = angleDeg * math.pi / 180;
    final double dx = radius * math.cos(angleRad);
    final double dy = radius * math.sin(angleRad);

    return Positioned(
      left: center + dx - iconSize / 2,
      top: center + dy - iconSize / 2,
      child: icon,
    );
  }
}

class _PetalSpec {
  final int color;
  final int percentage;
  final double angle;
  final VoidCallback? onTap;
  const _PetalSpec({
    required this.color,
    required this.percentage,
    required this.angle,
    this.onTap,
  });
}
