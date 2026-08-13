import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Крупная цифра секции — «56 % Relaxed», «26 %».
class OverviewHeadlineValue extends StatelessWidget {
  const OverviewHeadlineValue({
    super.key,
    required this.value,
    this.unit = '%',
    this.caption,
  });

  final String value;
  final String unit;

  /// Подпись справа от числа; без неё остаётся голый процент.
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    // FittedBox — потому что процент бывает трёхзначным: «158 % Relaxed» в
    // ширину экрана уже не помещается, а обрезать подпись здесь нечем.
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            value,
            style: textStyle.body.sfRBody32.copyWith(
              fontSize: 60.sp,
            ),
          ),
          Text(
            unit,
            style: textStyle.body.cDRBody24.copyWith(
              fontSize: 30.sp,
              color: color.textColors.textBrand900,
            ),
          ),
          if (caption != null) ...[
            SizedBox(width: 8.w),
            Text(
              caption!,
              style: textStyle.body.cDRBody24.copyWith(
                fontSize: 30.sp,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
