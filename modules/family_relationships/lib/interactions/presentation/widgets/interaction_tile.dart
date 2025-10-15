import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class InteractionTile extends StatelessWidget {
  const InteractionTile(
      {required this.contactName,
      required this.emotion,
      required this.interactionType,
      required this.editRemoveFunc,
      required this.comment,
      super.key});
  final String contactName;
  final String emotion;
  final String interactionType;
  final String comment;
  final VoidCallback? editRemoveFunc;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    final locale = context.familyLocale;
    return Padding(
      padding: EdgeInsetsGeometry.only(
        top: 7.h,
        bottom: 12.h,
        left: 14.w,
        right: 14.w,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 12.w,
                children: [
                  Text(
                    emotion,
                    style: textStyle.body.sbBody12,
                  ),
                  Text(
                    interactionType,
                    style: textStyle.body.mBody12.copyWith(
                      color: color.textColors.textWhite.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(
                  top: 3.h,
                  bottom: 5.h,
                ),
                child: Text(
                  contactName,
                  style: textStyle.body.sbBody16.copyWith(
                    color: color.textColors.textDarkPastelGreen,
                  ),
                ),
              ),
              SizedBox(
                width: 200.w,
                child: Text(
                  comment,
                  style: textStyle.body.rBody12,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 7.h,
            children: [
              CommonContainer(
                borderRadius: 30.r,
                width: 37.w,
                height: 37.h,
                borderColor: color.colorTransparent.transparent,
                bgColor: color.button.bgPrimary,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: asset.likeIcon.svg(
                    color: color.button.bgSecondary,
                  ),
                ),
              ),
              GestureDetector(
                onTap: editRemoveFunc,
                child: Text(
                  locale.editRemove,
                  style: textStyle.body.rBody12.copyWith(
                    color: color.textColors.textWhite.withValues(
                      alpha: 0.5,
                    ),
                    decoration: TextDecoration.underline,
                    decorationColor: color.textColors.textWhite.withValues(
                      alpha: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
