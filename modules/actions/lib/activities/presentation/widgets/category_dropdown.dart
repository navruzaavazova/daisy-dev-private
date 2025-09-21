import 'package:actions/actions.dart';
import 'package:flutter/material.dart';
import 'package:common_base/common_base.dart';

class CategoryDropdown extends StatelessWidget {

  const CategoryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });
  
  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.actionLocale;

    return DropdownButtonFormField<int>(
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
      value: value ?? 1,
      items: [
        DropdownMenuItem(value: 1, child: Text(locale.tasks)),
        DropdownMenuItem(value: 2, child: Text(locale.meetings)),
        DropdownMenuItem(value: 3, child: Text(locale.calls)),
        DropdownMenuItem(value: 4, child: Text(locale.projects)),
        DropdownMenuItem(value: 5, child: Text(locale.reports)),
        DropdownMenuItem(value: 6, child: Text(locale.study)),
      ],
      onChanged: onChanged,
    );
  }
}
