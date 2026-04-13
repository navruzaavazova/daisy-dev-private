import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GlowingButton extends StatelessWidget {
  const GlowingButton({
    required this.child,
    required this.onPressed,
    required this.borderRadius,
    required this.height,
    required this.width,
    required this.glassColor,
    this.borderColor,
    super.key,
  });

  final Widget child;
  final VoidCallback onPressed;
  final double borderRadius;
  final double height;
  final double width;
  final Color glassColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return GestureDetector(
      onTap: onPressed,
      child: LiquidGlassLayer(
          settings: LiquidGlassSettings(
            glassColor: glassColor,
            thickness: 20,
            blur: 5,
            lightIntensity: 1.2,
            chromaticAberration: 0.2,
            saturation: 1.0,
            refractiveIndex: 1.4,
            lightAngle: -6,
          ),
          child: LiquidStretch(
            child: LiquidGlass(
              shape: LiquidRoundedSuperellipse(
                borderRadius: borderRadius,
                side: BorderSide(
                  color: borderColor ??
                      color.button.bgSecondary.withValues(
                        alpha: 0.07,
                      ),
                ),
              ),
              child: GlassGlow(
                glowRadius: 2.6,
                glowColor: color.button.bgSecondary.withValues(
                  alpha: 0.04,
                ),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  child: SizedBox(
                    height: height,
                    width: width,
                    child: child,
                  ),
                ),
              ),
            ),
          )),
    );
  }
}
