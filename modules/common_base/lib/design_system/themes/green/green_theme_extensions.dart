import 'package:common_base/common_base.dart';

final greenThemeExtension = DaisyThemeExtension(
  colors: AppThemeColors(
    inputField: GreenInputFieldColors(),
    button: GreenButtonColors(),
    bgColors: GreenBgColors(),
    textColors: GreenTextColors(),
    switcherColors: GreenSwitcherColors(),
    colorTransparent: GreenColorTransparent(),
    petalColors: GreenPetalColors(),
    dialogColors: GreenDialogColors(),
    containerColors: GreenContainerColors(),
    progressColors: GreenProgressColors(),
    chartColors: GreenChartColors(),
    daisyWareframeColors: GreenDaisyWareframeColors(),
  ),
  textStyles: const AppThemeTextStyles(
    heading: GreenThemeHeadingTextStyles(),
    body: GreenThemeBodyTextStyles(),
  ),
);
