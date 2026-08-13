import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';
// Узкий импорт: полный barrel subscription экспортирует extension `appLocale`.
import 'package:subscription/revenue_cat/revenue_cat.dart';

/// Отчёты с гейтом по подписке:
/// * Pro/Trial — сам отчёт ([ReportContent]) с данными из бэка;
/// * никогда не подписывался — промо «Welcome to Daisy Reports» плюс шит;
/// * доступ был и кончился — шит поверх макета отчёта: человеку уже не нужен
///   рассказ, ему показываем, что именно он потерял.
class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.router});

  final ReportRouter router;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  /// Один показ на заход: без этого шит переоткрывался бы на каждом ребилде
  /// блока подписки.
  bool _unlockSheetShown = false;

  void _maybeShowUnlockSheet(ProStatus plan) {
    if (_unlockSheetShown || plan.isPro) return;

    _unlockSheetShown = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _showUnlockSheet();
    });
  }

  /// Отказался от подписки — на любом шаге уходим на главный: отчётов у него
  /// всё равно нет, а под шитом только заглушка.
  Future<void> _showUnlockSheet() async {
    // Прозрачный фон и никакого shape: карточка со скруглениями по всем углам
    // и с отступами рисуется внутри самого шита — иначе он прилипнет к краям.
    final wantsToSubscribe = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => _UnlockReportsSheet(
        onSubscribe: () => Navigator.of(sheetContext).pop(true),
        onClose: () => Navigator.of(sheetContext).pop(false),
      ),
    );

    if (!mounted) return;

    if (wantsToSubscribe != true) {
      widget.router.navigateToHome(context);
      return;
    }

    // Успешная покупка уводит на экран результата и перерисует этот экран в
    // настоящий отчёт; отмена на пейволе равносильна закрытию шита.
    final result = await showDaisyPaywall(context);
    if (!mounted || result.isSuccessfulPurchase) return;

    widget.router.navigateToHome(context);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.reportsLocale;
    final icon = Assets.icons;

    return BlocBuilder<RevenueCatBloc, RevenueCatState>(
      buildWhen: (previous, current) => previous.plan != current.plan || previous.status != current.status,
      builder: (context, state) {
        if (state.status == Statuses.initial) {
          return Scaffold(
            backgroundColor: color.bgColors.bgSub,
            body: Center(
              child: CircularProgressIndicator(color: color.button.bgSecondary),
            ),
          );
        }

        // Новый макет отчётов. Старый экран с данными и PDF-экспортом жив в
        // [ReportContent] — вернуть его можно заменой одной этой строки.
        if (!state.plan.isPro) return ReportsOverviewScreen(router: widget.router);

        _maybeShowUnlockSheet(state.plan);

        // Тому, у кого доступ уже был, рассказывать про фичу поздно — под шитом
        // показываем макет самого отчёта, чтобы было видно, что закрылось.
        final hadAccess = state.plan.hadAccess;

        return Scaffold(
          backgroundColor: hadAccess ? color.bgColors.bgDeepJungleGreen : color.bgColors.bgWhite,
          appBar: MainTopBar(
            title: locale.reportsTitle,
            icon: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14.5,
                vertical: 14.5,
              ),
              child: icon.icShare.svg(
                height: 24.h,
                width: 24.w,
              ),
            ),
          ),
          body: hadAccess ? const _ReportsTeaser() : const _ReportsWelcome(),
        );
      },
    );
  }
}

class _ReportsWelcome extends StatelessWidget {
  const _ReportsWelcome();

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    final image = Assets.images;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
                width: 173.w,
                height: 173.w,
                padding: EdgeInsets.only(top: 20.h, bottom: 20.h, left: 12.w, right: 20.w),
                decoration: BoxDecoration(
                  color: color.bgColors.bgSub,
                  borderRadius: BorderRadius.circular(32.r),
                ),
                alignment: Alignment.center,
                child: image.relax.image()),
            SizedBox(height: 40.h),
            Text(
              locale.reportsWelcomeTitle,
              textAlign: TextAlign.center,
              style: textStyle.heading.cDSBHead36,
            ),
            SizedBox(height: 20.h),
            Text(
              locale.reportsWelcomeDescription,
              textAlign: TextAlign.center,
              style: textStyle.body.sfRBody16.copyWith(
                color: color.textColors.textSub600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Макет отчёта без данных: те же карточки и та же вёрстка, что у настоящего
/// [ReportContent], но вместо цифр — плашки. Живёт под шитом «Unlock Reports»,
/// поэтому интерактивным быть не должен.
class _ReportsTeaser extends StatelessWidget {
  const _ReportsTeaser();

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return IgnorePointer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Переключатель периодов.
            _TeaserBlock(height: 31.h, width: double.infinity, radius: 20.r),
            SizedBox(height: 16.h),
            // Круги категорий.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                4,
                (_) => _TeaserBlock(height: 56.w, width: 56.w, radius: 56.w),
              ),
            ),
            SizedBox(height: 20.h),
            _TeaserCard(height: 120.h, color: color),
            SizedBox(height: 10.h),
            _TeaserCard(height: 72.h, color: color),
            SizedBox(height: 10.h),
            _TeaserCard(height: 72.h, color: color),
            SizedBox(height: 10.h),
            _TeaserCard(height: 140.h, color: color),
          ],
        ),
      ),
    );
  }
}

class _TeaserCard extends StatelessWidget {
  const _TeaserCard({required this.height, required this.color});

  final double height;
  final AppThemeColors color;

  @override
  Widget build(BuildContext context) {
    return CommonContainer(
      borderRadius: 15.r,
      borderColor: color.containerColors.greenBorderColor.withValues(alpha: 0.7),
      bgColor: color.containerColors.bgColor,
      width: double.infinity,
      height: height,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _TeaserBlock(height: 12.h, width: 140.w, radius: 6.r),
            _TeaserBlock(height: 12.h, width: 90.w, radius: 6.r),
          ],
        ),
      ),
    );
  }
}

class _TeaserBlock extends StatelessWidget {
  const _TeaserBlock({
    required this.height,
    required this.width,
    required this.radius,
  });

  final double height;
  final double width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color.textColors.textWhite.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class _UnlockReportsSheet extends StatelessWidget {
  const _UnlockReportsSheet({
    required this.onSubscribe,
    required this.onClose,
  });

  final VoidCallback onSubscribe;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;
    final icon = Assets.icons;

    return SafeArea(
      top: false,
      // Внешний отступ — карточка «висит» над краями экрана, как диалог.
      child: Padding(
        padding: EdgeInsets.fromLTRB(11.w, 0, 11.w, 11.h),
        child: Container(
          decoration: BoxDecoration(
            color: color.bgColors.bgSub,
            borderRadius: BorderRadius.circular(35.r),
          ),
          padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 13.h),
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
                          locale.unlockReportsTitle,
                          style: textStyle.body.cDSBBody18.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          locale.unlockReportsSubtitle,
                          style: textStyle.body.sfRBody12.copyWith(
                            color: color.textColors.textGrey900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: onClose,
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
              Text(
                locale.unlockReportsDescription,
                style: textStyle.body.sfRBody16.copyWith(
                  color: color.textColors.textSub600,
                ),
              ),
              SizedBox(height: 28.h),
              CustomButton(
                onPressed: onSubscribe,
                borderRadius: 40.r,
                buttonColor: color.button.bgDark200,
                height: 71.h,
                width: double.infinity,
                child: Center(
                  child: Text(
                    locale.subscribeCta,
                    style: textStyle.body.sfMBody20.copyWith(
                      color: color.textColors.textWhite,
                    ),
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
