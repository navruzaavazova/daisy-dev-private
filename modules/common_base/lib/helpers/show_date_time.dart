import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

Future<DateTime> showDateTime(BuildContext context) async {
  final color = context.themes.colors;

  final date = await showDatePicker(
    barrierColor: color.button.bgPrimary,
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: color.bgColors.bgWarmBlack,
            onPrimary: color.textColors.textWhite,
            onSurface: color.textColors.textWarmBlack,
          ),
          dialogBackgroundColor: color.button.bgPrimary,
        ),
        child: child!,
      );
    },
  );

  if (date == null) {
    return DateTime.now(); 
  }

  final time = await showTimePicker(
    barrierColor: color.button.bgPrimary,
    context: context,
    initialTime: TimeOfDay.now(),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: color.bgColors.bgWarmBlack,
            onPrimary: color.textColors.textWhite,
            onSurface: color.textColors.textWarmBlack,
          ),
          dialogBackgroundColor: color.button.bgPrimary,
        ),
        child: child!,
      );
    },
  );

  if (time == null) {
    return DateTime.now();
  }

  return DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
  );
}
