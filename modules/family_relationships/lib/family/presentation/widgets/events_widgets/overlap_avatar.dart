import 'package:flutter/material.dart';

class OverlapAvatar extends StatelessWidget {
  final List<String> avatars;
  const OverlapAvatar({super.key, required this.avatars});

  @override
  Widget build(BuildContext context) {
    // Радиус большого и малого аватара
    const double bigRadius = 10;
    const double smallRadius = 8;
    const double overlap = -4; // насколько накладывать

    // Только два аватара поддерживаем для примера
    if (avatars.length < 2) {
      return CircleAvatar(
        radius: bigRadius,
        backgroundImage: NetworkImage(avatars.first),
      );
    }

    return SizedBox(
      width: bigRadius * 2 + (bigRadius - overlap),
      height: bigRadius * 2,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: bigRadius - overlap,
            top: (bigRadius - smallRadius).toDouble(),
            child: Opacity(
              opacity: 0.65,
              child: CircleAvatar(
                radius: smallRadius,
                backgroundImage: NetworkImage(avatars[1]),
              ),
            ),
          ),
          // Первый аватар — спереди и полностью
          CircleAvatar(
            radius: bigRadius,
            backgroundImage: NetworkImage(avatars[0]),
          ),
        ],
      ),
    );
  }
}
