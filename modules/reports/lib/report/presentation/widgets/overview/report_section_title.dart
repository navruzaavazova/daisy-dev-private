import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Заголовок секции отчёта: иконка категории и её название.
class ReportSectionTitle extends StatelessWidget {
  const ReportSectionTitle({
    super.key,
    required this.image,
    required this.title,
  });

  final AssetGenImage image;
  final String title;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;

    return Row(
      children: [
        image.image(width: 30.w, height: 30.w),
        SizedBox(width: 10.w),
        Text(
          title,
          style: textStyle.heading.cDSBHead30
        ),
      ],
    );
  }
}
