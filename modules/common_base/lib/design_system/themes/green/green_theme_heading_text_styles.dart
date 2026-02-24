import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GreenThemeHeadingTextStyles extends DaisyThemeHeadingTextStyles {
  const GreenThemeHeadingTextStyles();
  @override
  TextStyle get sbHead16 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get sbHead20 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get sbHead40 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 40.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get pLHead24 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 24.sp,
        fontWeight: FontWeight.w300,
      );

  @override
  TextStyle get pLHead26 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 26.sp,
        fontWeight: FontWeight.w300,
      );

  @override
  TextStyle get pLHead56 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 56.sp,
        fontWeight: FontWeight.w300,
      );
  @override
  TextStyle get pMHead20 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      );

  @override
  TextStyle get pMHead56 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 56.sp,
        fontWeight: FontWeight.w500,
      );

  @override
  TextStyle get sfBHead48 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 48.sp,
        fontWeight: FontWeight.w700,
      );
}
