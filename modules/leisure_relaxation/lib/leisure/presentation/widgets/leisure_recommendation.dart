import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:ai_assistant/ai_assistant.dart';

class LeisureRecommendation extends StatefulWidget {
  const LeisureRecommendation({super.key});

  @override
  State<LeisureRecommendation> createState() => _LeisureRecommendationState();
}

class _LeisureRecommendationState extends State<LeisureRecommendation> {
  List<InsightsModel> _insights = [];

  @override
  void initState() {
    super.initState();
    context.read<AiInsightsBloc>().add(
          FetchAiInsightsEvent(
            category: 4,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return CommonContainer(
      width: 158.w,
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.pantoneBgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 13.w,
          vertical: 16.h,
        ),
        child: BlocBuilder<AiInsightsBloc, AiInsightsState>(
            builder: (context, state) {
          if (state.status.isError) {
            return Text(
              'No AI Insights now',
              style: textStyle.body.rBody12,
            );
          } else if (state.status.isSuccess) {
            final insights = state.data?.insights;
            final hasInsights = insights != null && insights.isNotEmpty;

            _insights = hasInsights
                ? insights
                : [
                    InsightsModel(
                      highlight: 'Please add activity, event to see tips',
                    ),
                  ];
            return Text(
              _insights.first.recommendation ?? "No AI Insights now",
              style: textStyle.body.rBody12,
            );
          }
          return Text(
            'It seems like you spend a lot of time in front of the screen... Do you want to balance it out?',
            style: textStyle.body.rBody12,
          );
        }),
      ),
    );
  }
}
