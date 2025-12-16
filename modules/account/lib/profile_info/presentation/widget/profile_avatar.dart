import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.imageUrl,
  });

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return  DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: color.button.bgPrimary,
            width: 3.w,
          ),
        ),
        child: CircleAvatar(
          radius: 80.r,
          backgroundColor: color.button.bgPrimary,
          backgroundImage: (imageUrl != null && imageUrl!.isNotEmpty)
              ? NetworkImage(imageUrl!)
              : null,
          child: (imageUrl == null || imageUrl!.isEmpty)
              ? Icon(
                  Icons.person,
                  size: 80,
                  color: color.textColors.textWhite,
                )
              : null,
        ),

    );
  }
}
