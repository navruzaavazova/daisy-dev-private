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
    return GestureDetector(
      onTap: onTap ?? null,
      child: SizedBox(
        width: size ?? 24,
        height: size ?? 24,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color.button.bgSecondary,
            shape: BoxShape.circle,
            border: Border.all(
              width: borderWidth ?? 0,
              color: borderColor ?? color.button.bgDark200,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: ClipOval(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Icon(
                  size: size ?? 24 - 5,
                  Icons.person,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
