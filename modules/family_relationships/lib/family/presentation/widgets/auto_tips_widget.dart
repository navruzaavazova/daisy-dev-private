import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class AutoTipsWidget extends StatefulWidget {
  const AutoTipsWidget({super.key});

  @override
  State<AutoTipsWidget> createState() => _AutoTipsWidgetState();
}

class _AutoTipsWidgetState extends State<AutoTipsWidget> {
  late final PageController _controller;
  int _page = 0;
  Timer? _timer;

  List<InsightsModel> _insights = [];

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    context.read<AiInsightsBloc>().add(
          FetchAiInsightsEvent(category: 3),
        );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer?.cancel(); // перезапускаем на случай обновления данных
    if (_insights.length <= 1) return; // нет смысла крутить одну страницу

    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_controller.hasClients && _insights.isNotEmpty) {
        final next = (_page + 1) % _insights.length;
        _controller.animateToPage(
          next,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 12.h,
      ),
      child: BlocBuilder<AiInsightsBloc, AiInsightsState>(
        builder: (context, state) {
          if (state.status.isError) {
            return Center(
              child: Text(
                'Error loading tips',
                style: textStyle.body.rBody14,
              ),
            );
          }

          if (state.status.isSuccess) {
            final insights = state.data?.insights;
            final hasInsights = insights != null && insights.isNotEmpty;

            _insights = hasInsights
                ? insights
                : [
                    InsightsModel(
                      highlight: 'Please add activity, event to see tips',
                    ),
                  ];

            WidgetsBinding.instance
                .addPostFrameCallback((_) => _startAutoScroll());

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    asset.leftIcon.svg(),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: color.button.bgPrimary.withValues(alpha: 0.7),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                        color: color.button.bgPrimary.withValues(alpha: 0.4),
                      ),
                      child: Text(
                        "${_page + 1} / ${_insights.length}",
                        style: textStyle.body.rBody9.copyWith(
                          color: color.textColors.textDarkPastelGreen,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 90.h,
                  child: PageView.builder(
                    controller: _controller,
                    onPageChanged: (v) => setState(() => _page = v),
                    itemCount: _insights.length,
                    itemBuilder: (context, i) => Padding(
                      padding: EdgeInsets.only(left: 2.w, top: 10.h),
                      child: Text(
                        _insights[i].highlight ??
                            'Please add activity, event to see tips',
                        style: textStyle.body.rBody12.copyWith(height: 1),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _insights.length,
                    (i) => Padding(
                      padding: EdgeInsets.only(right: 4.w),
                      child: SizedBox(
                        width: 3.w,
                        height: 17.h,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: i == _page
                                ? color.button.bgSecondary
                                : color.button.bgSecondary
                                    .withValues(alpha: 0.3),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          return Center(
            child: CircularProgressIndicator(
              color: color.button.bgSecondary,
            ),
          );
        },
      ),
    );
  }
}
