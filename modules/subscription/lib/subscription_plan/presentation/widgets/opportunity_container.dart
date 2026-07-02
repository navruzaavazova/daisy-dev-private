import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class OpportunityContainer extends StatelessWidget {
  const OpportunityContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16.h,
      children: [
        Text(
          locale.getDaisyPro,
          style: textStyle.heading.cDSBHead30,
        ),
        IconTextRow(
          text: locale.unlimitedAIAccess,
        ),
        IconTextRow(
          text: locale.detailedSolution,
        ),
        IconTextRow(
          text: locale.moreFeatures,
        ),
        IconTextRow(
          text: locale.personalizedLearningPlans,
        ),
        IconTextRow(
          text: locale.customerSupport,
        ),
      ],
    );
  }
}
