import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Одно слагаемое времени: число и его единица.
///
/// Нужна, потому что «1 hr 34 min» — это две пары число + единица, а не одна
/// строка: набирать их приходится из отдельных величин.
class RelaxDuration {
  const RelaxDuration(this.value, [this.unit]);

  final String value;
  final String? unit;
}

/// Низкая плитка времени в секции «Relaxation»: подпись и составное значение,
/// без иконки.
///
/// В макете она ниже [RelaxCard], поэтому и подпись, и число в ней на ступень
/// мельче, а место, которое у соседки занимает бабл с иконкой, здесь просто не
/// расходуется.
class RelaxTimeCard extends StatelessWidget {
  const RelaxTimeCard({
    super.key,
    required this.bgColor,
    required this.title,
    required this.durations,
    this.height,
    this.onTap,
  });

  final Color bgColor;
  final String title;

  /// Слагаемые времени: одна пара для «28.5 min», две — для «1 hr 34 min».
  final List<RelaxDuration> durations;

  /// Задаётся, когда плитки стоят в ряд и должны быть одной высоты.
  final double? height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    final card = CommonContainer(
      height: height ?? 96.h,
      width: double.infinity,
      borderRadius: 20.sp,
      borderColor: colors.colorTransparent.transparent,
      bgColor: bgColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Шапка забирает всё место над значением: длинный заголовок
            // переносится внутри неё, а не выдавливает число за край плитки.
            Expanded(
              child: Text(
                title,
                style: textStyles.body.sfSBBody16.copyWith(
                  fontSize: 14.sp,
                  color: colors.textColors.textGray400,
                ),
                // Высота шапки ограничена — без ellipsis лишняя строка
                // вылезала бы за плитку вместо того, чтобы обрезаться.
               
              ),
            ),
            _Durations(durations: durations),
          ],
        ),
      ),
    );

    if (onTap == null) return card;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: card,
    );
  }
}

class _Durations extends StatelessWidget {
  const _Durations({required this.durations});

  final List<RelaxDuration> durations;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    // FittedBox — потому что в половину экрана «1 hr 34 min» влезает впритык.
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (index, duration) in durations.indexed) ...[
            if (index > 0) SizedBox(width: 6.w),
            StatValue(
              value: duration.value,
              unit: duration.unit,
              valueStyle: textStyles.body.cDSBBody24,
              unitStyle: textStyles.body.sfRBody16.copyWith(
                color: colors.textColors.textSub600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
