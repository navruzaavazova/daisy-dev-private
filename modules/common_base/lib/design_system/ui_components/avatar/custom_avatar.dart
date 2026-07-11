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

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final fallback = icon.userPlaceholder.svg(
      width: size ?? 24,
      height: size ?? 24,
    );
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size ?? 24,
        height: size ?? 24,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color.button.bgSub300,
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: imageUrl.isEmpty
                ? fallback
                : CachedNetworkImage(
                    imageUrl: imageUrl,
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
