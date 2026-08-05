import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
// Узкие импорты вместо barrel `package:main/main.dart`: models — самый нижний
// слой фичи, самоимпорт барреля создал бы цикл.
import 'package:main/home/presentation/controller/dashboard_metrics_controller.dart';
import 'package:main/home/presentation/router/home_router.dart';

/// Один слот метрики в [TasksSummaryCard]: лейбл и иконка статичны для
/// категории, значение считается из снапшота.
typedef CategoryMetric = ({String label, String value, SvgGenImage icon});

/// Снимок динамических данных дашборда, собирается один раз за build экрана.
///
/// Health не живёт в [DashboardMetricsController] (его считает CategoryStatsBloc
/// прямо на экране), поэтому его числа едут отдельными полями.
typedef DashboardSnapshot = ({
  DashboardMetricsController metrics,
  int healthDone,
  int healthTotal,
  double healthPercent,
});

/// Контент двух верхних карточек дашборда + навигация — по одному подклассу на
/// лепесток цветка.
///
/// Индекс в [all] == индексу лепестка в `DashboardScreen._petals`; порядок
/// (work, health, relax, family, finance) менять только синхронно с ним.
///
/// Значения и лейблы метрик для всех категорий, кроме work, — заглушки из
/// доступных данных, пока дизайн не назовёт финальные.
sealed class DashboardCategory {
  const DashboardCategory();

  static const List<DashboardCategory> all = [
    WorkCategory(),
    HealthCategory(),
    RelaxCategory(),
    FamilyCategory(),
    FinanceCategory(),
  ];

  static const String empty = '—';

  // TasksSummaryCard.
  String title(DashboardSnapshot data);

  String? get subtitle;

  /// Ровно три элемента — карточка рассчитана на три слота.
  List<CategoryMetric> metrics(DashboardSnapshot data);

  // TicketOverviewCard.
  String get ticketTitle;

  String get ticketSubtitle;

  double ticketPercent(DashboardSnapshot data);

  /// Цвет кольца из Dash-палитры — в тон лепестку категории.
  Color accent(BuildContext context);

  void navigate(BuildContext context, HomeRouter router);
}

final class WorkCategory extends DashboardCategory {
  const WorkCategory();

  @override
  String title(DashboardSnapshot data) {
    final total = data.metrics.workTotal;
    return 'You Have $total ${total == 1 ? 'Task' : 'Tasks'}';
  }

  @override
  String? get subtitle => null;

  /// [Priority] и [Timing] — прочерки: фид `TaskStatsUseCase` отдаёт только
  /// completed/notCompleted/total, источника под них пока нет.
  @override
  List<CategoryMetric> metrics(DashboardSnapshot data) {
    final icons = Assets.icons;
    final m = data.metrics;
    return [
      (label: 'Status', value: '${m.workDone}/${m.workTotal} Today', icon: icons.ndClock),
      (label: 'Priority', value: DashboardCategory.empty, icon: icons.ndFlag),
      (label: 'Timing', value: DashboardCategory.empty, icon: icons.ndCalendar),
    ];
  }

  @override
  String get ticketTitle => 'Ticket Overview';

  @override
  String get ticketSubtitle => 'Your weekly work progress.';

  @override
  double ticketPercent(DashboardSnapshot data) => data.metrics.workDonePercent;

  @override
  Color accent(BuildContext context) => context.themes.colors.button.orangeDash;

  @override
  void navigate(BuildContext context, HomeRouter router) => router.navigateToWork(context);
}

final class HealthCategory extends DashboardCategory {
  const HealthCategory();

  @override
  String title(DashboardSnapshot data) {
    final total = data.healthTotal;
    return 'You Have $total ${total == 1 ? 'Activity' : 'Activities'}';
  }

  @override
  String? get subtitle => null;

  // TODO(design): финальные лейблы придут из макета — заменить строки здесь.
  @override
  List<CategoryMetric> metrics(DashboardSnapshot data) {
    final icons = Assets.icons;
    return [
      (label: 'Status', value: '${data.healthDone}/${data.healthTotal} Done', icon: icons.ndClock),
      (label: 'Progress', value: '${data.healthPercent.round()}%', icon: icons.ndFlag),
      (label: 'Period', value: 'This Week', icon: icons.ndCalendar),
    ];
  }

  @override
  String get ticketTitle => 'Health Overview';

