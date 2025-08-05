import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class ProportionalBlocks extends StatelessWidget {
  final List<PercentSection> sections;
  final double height;
  final double width;
  const ProportionalBlocks({
    super.key,
    required this.sections,
    this.height = 180,
    this.width = 172,
  });

  @override
  Widget build(BuildContext context) {
    final int total = sections.fold(0, (sum, e) => sum + e.percent);

    final List<double> sectionHeights =
        sections.map((e) => height * (e.percent / total)).toList();

    List<double> tops = [];
    double sum = 0;
    for (int i = 0; i < sectionHeights.length; i++) {
      tops.add(sum);
      if (i < sectionHeights.length - 1) {
        sum += sectionHeights[i];
      }
    }
    final textStyle = context.themes.textStyles;

    return Stack(
      children: [
        for (int i = 0; i < sections.length; i++)
          Positioned(
            left: 0,
            right: 0,
            top: tops[i],
            child: Container(
              height: height - tops[i],
              width: double.infinity,
              decoration: BoxDecoration(
                color: sections[i].color,
                borderRadius: BorderRadius.circular(
                  14.r,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 10.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: Text(
                        '${sections[i].label}:',
                        style: textStyle.body.sbBody14,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${sections[i].percent}',
                            style: textStyle.body.sbBody20,
                          ),
                          WidgetSpan(
                            alignment: PlaceholderAlignment.top,
                            child: Transform.translate(
                              offset: const Offset(0, -4),
                              child: Text(
                                '%',
                                style: textStyle
                                    .body.sbBody9.copyWith(fontSize: 11),
                              ),
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
