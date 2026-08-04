import 'package:flutter/material.dart';

/// Точки-индикатор карусели. Состояние живёт снаружи (у PageView), иначе
/// подсветка расходится со свайпом.
class DotsIndicator extends StatelessWidget {
  const DotsIndicator({
    super.key,
    required this.count,
    required this.activeIndex,
    this.onDotTap,
  });

  final int count;
  final int activeIndex;
  final ValueChanged<int>? onDotTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isSelected = i == activeIndex;

        return GestureDetector(
          onTap: onDotTap == null ? null : () => onDotTap!(i),
          child: Container(
            margin: const EdgeInsets.all(7),
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              border: isSelected ? Border.all(color: Colors.black) : null,
              shape: BoxShape.circle,
              color: isSelected ? Colors.white : const Color.fromARGB(255, 202, 200, 200),
            ),
          ),
        );
      }),
    );
  }
}
