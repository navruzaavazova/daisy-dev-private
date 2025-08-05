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

    // overlay — сколько px перекрывает верхний блок
    const double overlap = 0;

    // Высоты секций для определения top
    final List<double> sectionHeights =
        sections.map((e) => height * (e.percent / total)).toList();

    // Считаем top для каждой секции
    List<double> tops = [];
    double sum = 0;
    for (int i = 0; i < sectionHeights.length; i++) {
      tops.add(sum);
      if (i < sectionHeights.length - 1) {
        sum += sectionHeights[i] - overlap;
      }
    }

    // Рисуем от нижнего к верхнему (reverse)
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
              // Нижний блок — всегда до конца, верхние — от top до конца
              child: Container(
                height: height - tops[i],
                width: double.infinity,
                decoration: BoxDecoration(
                    color: sections[i].color,
                    borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${sections[i].label}:',
                        style: TextStyle(
                          color: sections[i].textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '${sections[i].percent}%',
                        style: TextStyle(
                          color: sections[i].textColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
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
