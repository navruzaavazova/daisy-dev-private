import 'dart:ui';

import 'package:common_base/common_base.dart';

class GreenContainerColors extends ContainerColors {
  @override
  Color get bgColor => DaisyThemeColors.warmBlack20;

  @override
  Color get greenBorderColor => DaisyThemeColors.darkPastelGreen100;

  @override
  Color get pastelBgColor => DaisyThemeColors.darkPastelGreen100;

  @override
  Color get pantoneBgColor => DaisyThemeColors.pantone80;

  @override
  List<Color> get bgGradient => DaisyThemeGradientsColors.calendarColorGradient;

}
