import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class HealthBg extends StatelessWidget {
  const HealthBg({super.key});

  @override
  Widget build(BuildContext context) {
    final image = Assets.images;

    return Column(
      children: [
        image.metabolicBg.image(
          fit: BoxFit.contain,
          width: double.infinity,
          height: 128.h,
        ),
        image.bgRightEllipse.image(
          fit: BoxFit.cover,
          width: double.infinity,
          height: 400.h,
        ),
      ],
    );
  }
}
