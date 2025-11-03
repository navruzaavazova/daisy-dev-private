import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class DynamicsWidget extends StatelessWidget {
  const DynamicsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, right: 11.w, left: 10.w, top: 12.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${locale.dynamics}:",
                style: textStyle.body.sbBody14,
              ),
              GestureDetector(
                onTap: () {},
                child: asset.rightUpArrowIcon.svg(
                  width: 9.w,
                  height: 9.h,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5.h,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 3.h,
            children: [
              DynamicsBar(value: 40, maxHeight: 60.h, width: 18.w,),
              DynamicsBar(value: 60, maxHeight: 60.h, width: 18.w,),
              DynamicsBar(value: 75, maxHeight: 60.h, width: 18.w,),
              DynamicsBar(value: 50, maxHeight: 60.h, width: 18.w,),
              DynamicsBar(value: 100, maxHeight: 60.h, width: 18.w,),
              DynamicsBar(value: 80, maxHeight: 60.h, width: 18.w,),
              DynamicsBar(value: 90, maxHeight: 60.h, width: 18.w,),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 9.h),
            child: DailySegmentedControl(
              onDaySelected: (i) {},
              selectedIndex: 6,
            ),
          ),
        ],
      ),
    );
  }
}
