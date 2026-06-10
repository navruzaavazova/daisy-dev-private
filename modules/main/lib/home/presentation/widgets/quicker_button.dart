import 'dart:ui' show ImageFilter;

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class QuickerButton extends StatelessWidget {
  const QuickerButton(
      {super.key,
      required this.onPressed,
      required this.title,
      required this.image});
  final VoidCallback onPressed;
  final String title;
  final AssetGenImage image;


  static const _tint = Color.fromARGB(255, 155, 233, 166);

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final radius = BorderRadius.circular(40.r);

    return SizedBox(
      height: 97.h,
      width: double.infinity,
      child: DecoratedBox(
        // Мягкая тень под стеклом — добавляет глубины и «парения».
        decoration: BoxDecoration(
          borderRadius: radius,
          // boxShadow: [
          //   BoxShadow(
          //     color: _tint.withValues(alpha: 0.25),
          //     blurRadius: 24,
          //     offset: const Offset(0, 8),
          //   ),
          // ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            // Размываем то, что под кнопкой — суть frosted glass.
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,

                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: 0.22),
                    _tint.withValues(alpha: 0.18),
                    Colors.white.withValues(alpha: 0.08),
                  ],
                  stops: const [0.0, 0.55, 1.0],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.30),
                  width: 1,
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onPressed,
                  borderRadius: radius,
                  splashColor: Colors.white.withValues(alpha: 0.12),
                  highlightColor: Colors.white.withValues(alpha: 0.06),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: 35.w,
                          right: 27.w,
                        ),
                        child: image.image(
                          width: 45.5.w,
                          height: 40.6.h,
                        ),
                      ),
                      Text(
                        title,
                        style: textStyle.body.cDMBody24.copyWith(
                          color: color.textColors.textWhite,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
