import 'package:flutter/material.dart';
import 'package:common_base/common_base.dart';

class YesNotDropdown extends StatelessWidget {

  const YesNotDropdown({
    required this.onChanged,
    this.value,
    super.key,
  });
  final bool? value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return DropdownButtonFormField<bool>(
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
      value: value ?? false,
      items: [
        DropdownMenuItem(
          value: true,
          child: Text("Yes"),
        ),
        DropdownMenuItem(
          value: false,
          child: Text("No"),
        ),

      ],
      onChanged: onChanged,
    );
  }
}
