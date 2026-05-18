import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GreenInputFieldColors extends InputFieldColors {
  @override
  Color get bgActive => DaisyThemeColors.bgSoft200;

  @override
  Color get greenBorder => DaisyThemeColors.strokeSoft200;

  @override
  Color get greyBorder => DaisyThemeColors.greyScale300;

  @override
  Color get inputError => DaisyThemeColors.primary50;

  @override
  Color get activeColor => DaisyThemeColors.strong950;

  @override
  Color get hintTextColor => DaisyThemeColors.soft400;

  @override
  Color get cursorColor => DaisyThemeColors.strong950;

  @override
  Color get borderError => DaisyThemeColors.primary400;
}
