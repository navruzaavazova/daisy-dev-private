import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class WeekRow extends StatelessWidget {
  const WeekRow({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.commonLocale;
    final textStyle = context.themes.textStyles;
    final weekDays = [
      locale.mon,
      locale.tue,
      locale.wed,
      locale.thu,
      locale.fri,
      locale.sat,
      locale.sun,
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: weekDays.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 0,
        crossAxisSpacing: 9,
      ),
      itemBuilder: (context, index) {
        return Center(
          child: Text(
            weekDays[index],
            style: textStyle.body.sfRBody11,
          ),
        );
      },
    );
  }
}
