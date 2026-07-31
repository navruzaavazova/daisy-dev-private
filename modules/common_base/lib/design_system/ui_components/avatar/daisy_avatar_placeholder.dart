import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Плейсхолдер аватара: круг с эмодзи по центру.
///
/// Заменяет серую `userPlaceholder`-иконку там, где фото ещё нет.
class DaisyAvatarPlaceholder extends StatelessWidget {
  const DaisyAvatarPlaceholder({
    super.key,
    this.size,
    this.emoji = _defaultEmoji,
    this.showBackground = true,
  });

  /// Диаметр круга. Если не задан — занимает всё, что даёт родитель,
  /// и только без ограничений падает на [_defaultSize].
  final double? size;

  final String emoji;

  /// `false` — только эмодзи, без круга, заливки и обводки.
  final bool showBackground;

  static const String _defaultEmoji = '😎';
  static const double _defaultSize = 100;

  /// Доли от диаметра — чтобы плейсхолдер одинаково выглядел и на
  /// аватарке 24, и на экране профиля.
  static const double _emojiRatio = 0.5;

  /// Без круга эмодзи занимает почти весь слот, иначе выглядит потерянным.
  static const double _bareEmojiRatio = 0.8;
  static const double _borderRatio = 0.04;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return LayoutBuilder(
      builder: (context, constraints) {
        // biggest.shortestSide бесконечен, когда родитель не ограничивает
        // ни одну из сторон — тогда берём дефолт.
        final available = constraints.biggest.shortestSide;
        final diameter =
            size ?? (available.isFinite ? available : _defaultSize);

        final emojiWidget = Center(
          child: Text(
            emoji,
            maxLines: 1,
            textAlign: TextAlign.center,
            // Без этого глиф садится на baseline и уезжает вниз:
            // отключаем ascent/descent-метрики шрифта и делим
            // свободное место поровну сверху и снизу.
            textHeightBehavior: const TextHeightBehavior(
              applyHeightToFirstAscent: false,
              applyHeightToLastDescent: false,
              leadingDistribution: TextLeadingDistribution.even,
            ),
            style: TextStyle(
              fontSize: diameter *
                  (showBackground ? _emojiRatio : _bareEmojiRatio),
              height: 1,
              leadingDistribution: TextLeadingDistribution.even,
            ),
          ),
        );

        return SizedBox.square(
          dimension: diameter,
          child: showBackground
              ? DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.button.brandMain.withValues(alpha: 0.3),
                    border: Border.all(
                      color: colors.button.bgSecondary,
                      width: diameter * _borderRatio,
                    ),
                  ),
                  child: emojiWidget,
                )
              : emojiWidget,
        );
      },
    );
  }
}