  @override
  String get ticketSubtitle => 'Your weekly health progress.';

  @override
  double ticketPercent(DashboardSnapshot data) => data.healthPercent;

  @override
  Color accent(BuildContext context) => context.themes.colors.button.redDash;

  @override
  void navigate(BuildContext context, HomeRouter router) => router.navigateToHealth(context: context, isNewUser: false);
}

final class RelaxCategory extends DashboardCategory {
  const RelaxCategory();

  @override
  String title(DashboardSnapshot data) => 'You Have ${data.metrics.relaxLeftMinutes} Min Left';

  @override
  String? get subtitle => null;

  // TODO(design): финальные лейблы придут из макета — заменить строки здесь.
  @override
  List<CategoryMetric> metrics(DashboardSnapshot data) {
    final icons = Assets.icons;
    final m = data.metrics;
    return [
      (
        label: 'Goal',
        value: m.relaxGoalMinutes > 0 ? '${m.relaxGoalMinutes} Min' : DashboardCategory.empty,
        icon: icons.ndClock
      ),
      (label: 'Progress', value: '${m.relaxPercent.round()}%', icon: icons.ndFlag),
      (label: 'Period', value: 'This Week', icon: icons.ndCalendar),
    ];
  }

  @override
  String get ticketTitle => 'Relax Overview';

  @override
  String get ticketSubtitle => 'Your weekly relax progress.';

  @override
  double ticketPercent(DashboardSnapshot data) => data.metrics.relaxPercent;

  @override
  Color accent(BuildContext context) => context.themes.colors.button.blueDash;

  @override
  void navigate(BuildContext context, HomeRouter router) => router.navigateToLeisure(context);
}

final class FamilyCategory extends DashboardCategory {
  const FamilyCategory();

  @override
  String title(DashboardSnapshot data) {
    final meetups = data.metrics.familyMeetups;
    return 'You Have $meetups ${meetups == 1 ? 'Meetup' : 'Meetups'}';
  }

  @override
  String? get subtitle => null;

  // TODO(design): финальные лейблы придут из макета — заменить строки здесь.
  @override
  List<CategoryMetric> metrics(DashboardSnapshot data) {
    final icons = Assets.icons;
    final m = data.metrics;
    return [
      (label: 'Meetups', value: '${m.familyMeetups} Upcoming', icon: icons.ndClock),
      (label: 'Progress', value: '${m.familyPercent.round()}%', icon: icons.ndFlag),
      (label: 'Period', value: 'This Week', icon: icons.ndCalendar),
    ];
  }

  @override
  String get ticketTitle => 'Family Overview';

  @override
  String get ticketSubtitle => 'Your weekly family progress.';

  @override
  double ticketPercent(DashboardSnapshot data) => data.metrics.familyPercent;

  @override
  Color accent(BuildContext context) => context.themes.colors.button.greenDash;

  @override
  void navigate(BuildContext context, HomeRouter router) => router.navigateToFamily(context);
}

final class FinanceCategory extends DashboardCategory {
  const FinanceCategory();

  @override
  String title(DashboardSnapshot data) {
    final goals = data.metrics.financeGoalCount;
    return 'You Have $goals ${goals == 1 ? 'Goal' : 'Goals'}';
  }

  @override
  String? get subtitle => null;

  // TODO(design): финальные лейблы придут из макета — заменить строки здесь.
  @override
  List<CategoryMetric> metrics(DashboardSnapshot data) {
    final icons = Assets.icons;
    final m = data.metrics;
    return [
      (label: 'Goals', value: '${m.financeGoalCount} Active', icon: icons.ndClock),
      (label: 'Progress', value: '${m.financePercent.round()}%', icon: icons.ndFlag),
      (
        label: 'Left',
        value: m.financeLeft > 0 ? m.financeLeft.round().toString() : DashboardCategory.empty,
        icon: icons.ndCalendar
      ),
    ];
  }

  @override
  String get ticketTitle => 'Finance Overview';

  @override
  String get ticketSubtitle => 'Your weekly finance progress.';

  @override
  double ticketPercent(DashboardSnapshot data) => data.metrics.financePercent;

  @override
  Color accent(BuildContext context) => context.themes.colors.button.purpleDash;

  @override
  void navigate(BuildContext context, HomeRouter router) => router.navigateToFinance(context);
}
