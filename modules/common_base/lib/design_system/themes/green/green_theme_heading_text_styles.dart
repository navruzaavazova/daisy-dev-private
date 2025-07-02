import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GreenThemeHeadingTextStyles extends DaisyThemeHeadingTextStyles {
  const GreenThemeHeadingTextStyles();
  @override
  TextStyle get sbHead16 => TextStyle(
        color: DaisyThemeColors.white,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get sbHead20 => TextStyle(
        color: DaisyThemeColors.white,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get sbHead40 => TextStyle(
        color: DaisyThemeColors.white,
        fontSize: 40.sp,
        fontWeight: FontWeight.w600,
      );
}
