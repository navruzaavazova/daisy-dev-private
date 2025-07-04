import 'package:common_base/common_base.dart';
import 'package:common_base/design_system/themes/base/petal_colors.dart';

class AppThemeColors {
  const AppThemeColors({
    required this.bgColors,
    required this.inputField,
    required this.button,
    required this.textColors,
    required this.petalColors,
  });

  final InputFieldColors inputField;
  final ButtonColors button;
  final BgColors bgColors;
  final TextColors textColors;
  final PetalColors petalColors;
}
