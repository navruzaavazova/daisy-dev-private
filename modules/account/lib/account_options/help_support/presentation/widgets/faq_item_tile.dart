import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Раскрывающаяся карточка одного вопроса FAQ.
class FaqItemTile extends StatelessWidget {
  const FaqItemTile({
    super.key,
    required this.question,
    required this.answer,
    required this.isExpanded,
    required this.onTap,
  });

  final String question;
  final String answer;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        width: double.infinity,
        borderRadius: 20.r,
        borderColor: color.button.bgSecondary,
        bgColor: color.button.bgSub300,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 15.w,
            vertical: 15.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: textStyle.body.cDMBody16,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 200),
                    turns: isExpanded ? 0.5 : 0,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 24.r,
                      color: color.textColors.textGray600,
                    ),
                  ),
                ],
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 200),
                crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                firstChild: SizedBox(width: double.infinity),
                secondChild: Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Text(
                    answer,
                    style: textStyle.body.sfRBody14.copyWith(
                      color: color.textColors.textGray600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
