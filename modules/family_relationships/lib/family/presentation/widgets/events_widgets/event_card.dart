import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final String names;
  final String title;
  final String date;
  final List<String> avatars;
  final VoidCallback? onLike;
  final VoidCallback? onDislike;
  const EventCard({
    super.key,
    required this.names,
    required this.title,
    required this.date,
    required this.avatars,
    this.onLike,
    this.onDislike,
  });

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
        children: [
          ...avatars.take(1).map(
                (url) => Padding(
                  padding: EdgeInsets.only(
                    left: 8.w,
                  ),
                  child: OverlapAvatar(avatars: avatars),
                ),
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
              color: Colors.white.withOpacity(0.2),
              margin: EdgeInsets.symmetric(horizontal: 11)),
          Flexible(
            flex: 3,
            child: Text(
              title,
              style: textStyle.body.sbBody12,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            spacing: 5.w,
            children: [
              GestureDetector(
                onTap: onDislike,
                child: DashedCircle(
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
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: color.button.bgSecondary,
                  shape: BoxShape.circle,
                ),
                child: GestureDetector(
                  onTap: onLike,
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
              ),
            ],
          ),
          // Дата/время
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
            ),
            child: Text(
              date,
              style: textStyle.body.rBody12,
            ),
          ),
        ],
      ),
    );
  }
}
