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
  });
  final String imageUrl;
  final Color? borderColor;
  final double? size;
  final double? borderWidth;
  final VoidCallback? onTap;

  static const double _defaultSize = 24;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final diameter = size ?? _defaultSize;
    // Здесь плейсхолдер — только эмодзи: круг и обводку рисовать не нужно,
    // аватарка и так маленькая.
    final fallback = DaisyAvatarPlaceholder(
      size: diameter,
      showBackground: true,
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
