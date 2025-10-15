import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class OverlapAvatar extends StatelessWidget {
  const OverlapAvatar({super.key,});

  @override
  Widget build(BuildContext context) {
    const double bigRadius = 15;
    const double smallRadius = 10;
    const double overlap = -6;
    final icon = Assets.icons;
    return SizedBox(
      width: bigRadius * 2 + (bigRadius - overlap),
      height: bigRadius * 2,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: bigRadius - overlap,
            top: (bigRadius - smallRadius).toDouble(),
            child: Opacity(
              opacity: 0.65,
              child: CircleAvatar(
                radius: smallRadius,
                child: icon.mainIcon.svg(),
              ),
            ),
          ),
          CircleAvatar(
            radius: bigRadius,
            child: icon.mainIcon.svg(),
          ),
        ],
      ),
    );
  }
}
