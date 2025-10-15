import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.names,
    required this.emotion,
    required this.interactionType,

  });
  final String names;
  final String emotion;
  final String interactionType;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final asset = Assets.icons;
    return Container(
      height: 30.h,
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: color.button.bgPrimary,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(2, 2),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
                  padding: EdgeInsets.only(
                    left: 8.w,
                  ),
                  child: OverlapAvatar(),
                ),
          SizedBox(
            width: 3.w,
          ),
          Flexible(
            flex: 2,
            child: Text(
              names,
              style: textStyle.body.rBody12,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
              width: 1.w,
              height: 18.h,

              /// TODO: исправить
              color: Colors.white.withValues(alpha: 0.2),
              margin: EdgeInsets.symmetric(horizontal: 11,),),
          Flexible(
            flex: 3,
            child: Text(
              emotion,
              style: textStyle.body.sbBody12,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            spacing: 5.w,
            children: [
              DashedCircle(
                size: 30,
                color: color.button.bgSecondary,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 4.h,
                  ),
                  child: asset.dislikeIcon.svg(
                    width: 7.w,
                    height: 7.h,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: color.button.bgSecondary,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 4.h,
                  ),
                  child: asset.likeIcon.svg(
                    width: 7.w,
                    height: 7.h,
                  ),
                ),
              ),
            ],
          ),
          // Дата/время
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
            ),
            child: Text(
              interactionType,
              style: textStyle.body.rBody12,
            ),
          ),
        ],
      ),
    );
  }
}
