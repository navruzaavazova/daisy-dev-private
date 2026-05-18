import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Themed checkmark icon for success states (sign-in welcome alert, flow
/// completion sheets, etc.). Wraps `Assets.icons.icCheckmark` so call sites
/// don't re-hardcode the width/height pair.
class SuccessCheck extends StatelessWidget {
  const SuccessCheck({super.key, this.size = 65});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Assets.icons.icCheckmark.svg(
      width: size.w,
      height: size.h,
    );
  }
}
