import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GreenInputFieldColors extends InputFieldColors {
  @override
  Color get bgActive => DaisyThemeColors.white;

  @override
  Color get greenBorder =>
      DaisyThemeColors.darkPastelGreen100.withValues(alpha: 0.07);

  @override
  Color get greyBorder => DaisyThemeColors.greyScale300;

  @override
  Color get inputError => DaisyThemeColors.fireOral;

  @override
  Color get activeColor => DaisyThemeColors.warmBlack20;

  @override
  Color get hintTextColor => DaisyThemeColors.oldSilver;

  @override
  Color get cursorColor => DaisyThemeColors.warmBlack20;
}
