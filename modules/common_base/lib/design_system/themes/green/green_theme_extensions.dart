import 'package:common_base/common_base.dart';

final greenThemeExtension = DaisyThemeExtension(
  colors: AppThemeColors(
    inputField: GreenInputFieldColors(),
    button: GreenButtonColors(),
    bgColors: GreenBgColors(),
    textColors: GreenTextColors(),
  ),
  textStyles: const AppThemeTextStyles(
    heading: GreenThemeHeadingTextStyles(),
    body: GreenThemeBodyTextStyles(),
  ),
);
