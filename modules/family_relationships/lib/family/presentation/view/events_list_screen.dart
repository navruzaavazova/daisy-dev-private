import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/presentation/router/family_router.dart';
import 'package:family_relationships/family/presentation/widgets/event_card.dart';
import 'package:flutter/material.dart';

/// Full ("See All") list of family events (`GET /events/`, category 3), newest
/// first and paginated. Mirrors the interactions list layout. Tapping a row
/// opens the event detail.
class EventsListScreen extends StatefulWidget {
  const EventsListScreen({required this.router, super.key});

  final FamilyRouter router;

  @override
  State<EventsListScreen> createState() => _EventsListScreenState();
}

class _EventsListScreenState extends State<EventsListScreen> {
  final _scrollController = ScrollController();

  static const _category = '3';
  static const _ordering = '-start_time';
  static const _pageSize = 20;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<GetEventsListBloc>().add(
          const FetchEventsListEvent(
            category: _category,
            ordering: _ordering,
            pageSize: _pageSize,
            page: 1,
          ),
        );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels < pos.maxScrollExtent - 240) return;

    final bloc = context.read<GetEventsListBloc>();
    final state = bloc.state;
    if (state.status.isLoading) return;
    final next = _nextPage(state.eventsList?.next);
    if (next == null) return;

    bloc.add(
      FetchEventsListEvent(
        category: _category,
        ordering: _ordering,
        pageSize: _pageSize,
        page: next,
      ),
    );
  }

  int? _nextPage(String? nextUrl) {
    if (nextUrl == null) return null;
    final page = Uri.tryParse(nextUrl)?.queryParameters['page'];
    return page == null ? null : int.tryParse(page);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: 'Events',
        onBackPressed: () => widget.router.navigateToBack(context),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<GetEventsListBloc, GetEventsListState>(
          builder: (context, state) {
            final events = state.eventsList?.results ?? const <EventResponseModel>[];

            if (events.isEmpty) {
              if (state.status.isLoading || state.status == Statuses.initial) {
                return const Center(
                  child: ExcludeSemantics(child: CircularProgressIndicator()),
                );
              }
              if (state.status.isError) {
                return _Message(
                  text: 'Could not load events.',
                  onRetry: () => context.read<GetEventsListBloc>().add(
                        const FetchEventsListEvent(
                          category: _category,
                          ordering: _ordering,
                          pageSize: _pageSize,
                          page: 1,
                        ),
                      ),
                );
              }
              return const _Message(text: 'No events yet.');
            }

            final hasMore = _nextPage(state.eventsList?.next) != null;
            return ListView.separated(
              controller: _scrollController,
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
              itemCount: events.length + (hasMore ? 1 : 0),
              separatorBuilder: (_, __) => SizedBox(height: 14.h),
              itemBuilder: (context, index) {
                if (index >= events.length) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: const Center(
                      child: ExcludeSemantics(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),
                  );
                }
                final event = events[index];
                return FamilyEventCard(
                  event: event,
                  onTap: (event.id ?? 0) > 0
                      ? () => widget.router.navigateToEventDetail(
                            context: context,
                            eventId: event.id!,
                          )
                      : null,
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: textStyles.body.rBody16
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 12.h),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onRetry,
              child: Text(
                'Retry',
                style: textStyles.body.sbBody14
                    .copyWith(color: colors.textColors.textTertiary600),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
