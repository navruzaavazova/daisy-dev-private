import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

class DynamicsWidget extends StatelessWidget {
  const DynamicsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Padding(
      padding: EdgeInsets.only( bottom: 5.h, right: 12.h, left: 18.h),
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
              IconButton(
                onPressed: () {},
                icon: asset.rightUpArrowIcon.svg(
                  width: 9.w,
                  height: 9.h,
                ),
              ),


            ],
          ),
           Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 3,
                children: [
                  DynamicsBar(value: 40),
                  DynamicsBar(value: 60),
                  DynamicsBar(value: 75),
                  DynamicsBar(value: 50),
                  DynamicsBar(value: 100),
                  DynamicsBar(value: 80),
                  DynamicsBar(value: 90),

                ],
              ),
              DailySegmentedControl(onDaySelected: (i){}, selectedIndex: 6,),

        ],
      ),
    );
  }
}
