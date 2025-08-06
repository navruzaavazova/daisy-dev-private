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
  static double gap = -5;
  static double iconSize = 25;

  double get _center => R(petalSizeMax, gap) + petalSizeMax / 2;
  static double R(double pS, double gap) =>
      (pS + gap) / (2 * math.sin(math.pi / 5));

  static const List<double> iconAngles = [
    270, // top
    345, // top-right
    54, // bottom-right
    129, // bottom-left
    198, // top-left
  ];

  @override
  Widget build(BuildContext context) {
    final assets = Assets.icons;
    final iconWidgets = [
      assets.workIcon.svg(width: 24, height: 24),
      assets.healthIcon.svg(width: iconSize, height: iconSize),
      assets.homeIcon.svg(width: iconSize, height: iconSize),
      assets.moneyIcon.svg(width: iconSize, height: iconSize),
      assets.restIcon.svg(width: 27, height: 27),
    ];
    final iconCallbacks = [
      navigateToWork,
      navigateToHealth,
      navigateToFamily,
      navigateToMoney,
      navigateToLeisure,
    ];
    final double iconRadius = R(petalSizeMax, gap);

    return Center(
      child: SizedBox(
        width: _center * 2,
        height: _center * 2,
        child: Stack(
          alignment: Alignment.center,
          children: [
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 89,
              angle: 270,
              targetSize: 100,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 68,
              angle: 342,
              targetSize: 100,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 44,
              angle: 54,
              targetSize: 100,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 25,
              angle: 126,
              targetSize: 100,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 12,
              angle: 198,
              targetSize: 100,
            ),
            for (int i = 0; i < 5; i++)
              _buildPentagonIcon(
                angleDeg: iconAngles[i],
                radius: i == 1 ? iconRadius * 0.72 : iconRadius * 0.74,
                center: _center,
                icon: GestureDetector(
                    onTap: iconCallbacks[i], child: iconWidgets[i]),
              ),
          ],
        ),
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
