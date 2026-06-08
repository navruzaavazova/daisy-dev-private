import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.imageUrl,
    this.height,
    this.width,
  });

  final String? imageUrl;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final icon = Assets.icons;
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    if (!hasImage) {
      return icon.happyMainIcon.svg(
        height: height ?? 100.h,
        width: width ?? 100.w,
      );
    }

    return ClipOval(
      child: Image.network(
        imageUrl!,
        width: width ?? 100.w,
        height: height ?? 100.h,
        fit: BoxFit.cover,
      ),
    );
  }
}
