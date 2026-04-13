import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.number,
    required this.content,
    required this.onComplete,
    required this.onDelete,
  });
  final String number;
  final String content;
  final SlidableActionCallback onComplete;
  final SlidableActionCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    return Slidable(


      key: ValueKey(0),
      startActionPane: ActionPane(
        motion: const BehindMotion(),
        extentRatio: 0.25,
        children: [
          CustomSlidableAction(
            onPressed: onComplete,
            backgroundColor: Colors.green,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              bottomLeft: Radius.circular(20.r),
            ),
            child: icon.iconDone.svg(width: 24.w, height: 24.h),
          ),
        ],
      ),
      endActionPane: ActionPane(
        motion: const BehindMotion(),
        children: [
          CustomSlidableAction(
            borderRadius: BorderRadius.all(
              Radius.circular(
                20.r,
              ),
            ),
            onPressed: onDelete,
            backgroundColor: Colors.red,
            child: icon.iconDelete.svg(
              width: 24.w,
              height: 24.h,
            ),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: CommonContainer(
          width: double.infinity,
          height: 90.h,
          borderRadius: 20.r,
          borderColor: color.button.bgSecondary,
          bgColor: color.button.bgSecondary,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 15.w,
              vertical: 15.h,
            ),
            child: Row(
              spacing: 8.w,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  number,
                  style: textStyle.body.cDRBody24.copyWith(
                    color: color.textColors.textDark200,
                  ),
                ),
                Expanded(
                  child: Text(
                    content,
                    style: textStyle.body.sfRBody14.copyWith(
                      color: color.textColors.textGrey900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
