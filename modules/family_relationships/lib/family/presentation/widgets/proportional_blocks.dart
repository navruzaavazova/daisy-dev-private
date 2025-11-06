import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class ProportionalBlocks extends StatelessWidget {
  const ProportionalBlocks({
    super.key,
    required this.sections,
    this.height = 180,
    this.width = 172,
  });

  final List<PercentSection> sections;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final double blockHeight = height / sections.length;
    const double overlap = 6.0; // перекрытие в пикселях

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(sections.length, (index) {
          final section = sections[index];
          final double top = index * (blockHeight - overlap);

          return Positioned(
            left: 1,
            right: 1,
            top: top,
            child: Container(
              height: blockHeight + overlap,
              decoration: BoxDecoration(
                color: section.color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(index == 0 ? 15.r : 8.r),
                  topRight: Radius.circular(index == 0 ? 15.r : 8.r),
                  bottomLeft: Radius.circular(
                      index == sections.length - 1 ? 15.r : 8.r),
                  bottomRight: Radius.circular(
                      index == sections.length - 1 ? 15.r : 8.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(section.label, style: textStyle.body.sbBody14),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${section.percent}',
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
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
