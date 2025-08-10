import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class IconBar extends StatelessWidget {
  const IconBar({
    super.key,
    required this.icon,
    required this.done,
    required this.total,
    required this.globalMax,
  });

  final Widget icon;
  final int done;
  final int total;
  final int globalMax;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start, // фиксируем верх
      children: [
        SizedBox(height: 10.h, width: 10.w, child: icon),
        SizedBox(height: 8.h),
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter, // низ ровный
            child: ActivityBar(
              data: WorkBarData(
                done: done,
                total: total,
                globalMax: globalMax,
                minHeight: 20.h,
                maxHeight: 67.h,
                width: 32.w,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
