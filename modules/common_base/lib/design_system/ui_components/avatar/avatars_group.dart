import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AvatarsGroup extends StatelessWidget {
  const AvatarsGroup({
    super.key,
    required this.url1,
    required this.url2,
    required this.count,
  });
  final String url1;
  final String url2;
  final int count;
  @override
  Widget build(BuildContext context) {
    final double size = 40.r;
    final double offset = size * (2 / 3);

    return SizedBox(
      height: size,
      width: size + offset * 2,
      child: Stack(
        children: [
          MeetingAvatar(
            imageUrl: url1,
            size: size,
            left: 0,
          ),
          MeetingAvatar(
            imageUrl: url2,
            size: size,
            left: offset,
          ),
          AvatarCounter(
            count: count,
            size: size,
            left: offset * 2,
          ),
        ],
      ),
    );
  }
}
