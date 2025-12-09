import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart'; // если enum тут лежит
import 'package:common_base/common_base.dart';

class HealthUnitDropdown extends StatelessWidget {
  const HealthUnitDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final HealthUnit value;
  final ValueChanged<HealthUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

   final units = HealthUnit.values.toList();


    return DropdownButtonFormField<HealthUnit>(
      value: value,
      decoration: InputDecoration(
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
      dropdownColor: color.button.bgPrimary,
      style: textStyle.body.rBody14.copyWith(
        color: color.textColors.textWhite,
      ),
      iconEnabledColor: color.button.bgSecondary,
      items: units.map((unit) {
        return DropdownMenuItem(
          value: unit,
          child: Text(unit.nameString),
        );
      }).toList(),
      onChanged: (newValue) {
        if (newValue != null) {
          onChanged(newValue);
        }
      },
    );
  }
}
