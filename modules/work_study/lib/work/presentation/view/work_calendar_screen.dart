import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

import '../../../localization/locale.dart';

class WorkCalendarScreen extends StatelessWidget {
  const WorkCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final locale = context.workLocale;
    final textStyle = context.themes.textStyles;

    return Scaffold(
      appBar: MainTopBar(title: locale.work),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 26.w,
          vertical: 24.h,
        ),
        children: [
          CustomCalendar(onDateSelected: (date) {
            print(date);
          }),
        ],
      ),
    );
  }
}
