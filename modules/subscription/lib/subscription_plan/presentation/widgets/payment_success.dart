import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;
    return Padding(
      padding: EdgeInsets.only(
        top: 40.h, left: 20.w, right: 20.w,
      ),
      child: Column(
        children: [
          Stack(
            children: [
              icon.happyMainIcon.svg(
                width: 118.w,
                height: 115.h,
              ),
              Positioned(
                left: 50.w,
                top: 40.h,
                child: icon.orangeStar.svg(
                  width: 31,
                  height: 30,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
