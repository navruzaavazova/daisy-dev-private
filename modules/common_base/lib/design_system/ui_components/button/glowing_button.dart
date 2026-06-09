import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GlowingButton extends StatefulWidget {
  const GlowingButton({
    required this.child,
    required this.borderRadius,
    required this.height,
    required this.width,
    required this.glassColor,
    this.borderColor,
    this.onPressed,
    super.key,
  });

  final Widget child;
  final double borderRadius;
  final double height;
  final double width;
  final Color glassColor;
  final VoidCallback? onPressed;
  final Color? borderColor;

  @override
  State<GlowingButton> createState() => _GlowingButtonState();
}

class _GlowingButtonState extends State<GlowingButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return GestureDetector(
      onTap: widget.onPressed,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 80),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: _pressed ? 0.85 : 1.0,
          duration: const Duration(milliseconds: 80),
          child: Container(
            height: widget.height,
            width: widget.width,
            decoration: BoxDecoration(
              color: widget.glassColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: widget.borderColor ??
                    color.button.bgSecondary.withValues(alpha: 0.07),
              ),
              boxShadow: [
                BoxShadow(
                  color: color.button.bgSecondary.withValues(alpha: 0.08),
                  blurRadius: 12,
                  spreadRadius: 0,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
