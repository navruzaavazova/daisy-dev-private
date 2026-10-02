import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';

/// Шит выбора, что сделать с PDF отчёта: скачать на устройство или отправить.
///
/// Сам ничего не экспортирует — только возвращает выбор через
/// [Navigator.pop]. Закрытие мимо пунктов даёт `null`.
class ExportReportSheet extends StatelessWidget {
  const ExportReportSheet({super.key});

  /// Прозрачный фон и никакого shape: карточка со скруглениями и отступами
  /// рисуется внутри самого шита, как у шита «Unlock Reports».
  static Future<ExportAction?> show(BuildContext context) {
    return showModalBottomSheet<ExportAction>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ExportReportSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    final icon = Assets.icons;
    final navigator = Navigator.of(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(11.w, 0, 11.w, 11.h),
        child: Container(
          decoration: BoxDecoration(
            color: color.bgColors.bgSub,
            borderRadius: BorderRadius.circular(35.r),
          ),
          padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.exportReportTitle,
                          style: textStyle.body.cDSBBody18.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          locale.exportReportSubtitle,
                          style: textStyle.body.sfRBody12.copyWith(
                            color: color.textColors.textGrey900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: navigator.pop,
                    child: CommonContainer(
                      borderRadius: 26.5.r,
                      borderColor: color.button.bgSecondary,
                      bgColor: color.button.bgSub,
                      width: 40.w,
                      height: 40.w,
                      child: Padding(
                        padding: const EdgeInsets.all(11.0),
                        child: icon.workClose.svg(
                          width: 18.w,
                          height: 18.h,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              _ExportOption(
                icon: Icon(
                  Icons.download_rounded,
                  size: 22.w,
                  color: color.textColors.textGrey800,
                ),
                title: locale.downloadToDevice,
                onTap: () => navigator.pop(ExportAction.download),
              ),
              SizedBox(height: 10.h),
              _ExportOption(
                icon: icon.icShare.svg(
                  width: 22.w,
                  height: 22.w,
                ),
                title: locale.shareFile,
                onTap: () => navigator.pop(ExportAction.share),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExportOption extends StatelessWidget {
  const _ExportOption({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final Widget icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CommonContainer(
        borderRadius: 20.r,
        borderColor: color.button.bgSecondary,
        bgColor: color.button.bgSub,
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
          child: Row(
            children: [
              icon,
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  title,
                  style: textStyle.body.sfMBody16.copyWith(
                    color: color.textColors.textGrey800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
