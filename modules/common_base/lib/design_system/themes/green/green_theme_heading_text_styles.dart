import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GreenThemeHeadingTextStyles extends DaisyThemeHeadingTextStyles {
  const GreenThemeHeadingTextStyles();

  final String poppins = FontFamily.poppins;
  final String sfPro = FontFamily.sFPro;
  final String outfit = FontFamily.outfit;
  final String clashDisplay = FontFamily.clashDisplay;

  @override
  TextStyle get sbHead16 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: sfPro,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get sbHead20 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: sfPro,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get sbHead40 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: sfPro,
        fontSize: 40.sp,
        fontWeight: FontWeight.w600,
      );

  @override
  TextStyle get pLHead24 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: poppins,
        fontSize: 24.sp,
        fontWeight: FontWeight.w300,
      );

  @override
  TextStyle get pLHead26 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: poppins,
        fontSize: 26.sp,
        fontWeight: FontWeight.w300,
      );

  @override
  TextStyle get pLHead56 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: poppins,
        fontSize: 56.sp,
        fontWeight: FontWeight.w300,
      );
  @override
  TextStyle get pMHead20 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: poppins,
        fontSize: 20.sp,
        fontWeight: FontWeight.w500,
      );

  @override
  TextStyle get pMHead56 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: poppins,
        fontSize: 56.sp,
        fontWeight: FontWeight.w500,
      );

  @override
  TextStyle get sfBHead48 => TextStyle(
        color: DaisyThemeColors.black,
        fontFamily: sfPro,
        fontSize: 48.sp,
        fontWeight: FontWeight.w700,
      );

  @override
  TextStyle get cDLHead48 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 48.sp,
        fontWeight: FontWeight.w300,
        fontFamily: clashDisplay,
      );

  @override
  TextStyle get cDRHead24 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 24.sp,
        fontWeight: FontWeight.w400,
        fontFamily: clashDisplay,
      );

  @override
  TextStyle get cDSBHead48 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 48.sp,
        fontWeight: FontWeight.w700,
        fontFamily: clashDisplay,
      );

  @override
  TextStyle get cDSMHead30 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 30.sp,
        fontWeight: FontWeight.w500,
        fontFamily: clashDisplay,
      );

  @override
  TextStyle get cDMHead24 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
        fontFamily: clashDisplay,
      );

        @override
        TextStyle get cDRHead36 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 36.sp,
        fontWeight: FontWeight.w400,
        fontFamily: clashDisplay,
      );

        @override
        TextStyle get cDSBHead36 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 36.sp,
        fontWeight: FontWeight.w600,
        fontFamily: clashDisplay,
      );

        @override
        TextStyle get cDMHead64 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 64.sp,
        fontWeight: FontWeight.w500,
        fontFamily: clashDisplay,
      );

        @override
        TextStyle get cDSBHead30 => TextStyle(
        color: DaisyThemeColors.black,
        fontSize: 30.sp,
        fontWeight: FontWeight.w600,
        fontFamily: clashDisplay,
      );
}
