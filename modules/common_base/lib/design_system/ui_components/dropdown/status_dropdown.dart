import 'package:flutter/material.dart';
import 'package:common_base/common_base.dart';

class StatusDropdown extends StatelessWidget {

  const StatusDropdown({
    required this.onChanged,
    this.value,
    super.key,
  });
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.commonLocale;

    return DropdownButtonFormField<String>(
      style: textStyle.body.rBody14,
      dropdownColor: color.button.bgPrimary,
      iconEnabledColor: color.button.bgSecondary,
      decoration: InputDecoration(
        fillColor: color.button.bgPrimary,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: color.textColors.textWhite.withValues(alpha: 0.7),
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: color.textColors.textWhite.withValues(alpha: 0.5),
            width: 2,
          ),
        ),
      ),
      value: value ?? "in_progress",
      items: [
        DropdownMenuItem(
          value: "not_completed",
          child: Text(locale.notCompleted),
        ),
        DropdownMenuItem(
          value: "in_progress",
          child: Text(locale.inProgress),
        ),
        DropdownMenuItem(
          value: "completed",
          child: Text(locale.completed),
        ),
      ],
      onChanged: onChanged,
    );
  }
}
