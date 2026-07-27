import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

/// Priority picker for the tasks flow. Three colour-coded option cards
/// (low → high, traffic-light palette) matching the app's card language;
/// tapping one submits it. The step is optional, so a subtle Skip trails below.
class PriorityStepWidget extends StatelessWidget {
  const PriorityStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          ctx.config.question,
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody26.copyWith(
            fontSize: 22.sp,
            color: color.textColors.textBrand900,
          ),
        ),
        SizedBox(height: 24.h),
        for (final p in TaskPriority.values) ...[
          _PriorityOption(
            priority: p,
            onTap: () => ctx.onSubmit(p, source: InputSource.keyboard),
          ),
          SizedBox(height: 12.h),
        ],
        if (ctx.onSkip != null)
          Center(
            child: TextButton(
              onPressed: ctx.onSkip,
              child: Text(
                'Skip',
                style: textStyle.body.sfRBody14.copyWith(
                  color: color.textColors.textGrey700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PriorityOption extends StatelessWidget {
  const _PriorityOption({required this.priority, required this.onTap});

  final TaskPriority priority;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final radius = BorderRadius.circular(16.r);

    final accent = switch (priority) {
      TaskPriority.low => colors.textColors.textBrand700,
      TaskPriority.medium => colors.containerColors.yellowHealth,
      TaskPriority.high => colors.textColors.textRed400,
    };
    final label = switch (priority) {
      TaskPriority.low => 'Low',
      TaskPriority.medium => 'Medium',
      TaskPriority.high => 'High',
    };
    final hint = switch (priority) {
      TaskPriority.low => 'No rush',
      TaskPriority.medium => 'Soon',
      TaskPriority.high => 'Needs attention',
    };

    return Material(
      color: colors.bgColors.bgWhite,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: colors.containerColors.strokeSoftBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 34.r,
                height: 34.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(Icons.flag_rounded, size: 18.r, color: accent),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: textStyle.body.mBody14.copyWith(
                        color: colors.textColors.textStaticBlack,
                      ),
                    ),
                    Text(
                      hint,
                      style: textStyle.body.rBody12.copyWith(
                        color: colors.textColors.textGrey700,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20.r,
                color: colors.textColors.textGrey500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
