import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

/// Leisure activity list backed by [GetActivitiesBloc].
///
/// [filter] is applied on the client: the API only narrows by category
/// ([ActivityFilter.categoryId]), the sub category arrives in
/// `subCategoryDisplay`.
class LeisureActivities extends StatefulWidget {
  const LeisureActivities({
    super.key,
    required this.filter,
    this.limit,
    this.paginated = false,
    this.onActivityTap,
  });

  final ActivityFilter filter;

  /// Сколько карточек показать. `null` — все.
  final int? limit;

  /// Показывать кнопку «More» под списком, пока у выдачи есть следующая
  /// страница. Загруженные страницы остаются на экране.
  final bool paginated;

  final ValueChanged<ActivityResponseModel>? onActivityTap;

  /// Активности, прошедшие [filter].
  static List<ActivityResponseModel> filtered(
    GetActivitiesState state,
    ActivityFilter filter,
  ) {
    final results = state.activities?.results ?? const <ActivityResponseModel>[];
    return results.where((a) => filter.matches(a.subCategoryDisplay)).toList();
  }

  /// Есть ли что показать: данные загружены без ошибки и после фильтра
  /// осталась хотя бы одна карточка.
  static bool hasContent(GetActivitiesState state, ActivityFilter filter) =>
      state.status == Statuses.success && filtered(state, filter).isNotEmpty;

  @override
  State<LeisureActivities> createState() => _LeisureActivitiesState();
}

class _LeisureActivitiesState extends State<LeisureActivities> {
  bool _isLoadingMore = false;

  void _fetch({int page = 1}) =>
      context.read<GetActivitiesBloc>().add(LeisureActivitiesQuery.event(
            page: page,
          ));

  void _loadMore(int loadedCount) {
    setState(() => _isLoadingMore = true);
    // Страницу считаем от уже загруженных элементов, а не от локального
    // счётчика: иначе после retry / refresh нумерация разъедется.
    final nextPage = (loadedCount / LeisureActivitiesQuery.pageSize).ceil() + 1;
    _fetch(page: nextPage);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetActivitiesBloc, GetActivitiesState>(
      listener: (context, state) {
        if (_isLoadingMore) setState(() => _isLoadingMore = false);
      },
      builder: (context, state) {
        final loaded = state.activities?.results ?? const [];
        return switch (state.status) {
          Statuses.initial || Statuses.loading => const _ActivitiesLoading(),
          // Упавшая догрузка страницы не должна стирать уже показанные
          // карточки — разворачиваем ошибку только на пустом списке.
          Statuses.error when loaded.isEmpty => _ActivitiesError(
              failure: state.error,
              onRetry: _fetch,
            ),
          Statuses.error || Statuses.success => _buildList(state),
        };
      },
    );
  }

  Widget _buildList(GetActivitiesState state) {
    final filtered = LeisureActivities.filtered(state, widget.filter);
    final hasNextPage = state.activities?.next != null;
    // Всего загружено — до фильтра: пагинация живёт на стороне выдачи.
    final loadedCount = state.activities?.results.length ?? 0;

    if (filtered.isEmpty && !(widget.paginated && hasNextPage)) {
      return const _ActivitiesEmpty();
    }

    final maxCount = widget.limit;
    final visible = maxCount != null && filtered.length > maxCount
        ? filtered.sublist(0, maxCount)
        : filtered;

    return Column(
      spacing: 12.h,
      children: [
        if (visible.isEmpty)
          const _ActivitiesEmpty()
        else
          ...visible.map(
            (activity) => ActivityCard(
              activity: activity,
              onTap: widget.onActivityTap == null
                  ? null
                  : () => widget.onActivityTap!(activity),
            ),
          ),
        if (widget.paginated && hasNextPage)
          _LoadMoreButton(
            isLoading: _isLoadingMore,
            onPressed: () => _loadMore(loadedCount),
          ),
      ],
    );
  }
}

class _LoadMoreButton extends StatelessWidget {
  const _LoadMoreButton({
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;
    final locale = context.appLocale;

    return CustomButton(
      onPressed: isLoading ? null : onPressed,
      isLoading: isLoading,
      width: double.infinity,
      height: 56.h,
      borderRadius: 100.r,
      buttonColor: colors.bgColors.bgWeak50,
      child: Text(
        locale.more,
        style: textStyle.sfMBody16.copyWith(
          color: colors.textColors.textDark200,
        ),
      ),
    );
  }
}

class _ActivitiesLoading extends StatelessWidget {
  const _ActivitiesLoading();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return SizedBox(
      height: 120.h,
      child: Center(
        child: CircularProgressIndicator(
          color: colors.button.bgSecondary,
          strokeWidth: 2,
        ),
      ),
    );
  }
}

class _ActivitiesEmpty extends StatelessWidget {
  const _ActivitiesEmpty();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;
    final locale = context.appLocale;

    return CommonContainer(
      width: double.infinity,
      borderRadius: 16.r,
      borderColor: colors.colorTransparent.transparent,
      bgColor: colors.bgColors.bgWhite,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 24.h,
        ),
        child: Column(
          spacing: 6.h,
          children: [
            Text(
              locale.noActivitiesTitle,
              textAlign: TextAlign.center,
              style: textStyle.sfMBody16.copyWith(
                color: colors.textColors.textDark200,
              ),
            ),
            Text(
              locale.noActivitiesMessage,
              textAlign: TextAlign.center,
              style: textStyle.sfRBody14.copyWith(
                color: colors.textColors.textGray600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivitiesError extends StatelessWidget {
  const _ActivitiesError({
    required this.failure,
    required this.onRetry,
  });

  final Failure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final currentFailure = failure;

    if (currentFailure == null) return const _ActivitiesEmpty();

    return CommonContainer(
      width: double.infinity,
      borderRadius: 16.r,
      borderColor: colors.colorTransparent.transparent,
      bgColor: colors.bgColors.bgWhite,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: FailureView(
          failure: currentFailure,
          onRetry: onRetry,
        ),
      ),
    );
  }
}
