import 'package:cached_network_image/cached_network_image.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomAvatar extends StatelessWidget {
  const CustomAvatar({
    super.key,
    required this.imageUrl,
    this.borderColor,
    this.size,
    this.borderWidth,
    this.onTap,
    this.showPlaceholderBackground = true,
  });
  final String imageUrl;
  final Color? borderColor;
  final double? size;
  final double? borderWidth;
  final VoidCallback? onTap;

  /// `false` — когда фото нет, рисуем голое эмодзи без круга и обводки.
  /// Нужно там, где аватарка стоит внутри строки текста: круг там читается
  /// как лишний элемент, а эмодзи без фона занимает слот целиком и не
  /// выглядит смещённым.
  final bool showPlaceholderBackground;

  static const double _defaultSize = 24;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final diameter = size ?? _defaultSize;
    final fallback = DaisyAvatarPlaceholder(
      size: diameter,
      showBackground: showPlaceholderBackground,
    );

    return GestureDetector(
      onTap: onTap,
      child: SizedBox.square(
        dimension: diameter,
        child: imageUrl.isEmpty
            ? fallback
            : DecoratedBox(
                decoration: BoxDecoration(
                  color: color.button.bgSub300,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: diameter,
                    height: diameter,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => fallback,
                    errorWidget: (_, __, ___) => fallback,
                  ),
                ),
              ),
      ),
    );
  }
}
