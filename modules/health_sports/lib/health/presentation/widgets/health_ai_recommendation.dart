import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthAiRecommendation extends StatefulWidget {
  const HealthAiRecommendation({super.key});

  @override
  State<HealthAiRecommendation> createState() => _HealthAiRecommendationState();
}

class _HealthAiRecommendationState extends State<HealthAiRecommendation> {
  List<InsightsModel> _insights = [];

  @override
  void initState() {
    super.initState();
    context.read<AiInsightsBloc>().add(
          FetchAiInsightsEvent(category: 2),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.healthLocale;
    return CommonContainer(
      width: 158.w,
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(
        alpha: 0.7,
      ),
      bgColor: color.containerColors.pantoneBgColor,
      child: Padding(
        padding: EdgeInsets.only(
          top: 17.h,
          left: 13.w,
          right: 13.w,
          bottom: 20.h,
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
              'Today you were active for 96 minutes - that\'s more than in the previous 3 days! Great progress!',
              style: textStyle.body.rBody12,
            );
          },
        ),
      ),
    );
  }
}
