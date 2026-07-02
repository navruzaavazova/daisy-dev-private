import 'package:flutter/material.dart';

class DotsIndicator extends StatefulWidget {
  const DotsIndicator({super.key});

  @override
  State<DotsIndicator> createState() => _DotsIndicatorState();
}

class _DotsIndicatorState extends State<DotsIndicator> {
  final activeIndex = ValueNotifier<int>(0);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: activeIndex,
        builder: (context, value, child) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) {
            final isSelected = i == value;
            return GestureDetector(
              onTap: () {
                activeIndex.value = i;
              },
              child: Container(
                margin: const EdgeInsets.all(7),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  border:isSelected ? BoxBorder.all(
                    color: Colors.black,
                  ): null,
                  shape: BoxShape.circle,
                  color: isSelected ? Colors.white : const Color.fromARGB(255, 202, 200, 200),
                ),
              ),
            );
          }));
        });
  }
}
