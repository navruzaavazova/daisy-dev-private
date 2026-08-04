import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class TimesWidget extends StatelessWidget {
  const TimesWidget({
    super.key,
    required this.time,
  });
  final TimesModel time;

  /// Знак нужен всегда: «+30» и «-30» читаются по-разному.
  String _signed(String value) => value.startsWith('-') ? value : '+$value';

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final now = DateTime.now();
    final changePercentage = time.changePercentage;

    // Час и больше показываем в часах: «+90 saved min» читается хуже, чем
    // «+1.5 saved hr». Дробная часть остаётся, иначе получасовая разница
    // просто исчезнет из подписи.
    final change = time.changeMinutes;
    final isChangeInHours = change.abs() >= 60;
    final changeText = isChangeInHours ? Formatter.formatNumber(change / 60) : '$change';

    return Column(
      spacing: 8.h,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              flex: 100,
              child: TimeContainer(
                name: locale.productiveTime,
                bgColor: colors.containerColors.sage,
                hours: time.productiveMinutes >= 60 ? time.productiveMinutes ~/ 60 : null,
                minutes: time.productiveMinutes % 60,
                width: double.infinity,
              ),
            ),
            Expanded(
              flex: 118,
              child: TimeContainer(
                name: locale.leisureTime,
                bgColor: colors.containerColors.olive,
                hours: time.leisureMinutes >= 60 ? time.leisureMinutes ~/ 60 : null,
                minutes: time.leisureMinutes % 60,
                width: double.infinity,
              ),
            )
          ],
        ),
        SaveTimeGraphs(
          savedTime: _signed(changeText),
          percentage: changePercentage == null ? null : _signed('${changePercentage.round()}'),
          unit: isChangeInHours ? locale.hr : locale.min,
          savedLabel: locale.saved,
          asOfText: "${locale.asOf} "
              "${Formatter.ddMMDateFormat.format(now)} "
              "${Formatter.hM.format(now)}",
        ),
      ],
    );
  }
}
