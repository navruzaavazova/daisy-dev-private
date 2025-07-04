import 'dart:ui';

import 'package:common_base/design_system/design_system.dart';
import 'package:common_base/design_system/themes/base/petal_colors.dart';

class GreenPetalColors extends PetalColors {
  @override
  Color get petal100 => DaisyThemeColors.darkPastelGreen100;

  @override
  Color get petal20 => DaisyThemeColors.warmBlack20;

  @override
  Color get petal40 => DaisyThemeColors.castletonGreen40;

  @override
  Color get petal60 => DaisyThemeColors.cadmiumGreen60;

  @override
  Color get petal80 => DaisyThemeColors.pantone80;

  @override
  Map<int, Color> get gradeColors => {
    20: DaisyThemeColors.warmBlack20,

    40: DaisyThemeColors.castletonGreen40,

    60: DaisyThemeColors.cadmiumGreen60,

    80: DaisyThemeColors.pantone80,
    
    100: DaisyThemeColors.darkPastelGreen100,

  };
}
