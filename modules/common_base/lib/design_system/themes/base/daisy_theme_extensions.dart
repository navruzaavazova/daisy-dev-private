import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DaisyThemeExtension extends ThemeExtension<DaisyThemeExtension> {

  const DaisyThemeExtension({
    required this.colors,
    required this.textStyles,
  });

  final AppThemeColors colors;
  final AppThemeTextStyles textStyles;

  @override
  ThemeExtension<DaisyThemeExtension> copyWith({
    AppThemeColors? colors,
    AppThemeTextStyles? textStyles,
  }) =>
      DaisyThemeExtension(
        colors: colors ?? this.colors,
        textStyles: textStyles ?? this.textStyles,

      );

  @override
  ThemeExtension<DaisyThemeExtension> lerp(
    covariant ThemeExtension<DaisyThemeExtension>? other,
    double t,
  ) {
    if (other is! DaisyThemeExtension) return this;
    return DaisyThemeExtension(
      colors: colors,
      textStyles: textStyles,
    );
  }
}
