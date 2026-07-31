import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

/// История сессий отдыха на базе [RelaxationSessionsBloc].
///
/// В отличие от превью на главном экране, фильтр здесь серверный: смена
/// чипса перезапрашивает первую страницу с `?kind=`.
class RelaxationSessionsList extends StatefulWidget {
  const RelaxationSessionsList({
    super.key,
    required this.filter,
    this.onSessionTap,
  });

  final RelaxationFilter filter;
  final ValueChanged<RelaxationSessionModel>? onSessionTap;

  @override
  State<RelaxationSessionsList> createState() => _RelaxationSessionsListState();
}

class _RelaxationSessionsListState extends State<RelaxationSessionsList> {
  bool _isLoadingMore = false;

  void _fetch({int page = 1}) => context.read<RelaxationSessionsBloc>().add(RelaxationSessionsQuery.event(
        filter: widget.filter,
        page: page,
      ));

  void _loadMore(int loadedCount) {
    setState(() => _isLoadingMore = true);
    // Страницу считаем от уже загруженных элементов, а не от локального
    // счётчика: иначе после retry / смены фильтра нумерация разъедется.
    final nextPage = (loadedCount / RelaxationSessionsQuery.pageSize).ceil() + 1;
    _fetch(page: nextPage);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RelaxationSessionsBloc, RelaxationSessionsState>(
      listener: (context, state) {
        if (_isLoadingMore) setState(() => _isLoadingMore = false);
      },
      builder: (context, state) {
        return switch (state.status) {
          Statuses.initial || Statuses.loading => const _SessionsLoading(),
          // Упавшая догрузка страницы не должна стирать уже показанные
          // карточки — разворачиваем ошибку только на пустом списке.
          Statuses.error when state.results.isEmpty => _SessionsError(
              failure: state.error,
              onRetry: _fetch,
            ),
          Statuses.error || Statuses.success => _buildList(state),
        };
      },
    );
  }

  Widget _buildList(RelaxationSessionsState state) {
    final sessions = state.results;

    if (sessions.isEmpty) return const SessionsEmpty();

    return Column(
      spacing: 12.h,
      children: [
        ...sessions.map(
          (session) => SessionCard(
            session: session,
            onTap: widget.onSessionTap == null ? null : () => widget.onSessionTap!(session),
          ),
        ),
        if (state.hasNext)
          _LoadMoreButton(
            isLoading: _isLoadingMore,
            onPressed: () => _loadMore(sessions.length),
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

class _SessionsLoading extends StatelessWidget {
  const _SessionsLoading();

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

/// Пустой список сессий. Публичный: тем же плейсхолдером пользуется превью
/// на главном экране.
class SessionsEmpty extends StatelessWidget {
  const SessionsEmpty({super.key});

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

class _SessionsError extends StatelessWidget {
  const _SessionsError({
    required this.failure,
    required this.onRetry,
  });

  final Failure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final currentFailure = failure;

    if (currentFailure == null) return const SessionsEmpty();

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
