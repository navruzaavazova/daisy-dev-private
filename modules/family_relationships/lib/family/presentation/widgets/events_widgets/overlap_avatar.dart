import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class OverlapAvatar extends StatelessWidget {
  const OverlapAvatar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    const double bigRadius = 15;
    final icon = Assets.icons;
    return SizedBox(
      width: 35.w,
      height: 30.h,
      child: CircleAvatar(
        radius: bigRadius,
        child: icon.user.svg(),
      ),
    );
  }
}
