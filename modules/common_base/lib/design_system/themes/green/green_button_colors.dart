import 'dart:ui';

import 'package:common_base/common_base.dart';

class GreenButtonColors extends ButtonColors {
  @override
  Color get bgPrimary => DaisyThemeColors.darkPastelGreen100;

  @override
  Color get bgSecondary => DaisyThemeColors.white;

  @override
  Color get overlay => DaisyThemeColors.greyScale300;

  @override
  Color get greenBorder =>
      DaisyThemeColors.darkPastelGreen100.withValues(alpha: 0.07);

  @override
  Color get bgDark200 => DaisyThemeColors.dark200;

  @override
  Color get brandMain => DaisyThemeColors.brandMain;

  @override
  Color get bgGrey200 => DaisyThemeColors.grey200;
}
