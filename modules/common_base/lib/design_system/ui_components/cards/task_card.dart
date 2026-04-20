import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.number,
    required this.content,
    required this.onDelete,
    required this.onComplete,
  });

  final String number;
  final String content;
  final VoidCallback onDelete;
  final VoidCallback onComplete;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  double offset = 0;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    // final icon = Assets.icons;
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          offset += details.delta.dx;

          if (offset > 120) offset = 120;
          if (offset < -120) offset = -120;
        });
      },
      onHorizontalDragEnd: (details) {
        if (offset > 80) {
          widget.onComplete();
        } else if (offset < -80) {
          widget.onDelete();
        }

        setState(() {
          offset = 0;
        });
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.check, color: Colors.white),
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: Matrix4.translationValues(offset, 0, 0),
            child: CommonContainer(
              width: double.infinity,
              height: 90.h,
              borderRadius: 20.r,
              borderColor: color.button.bgSecondary,
              bgColor: color.button.bgSecondary,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 15.h,
                ),
                child: Row(
                  spacing: 8.w,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.number,
                      style: textStyle.body.cDRBody24.copyWith(
                        color: color.textColors.textDark200,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        widget.content,
                        style: textStyle.body.sfRBody14.copyWith(
                          color: color.textColors.textGrey900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
