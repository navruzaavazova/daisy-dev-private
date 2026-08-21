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
/// открывается по надписи «AI Summary».
///
/// ВНИМАНИЕ: [HomeScreen] считает свои плитки собственными инлайн-загрузчиками,
/// а не этим слоем, и часть определений у него другая (работа считается за
/// неделю, встречи — «все будущие»). Пока он не переехал на те же use case'ы,
/// цифры двух экранов могут расходиться.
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
  /// Держит по сводке на лепесток и решает, когда какую грузить: активный
  /// лепесток плюс соседи, пересчёт на смене суток и на возврате в приложение.
  final DashboardPetalsController _petalsController =
      GetIt.instance<DashboardPetalsController>();

  @override
  void initState() {
    super.initState();
    _petalsController.addListener(_onPetalsChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadProfile();
      _loadCategoryStats();
      _petalsController.start();
      _loadHomeSummary();
      _initPushAndAppleSync();
    });
  }

  @override
  void dispose() {
    _petalsController.removeListener(_onPetalsChanged);
    _petalsController.dispose();
    super.dispose();
  }

  void _onPetalsChanged() {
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

  /// Дашборд сам эти цифры не рисует — прогревает bloc для [HomeScreen], куда
  /// пользователь уходит по «AI Summary».
  void _loadCategoryStats() {
    final week = DashboardWindows.week(DateTime.now());
    context.read<CategoryStatsBloc>().add(SetCategoryStatsEvent(startTime: week.start, endTime: week.end));
  }

  void _refreshOnReturn() {
    _loadProfile();
    _loadCategoryStats();
    // Пересчитывает активный лепесток и соседей, а если пока нас не было
    // сменились сутки — сбрасывает все сводки: карточка с подписью «Today»,
    // посчитанная вчера, хуже пустой.
    _petalsController.refresh();
    _loadHomeSummary();
  }

  /// Порядок на ободе задаётся самим [DashboardPetal] — раньше он дублировался
  /// в двух списках, которые надо было держать в одном порядке руками.
  ///
  /// Заполнение лепестка берётся из той же сводки, что кормит кольцо над ним:
  /// до этого здесь стояли фиксированные дроби (5%, 50%, 65%…), и как только
  /// кольцо начало показывать настоящий процент, лепесток под ним противоречил
  /// ему для той же категории. Нерешённый лепесток остаётся пустым — своего
  /// честного значения у него ещё нет, а придумывать нельзя.
  List<PetalData> _petals(BuildContext context) {
    return [
      for (final petal in DashboardPetal.values)
        PetalData(
          color: petal.petalFill,
          backColor: petal.petalBack,
          progress: _petalFill(petal),
          icon: petal.flowerImage.image(fit: BoxFit.contain),
          label: petal.label(context),
        ),
    ];
  }

  double _petalFill(DashboardPetal petal) {
    final percent = _petalsController.summaryFor(petal).overview.percent;
    return ((percent ?? 0) / 100).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final icons = Assets.icons;
    final now = DateTime.now();

    final profile = context.watch<GetProfileInfoBloc>().state.profile;
    final profilePhoto = profile?.profilePicture ?? '';

    // Обе карточки живут от сводки верхнего лепестка. Ни одна из них не знает,
    // какая это категория: заголовок, три слота и кольцо приходят готовыми.
    final petal = _petalsController.active;
    final summary = _petalsController.activeSummary;

    return Updater(
      onResume: _refreshOnReturn,
      child: Scaffold(
        backgroundColor: colors.bgColors.bgWeak50,
        body: SafeArea(
          bottom: false,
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
                            const ProBadge.compact(),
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
                        // Вход на страницу AI-саммари — тот же виджет, что в
                        // шапке [HomeScreen]. Expanded вместо Spacer: FittedBox
                        // масштабирует текст только внутри заданной ширины, а с
                        // одним Spacer'ом длинное приветствие вылезало из Row.
                        Expanded(
                          child: AiSummaryEntry(
                            onTap: () => widget.router.navigateToAiSummary(context),
                            style: textStyles.heading.cDMHead24,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    TasksSummaryCard(
                      title: summary.title,
                      metrics: PetalStatIcons.toMetrics(summary.stats),
                      onOpen: () => petal.navigate(context, widget.router),
                    ),
                    SizedBox(height: 10.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9.0),
                      child: TicketOverviewCard(
                        title: summary.overview.title,
                        subtitle: summary.overview.subtitle,
                        // Категории без обороняемого числа отдают null — кольцо
                        // рисует пустую дорожку и прочерк вместо выдуманного нуля.
                        percent: summary.overview.percent,
                        color: petal.accent(context),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 15.h),
              Expanded(
                child: PetalFlower(
                  petals: _petals(context),
                  onPetalTap: (index) =>
                      DashboardPetal.fromIndex(index).navigate(context, widget.router),
                  onSelectedChanged: (index) {
                    HapticFeedback.selectionClick();
                    // Контроллер сам решит, что грузить: новый активный
                    // лепесток и его соседей, уже загруженное — не трогает.
                    _petalsController.onPetalChanged(index);
                  },
                  // Из макета: лепесток максимум 148×113, короткая сторона
                  // масштабируется по дизайн-сетке.
                  maxPetalWidth: 113.w,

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
