import 'package:common_base/common_base.dart';

class AppThemeColors {
  const AppThemeColors( {
    required this.bgColors,
    required this.inputField,
    required this.button,
    required this.textColors,
    required this.petalColors,
    required this.switcherColors,
    required this.colorTransparent,
    required this.dialogColors,
    required this.containerColors,
    required this.progressColors,
    required this.chartColors,
    required this.daisyWareframeColors,
  });

  final InputFieldColors inputField;
  final ButtonColors button;
  final BgColors bgColors;
  final TextColors textColors;
  final SwitcherColors switcherColors;
  final ColorTransparent colorTransparent;
  final PetalColors petalColors;
  final DialogColors dialogColors;
  final ContainerColors containerColors;
  final ProgressColors progressColors;
  final ChartColors chartColors;
  final DaisyWareframeColors daisyWareframeColors;
}
