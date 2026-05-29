import 'dart:math';
import 'dart:ui' as ui;

import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

// Periwinkle bar palette to match Figma
const Color _barTotal = Color(0xFFCDD2F2);
const Color _barCompleted = Color(0xFF8A93DA);

class ActivityLevelCard extends StatefulWidget {
  const ActivityLevelCard({super.key});

  @override
  State<ActivityLevelCard> createState() => _ActivityLevelCardState();
}

class _ActivityLevelCardState extends State<ActivityLevelCard> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  static const _weekdays = {
    1: 'Mon',
    2: 'Tue',
    3: 'Wed',
    4: 'Thu',
    5: 'Fri',
    6: 'Sat',
    7: 'Sun',
  };

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();

    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    context.read<DailyStatsBloc>().add(SetDailyStatsEvent(
          categoryId: 3,
          startTime: weekStart,
          endTime: weekStart.add(const Duration(days: 6)),
        ));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String _dateRange() {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1));
    final end = start.add(const Duration(days: 6));
    return '${DateFormat('MMM').format(start)} ${start.day} – ${end.day}';
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.familyLocale;
    final textStyle = context.themes.textStyles;

    return BlocBuilder<DailyStatsBloc, DailyStatsState>(
      builder: (context, state) {
        final now = DateTime.now();
        final weekStart = now.subtract(Duration(days: now.weekday - 1));

        final defaultStats = List.generate(7, (i) {
          final date = weekStart.add(Duration(days: i));
          return DailyStat(
            day: date.toIso8601String().split('T').first,
            weekdayName: _weekdays[date.weekday]!,
            completed: 0,
            total: 0,
          );
        });

        final statsMap = {for (var e in state.dailyStats ?? []) e.day: e};
        final stats = defaultStats.map<DailyStat>((e) => statsMap[e.day] ?? e).toList();

        return Container(
          decoration: BoxDecoration(
            color: color.bgColors.bgSub,
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(
              color: color.button.bgSecondary,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── header ──────────────────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 14.h,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.activity,
                          style: textStyle.body.sbBody14,
                        ),
                        Text(
                          locale.weekly,
                          style: textStyle.body.rBody9.copyWith(
                            color: color.textColors.textGreyScale600,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      child: Row(
                        children: [
                          Text(
                            _dateRange(),
                            style: textStyle.body.rBody12.copyWith(
                              color: color.textColors.textGreyScale600,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.unfold_more_rounded,
                            size: 16,
                            color: color.textColors.textGreyScale600,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── bar chart ────────────────────────────────────
              Padding(
                padding: EdgeInsets.only(
                  left: 8.w,
                  right: 8.w,
                  bottom: 16.h,
                ),
                child: AnimatedBuilder(
                  animation: _anim,
                  builder: (context, _) => CustomPaint(
                    painter: _BarChartPainter(
                      stats: stats,
                      animation: _anim.value,
                      labelStyle: textStyle.body.rBody9.copyWith(
                        color: color.textColors.textGreyScale600,
                      ),
                    ),
                    size: Size(
                      double.infinity,
                      190.h,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BarChartPainter extends CustomPainter {
  const _BarChartPainter({
    required this.stats,
    required this.animation,
    required this.labelStyle,
  });

  final List<DailyStat> stats;
  final double animation;
  final TextStyle labelStyle;

  static const double _labelAreaH = 34.0;
  static const double _barWidthRatio = 0.48;
  static const double _barRadius = 8.0;
  static const double _minBarRatio = 0.12;

  @override
  void paint(Canvas canvas, Size size) {
    final chartH = size.height - _labelAreaH;
    final colW = size.width / stats.length;

    final maxTotal = stats.map((s) => s.total).fold(0, max);

    for (int i = 0; i < stats.length; i++) {
      final stat = stats[i];
      final cx = colW * i + colW / 2;
      final bw = colW * _barWidthRatio;
      final left = cx - bw / 2;
      final right = cx + bw / 2;

      // Heights (with fallback min height so empty days still show a stub)
      final totalH = maxTotal > 0
          ? (stat.total / maxTotal) * chartH * animation
          : chartH * _minBarRatio * animation;

      final completedH =
          (maxTotal > 0 && stat.total > 0) ? (stat.completed / maxTotal) * chartH * animation : 0.0;

      // ── total bar (light) ────────────────────────────────
      final totalTop = chartH - totalH;
      _drawBar(
        canvas,
        Rect.fromLTRB(left, totalTop, right, chartH),
        _barTotal,
      );

      // ── completed bar (dark) ─────────────────────────────
      if (completedH > 0) {
        final completedTop = chartH - completedH;
        _drawBar(
          canvas,
          Rect.fromLTRB(left, completedTop, right, chartH),
          _barCompleted,
        );
      }

      // ── labels (weekday + date) ──────────────────────────
      _drawLabels(canvas, size, stat, cx, chartH);
    }
  }

  void _drawBar(Canvas canvas, Rect rect, Color color) {
    if (rect.height <= 0) return;
    final rr = RRect.fromRectAndRadius(rect, const Radius.circular(_barRadius));
    canvas.drawRRect(rr, Paint()..color = color);
  }

  void _drawLabels(
    Canvas canvas,
    Size size,
    DailyStat stat,
    double cx,
    double chartH,
  ) {
    final dayText = _buildTextPainter(
        stat.weekdayName.length > 3 ? stat.weekdayName.substring(0, 3) : stat.weekdayName,
        labelStyle);
    dayText.layout();
    dayText.paint(
      canvas,
      Offset(cx - dayText.width / 2, chartH + 4),
    );

    final dateStr = DateTime.parse(stat.day).day.toString();
    final dateText = _buildTextPainter(dateStr, labelStyle);
    dateText.layout();
    dateText.paint(
      canvas,
      Offset(cx - dateText.width / 2, chartH + 4 + dayText.height + 1),
    );
  }

  TextPainter _buildTextPainter(String text, TextStyle style) => TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: ui.TextDirection.ltr,
        textAlign: TextAlign.center,
      );

  @override
  bool shouldRepaint(_BarChartPainter old) => old.animation != animation || old.stats != stats;
}
