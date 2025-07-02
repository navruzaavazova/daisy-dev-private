import 'dart:math' as math;
import 'package:common_base/common_base.dart';

import 'package:flutter/widgets.dart';
import 'package:main/main.dart';

class DaisyFlower extends StatefulWidget {
  const DaisyFlower({
    super.key,
  });

  @override
  State<DaisyFlower> createState() => _DaisyFlowerState();
}

class _DaisyFlowerState extends State<DaisyFlower> {
  final double petalSizeMax = 130;
  final double gap = -10;

  double R(double pS, double gap) {
    final double d = pS + gap;
    return d / (2 * math.sin(math.pi / 5));
  }

  @override
  Widget build(BuildContext context) {
    final assets = Assets.icons;
    return Center(
      child: SizedBox(
        width: 2 * R(petalSizeMax, gap) + petalSizeMax,
        height: 2 * R(petalSizeMax, gap) + petalSizeMax,
        child: Stack(
          alignment: Alignment.center,
          children: [
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 50,
              angle: 90 + 180,
              gap: -10,
              icon: assets.workIcon.svg(),
              targetSize: 100,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 50,
              angle: 162 + 180,
              gap: -15,
              icon: assets.healthIcon.svg(),
              targetSize: 81,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 50,
              angle: 234 + 180,
              gap: -25,
              icon: assets.homeIcon.svg(),
              targetSize: 60,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 50,
              angle: 306 + 180,
              gap: -33,
              icon: assets.moneyIcon.svg(),
              targetSize: 40,
            ),
            DaisyPetal(
              petalSizeMax: petalSizeMax,
              petalColor: 50,
              angle: 18 + 180,
              gap: -43,
              icon: assets.restIcon.svg(),
              targetSize: 20,
            ),
          ],
        ),
      ),
    );
  }
}
