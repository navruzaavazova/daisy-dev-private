import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

extension BuildContextEx on BuildContext {
  DaisyThemeExtension get themes =>
      Theme.of(this).extension<DaisyThemeExtension>() ?? greenThemeExtension;


  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
      showFailureSnackBar(
    Failure failure, {
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
  }) {
    final colors = themes.colors;
    return ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        backgroundColor: colors.textColors.textRed400,
        behavior: SnackBarBehavior.floating,
        duration: duration,
        content: Text(
          failure.toUserMessage(),
          style: TextStyle(color: colors.textColors.textWhite),
        ),
        action: action,
      ),
    );
  }
}
