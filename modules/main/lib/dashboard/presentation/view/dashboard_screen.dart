import 'package:account/account.dart';
import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:main/main.dart';
import 'package:notification/notification.dart';
// Узкий импорт: полный barrel subscription экспортирует extension `appLocale`,
// который конфликтует с одноимённым из account.
import 'package:subscription/revenue_cat/revenue_cat.dart';

/// Главный экран: карточки сверху и вращающийся цветок категорий снизу.
///
/// Корень залогиненного приложения, поэтому здесь же инициализируются push и
/// синк Apple-календаря. Старый [HomeScreen] с AI-саммари остался вторичным —
/// открывается по надписи «AI Summary» и считает проценты тем же
/// [DashboardMetricsController], чтобы цифры на двух экранах не разъезжались.
///
/// Скролла здесь нет намеренно — вертикальный скролл конкурировал бы с
/// вращением цветка за один и тот же жест.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.router});

  final HomeRouter router;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardMetricsController _metrics = DashboardMetricsController();

  /// Индекс лепестка в верхнем слоте цветка; от него живут обе карточки.
  /// 0 == work — совпадает со стартовой позицией [PetalFlower].
  int _selectedPetal = 0;

  @override
  void initState() {
    super.initState();
    _metrics.addListener(_onMetricsChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadProfile();
      _loadCategoryStats();
      _metrics.loadAll();
      _loadHomeSummary();
      _initPushAndAppleSync();
    });
  }

  @override
  void dispose() {
    _metrics.removeListener(_onMetricsChanged);
    _metrics.dispose();
    super.dispose();
  }

  void _onMetricsChanged() {
    if (mounted) setState(() {});
  }

  void _loadProfile() {
    context.read<GetProfileInfoBloc>().add(SetGetProfileInfoEvent());
  }

  /// Префетч AI-саммари: сам дашборд его не рисует, но генерация долгая, и к
  /// моменту перехода на [HomeScreen] текст уже готов. Имя только настраивает
  /// тон модели, так что незагруженный профиль здесь безвреден.
  void _loadHomeSummary() {
    final firstName = context.read<GetProfileInfoBloc>().state.profile?.firstName;
    context.read<HomeSummaryBloc>().add(LoadHomeSummary(firstName: firstName));
  }

  /// Инициализация push и синк Apple-календаря живут на корневом экране —
  /// сюда пользователь попадает первым после логина.
  Future<void> _initPushAndAppleSync() async {
    final pushService = GetIt.instance<PushNotificationService>();
    await pushService.init();
    if (!mounted) return;
    final syncService = AppleSyncService(
      eventsBloc: context.read<GetEventsListBloc>(),
      appleBloc: context.read<GetAppleEventsBloc>(),
      createBloc: context.read<CreateEventBloc>(),
    );
    syncService.syncAppleEvents();
  }

  void _loadCategoryStats() {
    final week = DashboardMetricsController.thisWeek;
    context.read<CategoryStatsBloc>().add(SetCategoryStatsEvent(startTime: week.start, endTime: week.end));
  }

  void _refreshOnReturn() {
    _loadProfile();
    _loadCategoryStats();
    _metrics.loadAll();
    _loadHomeSummary();
  }

  /// Порядок совпадает с раскладкой макета: сверху по часовой — работа,
  /// здоровье, отдых, семья, финансы. Индекс лепестка = индекс в
  /// [DashboardCategory.all]; менять порядки только синхронно.
  List<PetalData> _petals(BuildContext context, double healthPercent) {
    final colors = context.themes.colors.button;
    final images = Assets.images;
    final locale = context.mainLocale;

    // Иконка на пластине в тон лепестка: скруглённый квадрат с градиентом и
    // осветлённым бордером, как в макете.
    Widget icon(AssetGenImage image, Color color) => image.image(fit: BoxFit.contain);

    // color — слой заполнения (front), backColor — чаша (back); оба из
    // Dash-палитры темы.
    return [
      PetalData(
        color: Color(0xFFF89C41).withValues(alpha: 0.2),
        backColor: Color(0xffff7e00).withValues(alpha: 0.14),
        progress: 5 / 100,
        icon: icon(images.workFlower, colors.orangeDash),
        label: locale.work,
      ),
      PetalData(
        color: Color(0xFFE193B2),
        backColor: Color(0xFFF08AB9),
        progress: 50 / 100,
        icon: icon(images.heartFlower, colors.redDash),
        label: locale.health,
      ),
      PetalData(
        color: Color(0xFFA1BEF0).withValues(alpha: 0.3),
        backColor: Color(0xff3680FF).withValues(alpha: 0.14),
        progress: 65 / 100,
        icon: icon(images.relaxFlower, colors.blueDash),
        label: locale.relax,
      ),
      PetalData(
        color: Color(0xFFA5DBAB),
        backColor: Color(0xff54C756).withValues(alpha: 0.14),
        progress: 30 / 100,
        icon: icon(images.familyFlower, colors.greenDash),
        label: locale.family,
      ),
      PetalData(
        color: Color(0xFFB68EEA),
        backColor: Color(0xff9D50FF).withValues(alpha: 0.10),
        progress: 10 / 100,
        icon: icon(images.financeFlower, colors.purpleDash),
        label: locale.finance,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final icons = Assets.icons;
    final now = DateTime.now();

    final profile = context.watch<GetProfileInfoBloc>().state.profile;
    final profilePhoto = profile?.profilePicture ?? '';

    final categoryStats =
        context.watch<CategoryStatsBloc>().state.categoryStats ?? const <CategoryStatsResponseModel>[];
    final healthStat = DashboardMetricsController.statFor(categoryStats, ['health', 'sport']);
    final healthPercent = DashboardMetricsController.percentFor(healthStat);

    final category = DashboardCategory.all[_selectedPetal];
    final categoryData = (
      metrics: _metrics,
      healthDone: healthStat?.completed ?? 0,
      healthTotal: healthStat?.total ?? 0,
      healthPercent: healthPercent,
    );

    return Updater(
      onResume: _refreshOnReturn,
      child: Scaffold(
        backgroundColor: colors.bgColors.bgWeak50,
        body: SafeArea(
          bottom: false,
          // Поля навешены на верхний блок, а не на весь экран: цветку нужна вся
          // ширина, как в макете, где кляксы уходят под края.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 8.w,
                          children: [
                            CustomAvatar(
                              size: 40.h,
                              onTap: () => widget.router.navigateToAccount(context),
                              imageUrl: profilePhoto,
                            ),
                            const ProBadge(),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              fullscreenDialog: true,
                              barrierColor: Colors.black.withValues(alpha: 0.6),
                              context: context,
                              builder: (context) => AIQuicker(
                                goBack: () => widget.router.back(context),
                                goVoice: () => widget.router.navigateToAssistant(context),
                                goHealth: () => widget.router.navigateToHealth(
                                  context: context,
                                  isNewUser: false,
                                ),
                                goFinance: () => widget.router.navigateToFinance(context),
                                goCategory: (categoryId) => widget.router.navigateToInteractionCategory(
                                  context,
                                  categoryId,
                                ),
                              ),
                            );
                          },
                          icon: icons.dashMenu.svg(width: 24, height: 24),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          DashboardFormatter.formatDayOfWeek(now),
                          style: textStyles.heading.cDSMHead30.copyWith(
                            color: colors.textColors.textBrand900,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        // Две строки вместо переноса по ширине: день с месяцем
                        // сверху, год снизу — перенос по ширине зависел бы от
                        // длины месяца и шрифта.
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DashboardFormatter.formatDayMonth(now),
                              style: textStyles.body.sfRBody12.copyWith(
                                color: colors.textColors.textBrand900,
                              ),
                            ),
                            Text(
                              '${now.year}',
                              style: textStyles.body.sfRBody12.copyWith(
                                color: colors.textColors.textBrand900,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        // Вход на старый экран с AI-саммари: сам дашборд его не
                        // показывает, но текст туда прогружается заранее.
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => widget.router.navigateToHome(context),
                            child: Text('AI Summary', style: textStyles.heading.cDMHead24),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    TasksSummaryCard(
                      title: category.title(categoryData),
                      subtitle: category.subtitle,
                      metrics: category.metrics(categoryData),
                      onOpen: () => category.navigate(context, widget.router),
                    ),
                    SizedBox(height: 12.h),
                    TicketOverviewCard(
                      title: category.ticketTitle,
                      subtitle: category.ticketSubtitle,
                      percent: category.ticketPercent(categoryData),
                      color: category.accent(context),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PetalFlower(
                  petals: _petals(context, healthPercent),
                  onPetalTap: (index) => DashboardCategory.all[index].navigate(context, widget.router),
                  onSelectedChanged: (index) {
                    HapticFeedback.selectionClick();
                    setState(() => _selectedPetal = index);
                  },
                  // Из макета: лепесток максимум 148×113, короткая сторона
                  // масштабируется по дизайн-сетке.
                  maxPetalWidth: 113.w,
                  // Расстояние от носика лепестка до центра иконки. 80 —
                  // как было при доле 0.46; меньше — иконка ближе к центру
                  // цветка, больше — к внешнему краю.
                  iconDistanceFromTip: 65.h,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Center(
                  child: AssistantFlowerButton(
                    size: 94.w,
                    onTap: () => widget.router.navigateToInteraction(context),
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
