import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SignUpTextForm extends StatelessWidget {
  const SignUpTextForm({
    super.key,
    required this.controllerList,
  });
  final List<TextEditingController> controllerList;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: context.responsive(
          24,
        ),
      ),
      child: Column(
        spacing: context.responsive(24),
        children: [
          CustomInputField(
            hintText: 'Name',
            controller: controllerList[0],
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
          ),
          CustomInputField(
            hintText: 'email@domain.com',
            controller: controllerList[1],
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
          ),
          CustomInputField(
            hintText: 'Password',
            controller: controllerList[2],
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
            obscureToggleEnabled: true,
          ),
          CustomInputField(
            hintText: 'Confirm password',
            controller: controllerList[3],
            hintTextStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textHintOldSilver,
            ),
            textStyle: textStyle.body.rBody14.copyWith(
              color: color.textColors.textWarmBlack,
            ),
            borderRadius: context.responsive(28),
            height: context.responsive(40),
            obscureToggleEnabled: true,
          ),
        ],
      ),
    );
  }
}
