import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Пара плиток в строку: обе одной ширины и одной высоты.
///
/// Высота задаётся здесь, а не внутри карточки, потому что «одинаковость»
/// — свойство ряда, а не отдельной плитки.
class OverviewStatRow extends StatelessWidget {
  const OverviewStatRow({
    super.key,
    required this.left,
    required this.right,
    this.height,
  });

  final Widget left;
  final Widget right;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // Совпадает с собственной высотой [WorkCard]: иначе ряд молча ужимал бы
      // карточки под себя.
      height: height ?? 183.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          SizedBox(width: 12.w),
          Expanded(child: right),
        ],
      ),
    );
  }
}
