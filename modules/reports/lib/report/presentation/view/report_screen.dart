import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';
// Узкий импорт: полный barrel subscription экспортирует extension `appLocale`.
import 'package:subscription/revenue_cat/revenue_cat.dart';

/// Гейт по подписке для отчётов.
///
/// Free видит, что функция платная (и почему именно — просто бесплатный тариф
/// или сгоревший триал), Pro/Trial — пока заглушку: сам отчёт лежит в
/// [ReportContent] и включится, когда фича будет готова.
class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key, required this.router});

  final ReportRouter router;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return BlocBuilder<RevenueCatBloc, RevenueCatState>(
      buildWhen: (previous, current) => previous.plan != current.plan || previous.status != current.status,
      builder: (context, state) {
        if (state.status == Statuses.initial) {
          return Scaffold(
            backgroundColor: colors.bgColors.bgDeepJungleGreen,
            body: Center(
              child: CircularProgressIndicator(color: colors.button.bgSecondary),
            ),
          );
        }

        return _ReportPlaceholder(plan: state.plan);
      },
    );
  }
}

class _ReportPlaceholder extends StatelessWidget {
  const _ReportPlaceholder({required this.plan});

  final ProStatus plan;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = context.reportsLocale;
    final icons = Assets.icons;

    final isPro = plan.isPro;
    final title = switch ((isPro, plan.trialExpired)) {
      (true, _) => locale.reportProTitle,
      (false, true) => locale.reportTrialEndedTitle,
      (false, false) => locale.reportFreeTitle,
    };
    final description = switch ((isPro, plan.trialExpired)) {
      (true, _) => locale.reportProDescription,
      (false, true) => locale.reportTrialEndedDescription,
      (false, false) => locale.reportFreeDescription,
    };

    return Scaffold(
      backgroundColor: colors.bgColors.bgDeepJungleGreen,
      appBar: MainTopBar(title: locale.historyReports),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              (isPro ? icons.aiReports : icons.iconLock).svg(
                width: 72.w,
                height: 72.h,
              ),
              SizedBox(height: 24.h),
              Text(
                title,
                textAlign: TextAlign.center,
                style: textStyles.body.cDSBBody24.copyWith(
                  color: colors.textColors.textWhite,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                description,
                textAlign: TextAlign.center,
                style: textStyles.body.sfRBody16.copyWith(
                  color: colors.textColors.textWhite.withValues(alpha: 0.7),
                ),
              ),
              if (!isPro) ...[
                SizedBox(height: 32.h),
                CustomButton(
                  onPressed: () => openDaisySubscription(context),
                  borderRadius: 15.r,
                  buttonColor: colors.button.bgPrimary,
                  height: 54.h,
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      locale.reportUpgradeCta,
                      style: textStyles.body.sfMBody20.copyWith(
                        color: colors.textColors.textWarmBlack,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
