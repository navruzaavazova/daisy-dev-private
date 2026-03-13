import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AiPetalWidget extends StatelessWidget {
  const AiPetalWidget({super.key, required this.variant});

  final PetalVariant variant;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 700),
      child: variant == PetalVariant.purple
          ? Assets.images.aiPetalVelvet.image(
              key: const ValueKey(PetalVariant.purple),
              fit: BoxFit.cover,
            )
          : Assets.images.aiPetal.image(
              key: const ValueKey(PetalVariant.green),
              fit: BoxFit.cover,
            ),
    );
  }
}
