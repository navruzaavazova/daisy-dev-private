import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

extension BuildContextEx on BuildContext {
  DaisyThemeExtension get themes =>
      Theme.of(this).extension<DaisyThemeExtension>() ?? greenThemeExtension;
}

