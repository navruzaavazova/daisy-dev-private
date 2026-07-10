import 'package:actions/actions.dart';
import 'package:main/home_summary/data/adapters/attendees.dart';
import 'package:main/home_summary/data/category_resolver.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// Statuses that mean "this is no longer on the user's plate".
/// Mirrors the filter the home screen already applies to meet-ups.
const _hiddenStatuses = {'completed', 'deleted', 'cancelled'};

/// A summary is a nudge, not a directory. Two people is plenty.
const _maxContacts = 2;

/// Projects scheduled events (meetings, meet-ups) into the summary.
///
/// Events are the one record type with a real deep-link route today, so these
/// are the items that become tappable.
class EventSnapshotAdapter implements CategorySnapshotAdapter {
  const EventSnapshotAdapter({
    required GetEventsListUseCase getEvents,
    required CategoryResolver categories,
  })  : _getEvents = getEvents,
        _categories = categories;

  final GetEventsListUseCase _getEvents;
  final CategoryResolver _categories;

  static const _pageSize = 50;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async {
    // Cached after the first projection; concurrent adapters share one request.
    await _categories.ensureLoaded();

    final result = await _getEvents(
      EventQueryUseCaseParams(
        // This params object takes pre-formatted date strings, unlike
        // TasksQueryModel which formats DateTimes for you.
        startDateFrom: _formatDate(window.start),
        startDateTo: _formatDate(window.end),
        ordering: 'start_time',
        page: 1,
        pageSize: _pageSize,
      ),
    );

    return result.fold(
      // Propagate: the projector must be able to tell "nothing to show" apart
      // from "we could not look". Swallowing here made them identical.
      onFailure: (failure) => throw failure,
      onSuccess: (events) {
        final renderable =
            events.results.where(_isRenderable).toList(growable: false);

        return [
          ...renderable.map((event) => _eventItem(event, window)),
          ..._contactItems(renderable, window),
        ];
      },
    );
  }

  SnapshotItem _eventItem(EventResponseModel event, SnapshotWindow window) =>
      SnapshotItem(
        category: _categories.resolve(
          code: event.category,
          display: event.categoryDisplay,
        ),
        kind: SnapItemKind.event,
        recordId: event.id,
        title: event.title!.trim(),
        subtitle: event.categoryDisplay,
        start: event.startTime,
        end: event.endTime,
        status: event.status,
        nav: NavTargetKind.eventDetail,
        urgency: computeUrgency(
          now: window.now,
          start: event.startTime,
          end: event.endTime,
          completed: _isDone(event.status),
        ),
      );

  /// The *contacts* axis of the summary — the people behind upcoming meet-ups.
  ///
  /// Derived from `related_people_details`, which already rides along on the
  /// events we fetched: no extra request, and every attendee carries a real
  /// `id`, so these deep-link to the person rather than to a list.
  ///
  /// Deliberately not "people you haven't contacted lately": the interactions
  /// endpoint identifies a contact only by *name string* (no person id), so
  /// that feature cannot be built correctly on the client today.
  List<SnapshotItem> _contactItems(
    List<EventResponseModel> events,
    SnapshotWindow window,
  ) {
    final seen = <int>{};
    final contacts = <SnapshotItem>[];

    for (final event in events) {
      // Only people you are about to see — past attendees are not a nudge.
      final start = event.startTime;
      if (start == null || start.isBefore(window.now)) continue;

      for (final attendee in attendeesFrom(event.relatedPeopleDetails)) {
        if (!seen.add(attendee.id)) continue;
        if (contacts.length >= _maxContacts) return contacts;

        contacts.add(
          SnapshotItem(
            category: SnapCategory.family,
            kind: SnapItemKind.contact,
            recordId: attendee.id,
            // First name only: this is what reaches the model.
            title: firstNameOf(attendee.fullName),
            // Full name stays local — PersonDetailScreenRoute requires it.
            subtitle: attendee.fullName,
            start: start,
            nav: NavTargetKind.personDetail,
            // A person is never "overdue"; they must not displace real work.
            urgency: SnapUrgency.none,
          ),
        );
      }
    }

    return contacts;
  }
}

/// An event is only useful in the summary if we can name it and open it.
bool _isRenderable(EventResponseModel event) =>
    event.id != null &&
    (event.title?.trim().isNotEmpty ?? false) &&
    !_isDone(event.status);

bool _isDone(String? status) =>
    status != null && _hiddenStatuses.contains(status);

/// `YYYY-MM-DD`, matching what the events endpoint expects.
String _formatDate(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}
