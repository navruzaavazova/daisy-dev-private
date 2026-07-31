import 'package:flutter/material.dart';

class MetricRichText extends StatelessWidget {
  const MetricRichText({
    super.key,
    required this.parts,
    this.label,
    this.labelStyle,
    this.spacing = 4,
    this.wrap = true,
  });

  final List<MetricTextPart> parts;

  final String? label;
  final TextStyle? labelStyle;

  final double spacing;
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    final text = wrap
        ? Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 2,
            children: parts.map((e) {
              return Text(
                e.text,
                style: e.style,
              );
            }).toList(),
          )
        : RichText(
            text: TextSpan(
              children: parts.map((e) {
                return TextSpan(
                  text: e.text,
                  style: e.style,
                );
              }).toList(),
            ),
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text,

        if (label != null) ...[
          SizedBox(height: spacing),

          Text(
            label!,
            style: labelStyle,
          ),
        ],
      ],
    );
  }
}

class MetricTextPart {
  const MetricTextPart({
    required this.text,
    this.style,
  });

  final String text;
  final TextStyle? style;
}
