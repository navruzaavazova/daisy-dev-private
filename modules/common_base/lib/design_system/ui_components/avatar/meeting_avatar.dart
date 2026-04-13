import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class MeetingAvatar extends StatelessWidget {
  const MeetingAvatar({
    super.key,
    required this.left,
    required this.imageUrl,
    required this.size,
  });
  final double left;
  final String imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      child: ClipOval(
        child: CustomAvatar(
          imageUrl: imageUrl,
          size: size,
        ),
      ),
    );
    ;
  }
}
