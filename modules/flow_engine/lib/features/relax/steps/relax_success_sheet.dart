import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flutter/material.dart';

/// Shown on `FlowComplete` for the relax flow — the counterpart of
/// [TaskSuccessSheet]. Registered via `CategoryRegistry` in
/// `flow_engine_bootstrap.dart`.
class RelaxSuccessSheet extends StatelessWidget {
  const RelaxSuccessSheet({required this.data, super.key});

  final RelaxData data;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    return Padding(
      padding: EdgeInsets.only(
        left: 24.w,
        right: 24.w,
        top: 32.h,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 32.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 17.5.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SuccessCheck(size: 75),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              //TODO (rahim): localize this string
              text: 'Your activity has Successfully been added!\n\n',
              style: textStyle.heading.cDRHead24.copyWith(
                color: colors.textColors.textGrey900,
              ),
              children: [
                TextSpan(
                  //TODO (rahim): localize this string
                  text: 'Your activity "${data.title}" has been created.',
                  style: textStyle.body.sfRBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              ],
            ),
          ),
          PrimarySolidButton(
            onPressed: () => Navigator.of(context).pop(),
            //TODO (rahim): localize this string
            label: 'Go to Relax',
          ),
        ],
      ),
    );
  }
}
