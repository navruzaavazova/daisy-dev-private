import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Селектор темы обращения. Оформлен как остальные поля формы: скруглённая
/// карточка вместо подчёркнутого дропдауна из старого дизайна.
class SupportTopicDropdown extends StatelessWidget {
  const SupportTopicDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final SupportTopic value;
  final ValueChanged<SupportTopic> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return CommonContainer(
      width: double.infinity,
      height: 56.h,
      borderRadius: 16.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.button.bgSub300,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<SupportTopic>(
            value: value,
            isExpanded: true,
            borderRadius: BorderRadius.circular(16.r),
            dropdownColor: color.button.bgSub300,
            style: textStyle.body.sfRBody14,
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 24.r,
              color: color.textColors.textGray600,
            ),
            selectedItemBuilder: (_) => [
              for (final topic in SupportTopic.values)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    topic.label,
                    style: textStyle.body.sfRBody14,
                  ),
                ),
            ],
            items: [
              for (final topic in SupportTopic.values)
                DropdownMenuItem(
                  value: topic,
                  child: Text(
                    topic.label,
                    style: textStyle.body.sfRBody14.copyWith(
                      color: topic == value ? color.textColors.textBlack : color.textColors.textGray600,
                    ),
                  ),
                ),
            ],
            onChanged: (topic) {
              if (topic != null) onChanged(topic);
            },
          ),
        ),
      ),
    );
  }
}
