import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
// Узкие импорты вместо barrel `package:main/main.dart`: models — самый нижний
// слой фичи, самоимпорт барреля создал бы цикл.
import 'package:main/dashboard/domain/models/dashboard_petal.dart';
import 'package:main/dashboard/domain/models/petal_stat.dart';
import 'package:main/home/presentation/router/home_router.dart';
import 'package:main/localization/locale.dart';

/// Один слот метрики в [TasksSummaryCard]: лейбл и значение приходят из
/// сводки лепестка, иконка статична для позиции слота.
typedef CategoryMetric = ({String label, String value, SvgGenImage icon});

/// Чисто визуальная часть лепестка: цвет кольца, иконки слотов и переход.
///
/// Всё, что было в этом файле раньше — заголовки, лейблы, значения, проценты —
/// уехало в domain: лейблы для Health меняются в рантайме, а прочерки и
/// состояния слотов должны быть тестируемы без виджетов. Здесь остаётся только
/// то, что без [BuildContext] не имеет смысла.
extension DashboardPetalUi on DashboardPetal {
  /// Цвет кольца из Dash-палитры — в тон лепестку категории.
  Color accent(BuildContext context) {
    final colors = context.themes.colors.button;
    return switch (this) {
      DashboardPetal.work => colors.orangeDash,
      DashboardPetal.health => colors.redDash,
      DashboardPetal.relax => colors.blueDash,
      DashboardPetal.family => colors.greenDash,
      DashboardPetal.finance => colors.purpleDash,
    };
  }

  /// Слой заполнения лепестка (front) — как в макете.
  Color get petalFill => switch (this) {
        DashboardPetal.work => const Color(0xFFF89C41).withValues(alpha: 0.2),
        DashboardPetal.health => const Color(0xFFE193B2),
        DashboardPetal.relax => const Color(0xFFA1BEF0).withValues(alpha: 0.3),
        DashboardPetal.family => const Color(0xFFA5DBAB),
        DashboardPetal.finance => const Color(0xFFB68EEA),
      };

  /// Бледная чаша под заполнением (back).
  Color get petalBack => switch (this) {
        DashboardPetal.work => const Color(0xffff7e00).withValues(alpha: 0.14),
        DashboardPetal.health => const Color(0xFFF08AB9),
        DashboardPetal.relax => const Color(0xff3680FF).withValues(alpha: 0.14),
        DashboardPetal.family => const Color(0xff54C756).withValues(alpha: 0.14),
        DashboardPetal.finance => const Color(0xff9D50FF).withValues(alpha: 0.10),
      };

  AssetGenImage get flowerImage {
    final images = Assets.images;
    return switch (this) {
      DashboardPetal.work => images.workFlower,
      DashboardPetal.health => images.heartFlower,
      DashboardPetal.relax => images.relaxFlower,
      DashboardPetal.family => images.familyFlower,
      DashboardPetal.finance => images.financeFlower,
    };
  }

  /// Название категории для screen reader'а.
  String label(BuildContext context) {
    final locale = context.mainLocale;
    return switch (this) {
      DashboardPetal.work => locale.work,
      DashboardPetal.health => locale.health,
      DashboardPetal.relax => locale.relax,
      DashboardPetal.family => locale.family,
      DashboardPetal.finance => locale.finance,
    };
  }

  void navigate(BuildContext context, HomeRouter router) {
    switch (this) {
      case DashboardPetal.work:
        router.navigateToWork(context);
      case DashboardPetal.health:
        router.navigateToHealth(context: context, isNewUser: false);
      case DashboardPetal.relax:
        router.navigateToLeisure(context);
      case DashboardPetal.family:
        router.navigateToFamily(context);
      case DashboardPetal.finance:
        router.navigateToFinance(context);
    }
  }
}

/// Иконки трёх слотов — по позиции, не по категории: карточка одинаковая для
/// всех лепестков, меняется только содержимое.
abstract final class PetalStatIcons {
  static List<SvgGenImage> get bySlot => [
        Assets.icons.ndClock,
        Assets.icons.ndFlag,
        Assets.icons.ndCalendar,
      ];

  /// Сводка → то, что ест [TasksSummaryCard].
  static List<CategoryMetric> toMetrics(List<PetalStat> stats) {
    final icons = bySlot;
    return [
      for (var i = 0; i < stats.length; i++)
        (label: stats[i].label, value: stats[i].value, icon: icons[i]),
    ];
  }
}
