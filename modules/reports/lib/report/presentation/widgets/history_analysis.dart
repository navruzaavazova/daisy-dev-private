import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class HistoryAnalysis extends StatefulWidget {
  const HistoryAnalysis({
    super.key,
    required this.isLoading,
    required this.analysisText,
  });

  final bool isLoading;
  final String analysisText;

  @override
  State<HistoryAnalysis> createState() => _HistoryAnalysisState();
}

class _HistoryAnalysisState extends State<HistoryAnalysis>
    with SingleTickerProviderStateMixin {
  bool _showFullText = false;

  void _toggleText() {
    setState(() {
      _showFullText = !_showFullText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;

    final String text = _showFullText
        ? widget.analysisText // длинный текст
        : locale.analysis;

    return GestureDetector(
      onTap: widget.isLoading ? null : _toggleText,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: color.button.bgPrimary,
            borderRadius: BorderRadius.circular(28.r),
          ),
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: child,
              ),
              child: Text(
                text,
                key: ValueKey(text),
                style: textStyle.body.mBody14.copyWith(
                  color: color.textColors.textWarmBlack,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
