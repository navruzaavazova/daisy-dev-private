import 'package:common_base/common_base.dart';
import 'package:common_base/design_system/themes/green/green_petal_colors.dart';

final greenThemeExtension = DaisyThemeExtension(
  colors: AppThemeColors(
    inputField: GreenInputFieldColors(),
    button: GreenButtonColors(),
    bgColors: GreenBgColors(),
    textColors: GreenTextColors(), petalColors: GreenPetalColors(),
  ),
  textStyles: const AppThemeTextStyles(
    heading: GreenThemeHeadingTextStyles(),
    body: GreenThemeBodyTextStyles(),
  ),
);
