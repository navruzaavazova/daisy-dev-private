import 'dart:ui';

import 'package:common_base/common_base.dart';

class GreenProgressColors extends ProgressColors {
  @override
  Color get highColor => DaisyThemeColors.darkPastelGreen100;


  @override
  Color get lowColor => DaisyThemeColors.cadmiumGreenBg;

  @override
  Color get mediumColor => DaisyThemeColors.pantoneGreen200;
}
