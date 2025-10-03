import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class UpcomingList extends StatelessWidget {
  final List<UpcomingEventModel> events;
  const UpcomingList({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final asset = Assets.icons;

    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: 8.w, bottom: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 7.h,
                bottom: 11.h,
              ),
              child: Text(
                locale.upcoming,
                style: textStyle.body.rBody12.copyWith(
                  color: color.textColors.textWhite.withValues(
                    alpha: 0.7,
                  ),
                ),
              ),
            ),
            ...events.map(
              (e) => Padding(
                padding: EdgeInsets.only(
                  bottom: 3.h,
                ),
                child: Row(
                  spacing: 4.w,
                  children: [
                    Container(
                      width: 1.w,
                      height: 10.h,
                      color: color.button.bgPrimary,
                    ),
                    Text(
                      e.date,
                      style: textStyle.body.rBody12.copyWith(
                        color: color.textColors.textWhite.withValues(
                          alpha: 0.7,
                        ),
                      ),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(children: [
                          TextSpan(
                            text: e.title,
                            style: textStyle.body.sbBody12,
                          ),
                          TextSpan(
                            text: ' +${e.count}',
                            style: textStyle.body.rBody12.copyWith(
                              color: color.textColors.textWhite.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                    ...e.avatars.map<Widget>(
                      (url) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: CircleAvatar(
                          radius: 10,
                          backgroundImage: NetworkImage(
                            url,
                          ),
                        ),
                      ),
                    ),
                    DashedCircle(
                      size: 15,
                      color: color.button.bgSecondary.withValues(
                        alpha: 0.7,
                      ),
                      strokeWidth: 0.5,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 3.w,
                          vertical: 3.h,
                        ),
                        child: asset.plus.svg(
                          width: 5.w,
                          height: 5.h,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
