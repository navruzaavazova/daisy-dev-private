import 'package:cached_network_image/cached_network_image.dart';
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

    final fallback = icon.userPlaceholder.svg(
      height: height ?? 100.h,
      width: width ?? 100.w,
    );

    if (!hasImage) {
      return fallback;
    }

    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        width: width ?? 100.w,
        height: height ?? 100.h,
        fit: BoxFit.cover,
        placeholder: (_, __) => fallback,
        errorWidget: (_, __, ___) => fallback,
      ),
    );
  }
}
