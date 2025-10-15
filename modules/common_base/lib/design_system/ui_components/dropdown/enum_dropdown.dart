import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class EnumDropdown<T extends Enum> extends StatefulWidget {
  const EnumDropdown({
    super.key,
    required this.value,
    required this.values,
    this.onChanged,
    this.labelBuilder,
  });

  final T value;
  final List<T> values;
  final ValueChanged<T?>? onChanged;
  final String Function(T)? labelBuilder;

  @override
  State<EnumDropdown<T>> createState() => _EnumDropdownState<T>();
}

class _EnumDropdownState<T extends Enum> extends State<EnumDropdown<T>> {
  late T currentValue;

  @override
  void initState() {
    super.initState();
    currentValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DropdownButtonFormField<T>(
      decoration: InputDecoration(
        fillColor: color.button.bgPrimary,
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: color.textColors.textWhite.withValues(
              alpha: 0.7,
            ),
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: color.textColors.textWhite.withValues(
              alpha: 0.5,
            ),
            width: 2,
          ),
        ),
      ),
      style: textStyle.body.rBody14,
      dropdownColor: color.button.bgPrimary,
      iconEnabledColor: color.button.bgSecondary,
      value: currentValue,
      items: widget.values.map((e) {
        final label = widget.labelBuilder?.call(e) ?? e.name;
        return DropdownMenuItem(value: e, child: Text(label));
      }).toList(),
      onChanged: (val) {
        if (val != null) {
          setState(() => currentValue = val);
          widget.onChanged?.call(val);
        }
      },
    );
  }
}
