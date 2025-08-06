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
    const double minHeight = 12;
    const double minOverlay = 10.0;
    const double minSpacing = 18.0;

    final int total = sections.fold(0, (sum, e) => sum + e.percent);

    List<double> idealHeights =
        sections.map((e) => height * (e.percent / total)).toList();

    double availableHeight = height;
    List<double> heights = List.filled(sections.length, minHeight);
    double totalMin = minHeight * sections.length;

    if (totalMin < height) {
      double extra = height - totalMin;
      double sumIdeal = idealHeights.fold(0, (a, b) => a + b);
      for (int i = 0; i < sections.length; i++) {
        double share = idealHeights[i] / sumIdeal;
        heights[i] = minHeight + extra * share;
      }
    }
    // Если секций мало или height маленький, heights[i] будут равны minHeight

    // 3. Считаем tops, регулируя overlay: если высота слишком мала, overlay уменьшаем
    List<double> tops = [];
    double top = 0;
    for (int i = 0; i < heights.length; i++) {
      tops.add(top);
      // Настраиваемый overlay: если следующий блок маленький — overlay уменьшаем
      double nextOverlay = minOverlay;
      if (i < heights.length - 1) {
        double h = heights[i + 1];
        if (h < minHeight + minSpacing) {
          nextOverlay = h - minSpacing;
          if (nextOverlay < 0) nextOverlay = 0;
        }
        top += heights[i] - nextOverlay;
      }
    }

    final textStyle = context.themes.textStyles;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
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
                    borderRadius: BorderRadius.circular(14.r)),
                child: Padding(
                  padding:
                       EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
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
                                  style: textStyle.body.sbBody9
                                      .copyWith(fontSize: 11),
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
      ),
    );
  }
}
