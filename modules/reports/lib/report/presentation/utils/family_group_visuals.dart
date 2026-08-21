import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Как выглядит плитка круга общения.
///
/// Группы пользователь заводит сам, поэтому и цвет, и иконку резолвим здесь, а
/// не разбираем по месту в вёрстке.
abstract final class FamilyGroupVisuals {
  /// Палитра из макета. Цвет берём по индексу карточки, а не из `group.color`:
  /// hex с бэкенда не согласован со светлой темой и легко даёт нечитаемую
  /// плитку. Циклится — групп может быть больше четырёх.
  static Color colorAt(int index, AppThemeColors colors) {
    final List<Color> palette = [
      colors.containerColors.lavender,
      colors.containerColors.sage,
      colors.containerColors.sky,
      colors.containerColors.olive,
    ];

    return palette[index % palette.length];
  }

  /// Слаг иконки с бэкенда → ассет. Неизвестный слаг падает на общий
  /// «семейный» значок: пустая плитка выглядит как поломка.
  ///
  /// Берём набор с тёмной заливкой (`#545454`): плитка рисует иконку на белом
  /// бабле, а `icFamilyNew` залит белым — он для тёмной подложки старого экрана
  /// и здесь просто сливается с фоном.
  static SvgGenImage iconFor(String slug) {
    final icons = Assets.icons;

    return switch (slug.toLowerCase()) {
      'parents' || 'parent' => icons.icParents,
      'friends' || 'friend' => icons.icFirends,
      'relatives' || 'relative' => icons.icRelatives,
      // Сюда попадают и `family`, и любой слаг, которого мы не знаем: пустая
      // плитка выглядела бы как поломка.
      _ => icons.icFamily,
    };
  }
}
