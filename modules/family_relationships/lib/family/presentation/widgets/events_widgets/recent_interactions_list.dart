import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class RecentInteractionsList extends StatelessWidget {
  final List<EventCard> eventCards;
  const RecentInteractionsList({super.key, required this.eventCards});

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    const cardHeight = 30.0;
    const cardOffset = 18.0;
    const rightShort = 62.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            left: 8.w,
            bottom: 12.h,
          ),
          child: Text(
            locale.resentInteractions,
            style: textStyle.body.sbBody14,
          ),
        ),
        SizedBox(
          height: cardHeight + (eventCards.length - 1) * cardOffset,
          child: Stack(
            children: List.generate(eventCards.length, (index) {
              final double offset =
                  (eventCards.length - index - 1) * cardOffset;
              final double opacity = index == eventCards.length - 1 ? 1.0 : 0.6;

              final bool isTop = index == eventCards.length - 1;
              return Positioned(
                top: offset,
                left: 0,
                right: 0,
                child: Padding(
                  padding: EdgeInsets.only(
                      right: isTop
                          ? 0
                          : rightShort * (eventCards.length - index - 1),
                      left: isTop ? 0 : 4.w),
                  child: Opacity(
                    opacity: opacity,
                    child: eventCards[index],
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
