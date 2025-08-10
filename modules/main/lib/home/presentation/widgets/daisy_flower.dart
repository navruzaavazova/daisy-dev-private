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
  });

  final Function()? navigateToWork;
  final Function()? navigateToFamily;
  final Function()? navigateToMoney;
  final Function()? navigateToHealth;
  final Function()? navigateToLeisure;

  static double petalSizeMax = 125.w;
  static double iconSize = 27;

  static double gap = -5;

  static double hitBoxSize = 110.w;

  static double R(double pS, double gap) =>
      (pS + gap) / (2 * math.sin(math.pi / 5));

  double get _center => R(petalSizeMax, gap) + petalSizeMax / 2;

  static const List<double> _petalAngles = [
    271, // верх
    345, // верх-право
    54, // низ-право
    126, // низ-лево
    198, // верх-лево
  ];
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
      _PetalSpec(color: 89, angle: 270, onTap: navigateToWork),
      _PetalSpec(color: 68, angle: 342, onTap: navigateToHealth),
      _PetalSpec(color: 44, angle: 54, onTap: navigateToFamily),
      _PetalSpec(color: 25, angle: 126, onTap: navigateToMoney),
      _PetalSpec(color: 12, angle: 198, onTap: navigateToLeisure),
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
                targetSize: 100,
              ),
            for (int i = 0; i < 5; i++)
              _buildPentagonIcon(
                angleDeg: iconAngles[i],
                radius: i == 1 ? iconRadius * 0.69 : i == 0? iconRadius * 0.71: iconRadius * 0.74,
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
        behavior:
            HitTestBehavior.translucent,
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
  final double angle;
  final VoidCallback? onTap;
  const _PetalSpec({required this.color, required this.angle, this.onTap});
}
