import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class FailStars extends StatelessWidget {
  const FailStars({super.key});

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;
    return SizedBox(
      height: 270.h,
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(
                top: 0,
              ),
              child: icon.unhappyMainIcon.svg(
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
            left: 35.w,
            top: 110.h,
            child: Transform.rotate(
              angle: -0.5,
              child: icon.orangeStar.svg(
                width: 31.w,
                height: 30.h,
              ),
            ),
          ),
          Positioned(
            right: 35.w,
            bottom: 95.h,
            child: Transform.rotate(
              angle: -0.5,
              child: icon.orangeStar.svg(
                width: 31.w,
                height: 30.h,
              ),
            ),
          ),
          Positioned(
            right: 165.w,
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
            left: 60.w,
            top: 50.h,
            child: icon.yellowStar.svg(
              width: 15.w,
              height: 15.h,
            ),
          ),
          Positioned(
            right: 50.w,
            top: 65.h,
            child: icon.yellowStar.svg(
              width: 15.w,
              height: 15.h,
            ),
          ),
          Positioned(
            right: 60.w,
            bottom: 20.h,
            child: icon.yellowStar.svg(
              width: 15.w,
              height: 15.h,
            ),
          ),
          Positioned(
            left: 50.w,
            bottom: 40.h,
            child: icon.yellowStar.svg(
              width: 15.w,
              height: 15.h,
            ),
          ),
        ],
      ),
    );
  }
}
