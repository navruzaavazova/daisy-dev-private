import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Экран Relaxation для нового пользователя: данных ещё нет, поэтому вместо
/// дашборда показываем промо-карусель типов отдыха и два действия — пропустить
/// или сразу добавить прошедшую активность.
///
/// Пока это чистый UI: подстановка вместо [LeisureScreen] по «пустому» стейту
/// будет прикручена отдельно.
class LeisureEmptyScreen extends StatelessWidget {
  const LeisureEmptyScreen({
    super.key,
    required this.router,
    this.onSkip,
    this.onAddPastActivity,
  });

  final LeisureRouter router;

  /// Пропустить онбординг досуга. Пока не задан — кнопка просто уводит назад.
  final VoidCallback? onSkip;

  /// Добавить прошедшую активность. По умолчанию — тот же флоу, что и микрофон.
  final VoidCallback? onAddPastActivity;

  static const double _horizontalPadding = 20;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

    void openRelaxFlow() => router.navigateToRelaxInteraction(context);

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.relaxation,
        isNotificationEnabled: true,
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: _horizontalPadding.w),
          child: Column(
            children: [
              Text(
                locale.relaxationIs,
                textAlign: TextAlign.center,
                textDirection: TextDirection.ltr,
                style: textStyle.body.sfRBody18.copyWith(
                  fontSize: 20.sp,
                  color: colors.textColors.textGrey800,
                  // height: 1.4,
                ),
              ),
              SizedBox(height: 28.h),
              const RelaxationIntroCarousel(),
              const Spacer(),
              CustomButton(
                onPressed: onSkip ?? () => router.navigateToBack(context),
                width: double.infinity,
                height: 71.h,
                borderRadius: 40.r,
                buttonColor: colors.bgColors.bgWhite,
                borderColor: colors.button.strokeSoft200,
                child: Text(
                  locale.skip,
                  style: textStyle.body.sfRBody18.copyWith(
                    color: colors.textColors.textDark200,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              PrimarySolidButton(
                onPressed: onAddPastActivity ?? openRelaxFlow,
                label: locale.addPastActivity,
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}
