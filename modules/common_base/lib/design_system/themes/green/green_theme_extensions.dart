import 'package:common_base/common_base.dart';

final greenThemeExtension = DaisyThemeExtension(
  colors: AppThemeColors(
    inputField: GreenInputFieldColors(),
    button: GreenButtonColors(),
  ),
  textStyles: const AppThemeTextStyles(
    heading: GreenThemeHeadingTextStyles(),
    body: GreenThemeBodyTextStyles(),
  ),
);
