import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class DaddyDialog extends StatelessWidget {
  const DaddyDialog({
    super.key,
    required this.mainWidget,
    this.edgeInsetsGeometry,
  });
  final Widget mainWidget;
  final EdgeInsetsGeometry? edgeInsetsGeometry;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return Material(
      color: color.colorTransparent.transparent,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [

          Padding(
            padding: edgeInsetsGeometry ?? EdgeInsets.zero,
            child: mainWidget,
          ),

        ],
      ),
    );
  }
}
