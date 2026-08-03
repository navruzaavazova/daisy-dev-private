import 'dart:math' as math;

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Circular savings gauge for the finance dashboard: a light full-circle track
/// with a green progress sweep (rounded caps + an end knob) and the total saved
/// amount + percentage in the centre. Animates the sweep on first paint.
class SavingsRingGauge extends StatefulWidget {
  const SavingsRingGauge({
    required this.fraction,
    required this.centerAmount,
    required this.label,
    this.size = 240,
    super.key,
  });

  /// 0..1 overall progress.
  final double fraction;

  /// Big number shown in the centre, already formatted (e.g. "\$9000").
  final String centerAmount;

  /// Caption under the amount (e.g. localized "Total Saved Money").
  final String label;

  final double size;

  @override
  State<SavingsRingGauge> createState() => _SavingsRingGaugeState();
}

class _SavingsRingGaugeState extends State<SavingsRingGauge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _animation = _buildAnimation();
    _controller.forward();
  }

  Animation<double> _buildAnimation() => Tween<double>(
        begin: 0,
        end: widget.fraction.clamp(0, 1),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

  @override
  void didUpdateWidget(SavingsRingGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fraction != widget.fraction) {
      _animation = _buildAnimation();
      _controller
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final side = widget.size.w;
    final percent = (widget.fraction.clamp(0, 1) * 100).round();

    // RepaintBoundary isolates the ring into its own layer so scrolling the
    // dashboard composites it instead of repainting the arc every frame.
    return RepaintBoundary(
      child: SizedBox(
        width: side,
        height: side,
        child: AnimatedBuilder(
          animation: _animation,
          // The centre content is passed as `child` so it's built once — only
          // the painter is rebuilt as the sweep animates, not the Text subtree.
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.centerAmount,
                  style: textStyle.heading.cDSBHead36.copyWith(
                    fontSize: 44.sp,
                    color: color.textColors.textBlack,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  widget.label,
                  style: textStyle.body.sfRBody14.copyWith(
                    color: color.textColors.textBlack.withValues(alpha: 0.6),
                  ),
                ),
                Text(
                  '($percent%)',
                  style: textStyle.body.sfRBody14.copyWith(
                    color: color.textColors.textBlack.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          builder: (context, child) {
            return CustomPaint(
              painter: _RingPainter(
                fraction: _animation.value,
                trackColor: color.button.bgGrey200,
                progressColor: _progressGreen,
                stroke: 18.w,
              ),
              child: child,
            );
          },
        ),
      ),
    );
  }

  // TODO: pull this green from the design-system palette once tokenized — the
  // dashboard ring uses a brighter green than the standard brand button color.
  static const _progressGreen = Color(0xFF35C759);
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.fraction,
    required this.trackColor,
    required this.progressColor,
    required this.stroke,
  });

  final double fraction;
  final Color trackColor;
  final Color progressColor;
  final double stroke;

  static const _start = -math.pi / 2; // 12 o'clock

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - stroke) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    if (fraction <= 0) return;

    final sweep = fraction.clamp(0, 1) * 2 * math.pi;
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, _start, sweep, false, progressPaint);

    // End knob — a white dot ringed in the progress color, sitting on the arc.
    final endAngle = _start + sweep;
    final knobCenter = Offset(
      center.dx + radius * math.cos(endAngle),
      center.dy + radius * math.sin(endAngle),
    );
    canvas.drawCircle(knobCenter, stroke / 2, Paint()..color = progressColor);
    canvas.drawCircle(
      knobCenter,
      stroke / 2 - 4,
      Paint()..color = const Color(0xFFFFFFFF),
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction ||
      old.progressColor != progressColor ||
      old.trackColor != trackColor;
}
