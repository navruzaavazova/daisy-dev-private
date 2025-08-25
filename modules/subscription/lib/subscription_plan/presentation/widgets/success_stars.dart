import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SuccessStars extends StatelessWidget {
  const SuccessStars({super.key});

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;
    return SizedBox(
      height: 220.h,
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(
                top: 40.h,
              ),
              child: icon.happyMainIcon.svg(
                width: 118.w,
                height: 115.h,
              ),
            ),
          ),
          Positioned(
            left: 155.w,
            top: 10.h,
            child: icon.orangeStar.svg(
              width: 31.w,
              height: 30.h,
            ),
          ),
          Positioned(
            left: 40.w,
            top: 80.h,
            child: Transform.rotate(
              angle: -0.5,
              child: icon.orangeStar.svg(
                width: 31.w,
                height: 30.h,
              ),
            ),
          ),
          Positioned(
            right: 40.w,
            top: 90.h,
            child: Transform.rotate(
              angle: 0.5,
              child: icon.orangeStar.svg(
                width: 31.w,
                height: 30.h,
              ),
            ),
          ),
          Positioned(
            left: 65.w,
            bottom: 10.h,
            child: Transform.rotate(
              angle: -0.5,
              child: icon.orangeStar.svg(
                width: 31.w,
                height: 30.h,
              ),
            ),
          ),
          Positioned(
            right: 70.w,
            bottom: 0,
            child: Transform.rotate(
              angle: 0.5,
              child: icon.orangeStar.svg(
                width: 31.w,
                height: 30.h,
              ),
            ),
          ),
          Positioned(
            left: 110.w,
            top: 65.h,
            child: icon.yellowStar.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
          Positioned(
            right: 110.w,
            top: 65.h,
            child: icon.yellowStar.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
          Positioned(
            left: 85.w,
            bottom: 55.h,
            child: icon.yellowStar.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
          Positioned(
            right: 87.w,
            bottom: 60.h,
            child: icon.yellowStar.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
          Positioned(
            left: 165.w,
            bottom: 0,
            child: icon.yellowStar.svg(
              width: 10.w,
              height: 10.h,
            ),
          ),
        ],
      ),
    );
  }
}
