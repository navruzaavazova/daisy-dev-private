import 'package:flutter/material.dart';

class UnderlineText extends StatelessWidget {
  const UnderlineText({
    super.key,
    required this.underlined,
    this.plain = '',
    this.underlineOnLeft = true,
    this.textStyle,
    this.underlineColor,
    this.onTap,
  });

  final String underlined;
  final String plain;
  final bool underlineOnLeft;
  final TextStyle? textStyle;
  final Color? underlineColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final baseStyle = textStyle ?? DefaultTextStyle.of(context).style;

    final underlinedText = TextSpan(
      text: underlined,
      style: baseStyle.copyWith(
        decoration: TextDecoration.underline,
        decorationColor: underlineColor ?? baseStyle.color,
      ),
    );

    final plainText = TextSpan(
      text: plain,
      style: baseStyle,
    );

    const spacer = TextSpan(text: ' ');

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: RichText(
        text: TextSpan(
          children: underlineOnLeft
              ? [underlinedText, spacer, plainText]
              : [plainText, spacer, underlinedText],
        ),
      ),
    );
  }
}
