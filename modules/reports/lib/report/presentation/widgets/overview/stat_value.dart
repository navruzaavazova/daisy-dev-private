import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Пара «крупное число + мелкая единица», выровненная по центру числа.
///
/// Значение плиток обзора по умолчанию, но живёт отдельно: из нескольких таких
/// пар собираются составные величины («1 hr 34 min»), и та же пара нужна в
/// карточке здоровья.
class StatValue extends StatelessWidget {
  const StatValue({
    super.key,
    required this.value,
    this.unit,
    this.valueStyle,
    this.unitStyle,
  });

  final String value;
  final String? unit;
  final TextStyle? valueStyle;
  final TextStyle? unitStyle;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles.body;

    final resolvedValueStyle = valueStyle ?? textStyles.cDMBody30;
    final resolvedUnitStyle = unitStyle ??
        textStyles.cDRBody20.copyWith(
          color: colors.textColors.textSoft400,
        );

    return Row(
      // По центру, а не по базовой линии: на базовой приписка прилипает к
      // нижнему краю цифр и выглядит проваленной.
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, style: resolvedValueStyle, maxLines: 1),
          ),
        ),
        if (unit != null) ...[
          SizedBox(width: 4.w),
          Flexible(
            child: Text(
              unit!,
              style: resolvedUnitStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}
