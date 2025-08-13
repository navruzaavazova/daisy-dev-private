import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ServerErrorDialog extends StatelessWidget {
  const ServerErrorDialog({
    super.key,
    required this.navigateToBack,
  });
  final VoidCallback navigateToBack;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return ErrorDialog(
      bgColor: color.dialogColors.bgColor,
      title: 'Server error',
      titleStyle: textStyle.body.sbBody14.copyWith(
        color: color.textColors.textWarmBlack,
      ),
      subtitle: 'Some trouble with server. Please try again later',
      subStyle: textStyle.body.rBody14.copyWith(
        color: color.textColors.textWarmBlack,
      ),
      buttonText: 'Ok',
      buttonBgColor: color.dialogColors.buttonBgColor,
      buttonFunc: navigateToBack,
    );
  }
}
