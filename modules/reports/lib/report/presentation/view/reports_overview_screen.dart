import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:reports/reports.dart';
import 'package:shimmer/shimmer.dart';

/// Светлый экран отчётов из нового макета: категории идут секциями сверху вниз,
/// каждая со своим набором плиток.
///
/// Все четыре секции приезжают одним запросом [ReportsOverviewBloc], поэтому и
/// переключатель периода один на весь экран.
class ReportsOverviewScreen extends StatefulWidget {
  const ReportsOverviewScreen({super.key, required this.router});

  final ReportRouter router;

  @override
  State<ReportsOverviewScreen> createState() => _ReportsOverviewScreenState();
}

class _ReportsOverviewScreenState extends State<ReportsOverviewScreen> {
  /// Период, с которого открывается экран.
  static const ReportPeriod _initialPeriod = ReportPeriod.overall;

  @override
  void initState() {
    super.initState();
    _fetch(_initialPeriod);
  }

  void _fetch(ReportPeriod period) {
    context.read<ReportsOverviewBloc>().add(FetchReportsOverviewEvent(period: period));
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.reportsLocale;
    final icon = Assets.icons;

    return DecoratedBox(
      // Мятная подсветка вверху экрана: под шапкой, поэтому градиент навешен
      // на весь экран, а не на тело скролла.
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: color.containerColors.bgGradient,
          stops: const [0, 0.25],
        ),
      ),
      child: Scaffold(
        backgroundColor: color.colorTransparent.transparent,
        appBar: MainTopBar(
          title: locale.reportsTitle,
          onBackPressed: () => widget.router.back(context),
          icon: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.5.w, vertical: 15.5.h),
            child: icon.icShare.svg(
              height: 22.h,
              width: 22.w,
            ),
          ),
        ),
        body: SingleChildScrollView(
          // Нижний отступ — просто воздух в конце списка: запас под шит
          // ассистента больше не нужен.
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OverviewSegmentedControl(
                segments: [locale.overall, locale.weekly, locale.monthly],
                initialIndex: _initialPeriod.segmentIndex,
                onSegmentChosen: (index) => _fetch(ReportPeriod.fromSegmentIndex(index)),
              ),
              SizedBox(height: 20.h),
              BlocBuilder<ReportsOverviewBloc, ReportsOverviewState>(
                builder: (context, state) => _Body(
                  state: state,
                  onRetry: () => _fetch(state.period),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Тело экрана под переключателем периодов.
///
/// Вёрстка секций одна на все состояния — меняются только цифры внутри и
/// «обёртка» сверху. Так переключение периода не схлопывает экран в спиннер и
/// не заставляет скролл прыгать.
class _Body extends StatelessWidget {
  const _Body({required this.state, required this.onRetry});

  final ReportsOverviewState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final failure = state.error;

    // Данных нет вообще и запрос упал — показывать поверх нечего, отдаём
    // полноценный экран ошибки с ретраем.
    if (failure != null && state.report == null) {
      return Padding(
        padding: EdgeInsets.only(top: 40.h),
        child: FailureView(failure: failure, onRetry: onRetry),
      );
    }

    final sections = _Sections(report: state.report);

    if (state.status.isLoading) {
      return _ShimmerOverlay(child: sections);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state.hasStaleData) ...[
          _RefreshFailedBanner(onRetry: onRetry),
          SizedBox(height: 16.h),
        ],
        sections,
      ],
    );
  }
}

class _Sections extends StatelessWidget {
  const _Sections({required this.report});

  /// Зазор между секциями категорий.
  static const double _sectionGap = 32;

  final ReportsOverviewModel? report;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WorkOverviewSection(work: report?.work),
        SizedBox(height: _sectionGap.h),
        HealthOverviewSection(health: report?.health),
        SizedBox(height: _sectionGap.h),
        RelaxationOverviewSection(
          relaxation: report?.relaxation,
          periodEnd: report?.endDate,
        ),
        SizedBox(height: _sectionGap.h),
        FamilyOverviewSection(family: report?.family),
        SizedBox(height: _sectionGap.h),
        FinanceOverviewSection(finance: report?.finance),
      ],
    );
  }
}

/// Мерцание поверх готовой вёрстки на время загрузки.
///
/// Именно поверх, а не вместо: layout остаётся тем же, поэтому при смене
/// периода экран не дёргается, а тапы по секциям в это время не проходят.
class _ShimmerOverlay extends StatelessWidget {
  const _ShimmerOverlay({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;

    return IgnorePointer(
      child: Shimmer.fromColors(
        baseColor: color.containerColors.gray100,
        highlightColor: color.bgColors.bgWhite,
        child: child,
      ),
    );
  }
}

/// Компактная плашка «не смогли обновить» над прошлыми цифрами.
class _RefreshFailedBanner extends StatelessWidget {
  const _RefreshFailedBanner({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.reportsLocale;

    return CommonContainer(
      borderRadius: 12.r,
      borderColor: color.colorTransparent.transparent,
      bgColor: color.containerColors.gray100,
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        child: Row(
          children: [
            Expanded(
              child: Text(
                locale.reportsLoadFailed,
                style: textStyle.body.sfRBody14.copyWith(
                  color: color.textColors.textSub600,
                ),
              ),
            ),
            GestureDetector(
              onTap: onRetry,
              behavior: HitTestBehavior.opaque,
              child: Text(
                locale.retry,
                style: textStyle.body.sfMBody14.copyWith(
                  color: color.textColors.textBrand900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
