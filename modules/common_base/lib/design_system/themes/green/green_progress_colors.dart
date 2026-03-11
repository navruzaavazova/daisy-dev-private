import 'dart:ui';

import 'package:common_base/common_base.dart';

class GreenProgressColors extends ProgressColors {
  @override
  Color get highColor => DaisyThemeColors.darkPastelGreen100;


  @override
  Color get lowColor => DaisyThemeColors.cadmiumGreenBg;

  @override
  Color get mediumColor => DaisyThemeColors.pantoneGreen200;

  @override
  Color get darkIndicatorColor => DaisyThemeColors.warmBlack20;

  @override
  Color get liteIndicatorColor => DaisyThemeColors.dartmouthGreen300;


  @override
  Color get lineGrey400 => DaisyThemeColors.grey400;
}
