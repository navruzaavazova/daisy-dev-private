import 'package:actions/actions.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Единая точка сборки запроса активностей досуга.
///
/// Держит вместе категорию, окно дат и размер страницы: расчёт следующей
/// страницы завязан на [pageSize], поэтому все запросы должны идти отсюда.
abstract final class LeisureActivitiesQuery {
  static const int pageSize = 20;

  static FetchActivitiesEvent event({int page = 1}) => FetchActivitiesEvent(
        categoryId: ActivityFilter.categoryId,
        page: page,
        pageSize: pageSize,
        startDate: LeisureActivitiesRange.start(),
        endDate: LeisureActivitiesRange.end(),
      );
}
