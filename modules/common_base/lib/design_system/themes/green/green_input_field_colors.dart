import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GreenInputFieldColors extends InputFieldColors{
  @override
  Color get bgActive => DaisyThemeColors.white;

  @override
  Color get greenBorder => DaisyThemeColors.darkPastelGreen100.withValues(alpha: 0.07);

  @override
  Color get greyBorder => DaisyThemeColors.greyScale600;

  @override
  Color get borderError => DaisyThemeColors.fireOral;

}
