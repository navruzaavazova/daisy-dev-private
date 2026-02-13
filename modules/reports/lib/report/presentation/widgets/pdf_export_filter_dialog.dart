import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

class PdfExportFilterDialog extends StatefulWidget {
  const PdfExportFilterDialog({
    super.key,
    required this.currentCategoryId,
    required this.currentPeriod,
  });

  final int currentCategoryId;
  final PeriodEnum currentPeriod;

  @override
  State<PdfExportFilterDialog> createState() => _PdfExportFilterDialogState();
}

class _PdfExportFilterDialogState extends State<PdfExportFilterDialog> {
  late bool _exportAllCategories;
  late PeriodEnum _selectedPeriod;

  @override
  void initState() {
    super.initState();
    _exportAllCategories = false;
    _selectedPeriod = widget.currentPeriod;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;

    return Dialog(
      backgroundColor: color.bgColors.bgWarmBlack,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(
          color: color.containerColors.greenBorderColor.withValues(alpha: 0.7),
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Export PDF Options',
              style: textStyle.heading.sbHead20.copyWith(
                color: color.textColors.textWhite,
              ),
            ),
            SizedBox(height: 20.h),

            // Category Selection
            Text(
              'Categories:',
              style: textStyle.body.sbBody14.copyWith(
                color: color.textColors.textWarmBlack,
              ),
            ),
            SizedBox(height: 10.h),

            // All Categories Option
            GestureDetector(
              onTap: () => setState(() => _exportAllCategories = true),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
                decoration: BoxDecoration(
                  color: _exportAllCategories
                      ? color.button.bgPrimary
                      : color.containerColors.bgColor,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: _exportAllCategories
                        ? color.button.greenBorder
                        : color.containerColors.greenBorderColor
                            .withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _exportAllCategories
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: _exportAllCategories
                          ? color.button.bgSecondary
                          : color.textColors.textWhite.withValues(alpha: 0.5),
                      size: 20.sp,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'All Categories',
                      style: textStyle.body.rBody14.copyWith(
                        color: color.textColors.textWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),

            // Current Category Option
            GestureDetector(
              onTap: () => setState(() => _exportAllCategories = false),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
                decoration: BoxDecoration(
                  color: !_exportAllCategories
                      ? color.button.bgPrimary
                      : color.containerColors.bgColor,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: !_exportAllCategories
                        ? color.button.greenBorder
                        : color.containerColors.greenBorderColor
                            .withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      !_exportAllCategories
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: !_exportAllCategories
                          ? color.button.bgSecondary
                          : color.textColors.textWhite.withValues(alpha: 0.5),
                      size: 20.sp,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Current Category Only',
                      style: textStyle.body.rBody14.copyWith(
                        color: color.textColors.textWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),

            // Period Selection
            Text(
              'Period:',
              style: textStyle.body.sbBody14.copyWith(
                color: color.textColors.textWhite,
              ),
            ),
            SizedBox(height: 10.h),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _selectedPeriod = PeriodEnum.week),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: _selectedPeriod == PeriodEnum.week
                            ? color.button.bgPrimary
                            : color.containerColors.bgColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: _selectedPeriod == PeriodEnum.week
                              ? color.button.greenBorder
                              : color.containerColors.greenBorderColor
                                  .withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          locale.week,
                          style: textStyle.body.rBody14.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _selectedPeriod = PeriodEnum.month),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: _selectedPeriod == PeriodEnum.month
                            ? color.button.bgPrimary
                            : color.containerColors.bgColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: _selectedPeriod == PeriodEnum.month
                              ? color.button.greenBorder
                              : color.containerColors.greenBorderColor
                                  .withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          locale.month,
                          style: textStyle.body.rBody14.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        color: color.containerColors.bgColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: color.containerColors.greenBorderColor
                              .withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Cancel',
                          style: textStyle.body.sbBody14.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop({
                        'exportAll': _exportAllCategories,
                        'period': _selectedPeriod,
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            color.button.bgPrimary,
                            color.button.bgPrimary.withValues(alpha: 0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: color.button.greenBorder,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Export',
                          style: textStyle.body.sbBody14.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
