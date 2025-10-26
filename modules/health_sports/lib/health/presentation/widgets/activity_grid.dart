import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class ActivityGrid extends StatelessWidget {
  const ActivityGrid({super.key, this.back, this.toCreateActivity});
  final VoidCallback? back;
  final VoidCallback? toCreateActivity;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.healthLocale;

    return SliverGrid(
      delegate: SliverChildListDelegate.fixed([
        HealthActivity(
          title: locale.basicRun,
          icon: asset.runIcon.svg(
            width: 9.w,
            height: 12.h,
          ),
          hour: '00',
          minute: '23',
          seconds: '54',
          detail1: HealthActivityDetail(
            firstText: '6,3',
            secondText: 'KM',
            firstBig: true,
          ),
          detail2: HealthActivityDetail(
            firstText: '148',
            secondText: 'BMP',
            firstBig: true,
          ),
          detail3: HealthActivityDetail(
            firstText: '5,7',
            secondText: 'MPH',
            firstBig: true,
          ),
        ),
        HealthActivity(
          title: locale.meditation,
          icon: asset.restIcon.svg(
            width: 9.w,
            height: 12.h,
          ),
          hour: '00',
          minute: '23',
          seconds: '54',
          detail1: HealthActivityDetail(
            firstText: '6,3',
            secondText: 'KM',
            firstBig: true,
          ),
          detail2: HealthActivityDetail(
            firstText: '148',
            secondText: 'BMP',
            firstBig: true,
          ),
        ),
        HealthActivity(
          title: locale.workout,
          icon: asset.workoutIcon.svg(
            width: 9.w,
            height: 12.h,
          ),
          hour: '00',
          minute: '23',
          seconds: '54',
          detail1: HealthActivityDetail(
            firstText: '6,3',
            secondText: 'KM',
            firstBig: true,
          ),
          detail2: HealthActivityDetail(
            firstText: '148',
            secondText: 'BMP',
            firstBig: true,
          ),
        ),
        HealthActivity(
          title: locale.walk,
          icon: asset.walkIcon.svg(
            width: 9.w,
            height: 12.h,
          ),
          hour: '00',
          minute: '23',
          seconds: '54',
          detail1: HealthActivityDetail(
            firstText: '6,3',
            secondText: 'KM',
            firstBig: true,
          ),
          detail2: HealthActivityDetail(
            firstText: '148',
            secondText: 'BMP',
            firstBig: true,
          ),
        ),
        GestureDetector(onTap: toCreateActivity, child: AddHealthActivity()),
      ]),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 11,
        crossAxisSpacing: 11,
        childAspectRatio: 1.6,
      ),
    );
  }
}
