import 'package:actions/actions.dart';
import 'package:main/home_summary/data/category_resolver.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

/// Projects the user's open tasks into the summary.
///
/// Reads through the existing [GetTasksUseCase] rather than a bespoke endpoint,
/// so the summary can never disagree with the work screen.
class TaskSnapshotAdapter implements CategorySnapshotAdapter {
  const TaskSnapshotAdapter({
    required GetTasksUseCase getTasks,
    required CategoryResolver categories,
  })  : _getTasks = getTasks,
        _categories = categories;

  final GetTasksUseCase _getTasks;
  final CategoryResolver _categories;

  /// Bounded so a heavy account can't blow up the prompt or the render.
  static const _pageSize = 50;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async {
    await _categories.ensureLoaded();

    final result = await _getTasks(
      TasksQueryModel(
        startDateFrom: window.start,
        startDateTo: window.end,
        ordering: 'start_time',
        pageSize: _pageSize,
      ),
    );

    return result.fold(
      // Propagate: the projector must be able to tell "nothing to show" apart
      // from "we could not look". Swallowing here made them identical.
      onFailure: (failure) => throw failure,
      onSuccess: (tasks) => tasks.results
          .where((task) => !task.isCompleted)
          .map(
            (task) => SnapshotItem(
              // TaskModel carries no category id, only the display name, so the
              // resolver's id table can't help here — it falls back to the name.
              category: _categories.resolve(display: task.categoryDisplay),
              kind: SnapItemKind.task,
              recordId: task.id,
              title: task.title,
              subtitle: task.subCategoryDisplay,
              start: task.startTime,
              end: task.endTime,
              status: task.status,
              // Tasks have no deep-link route today — they open as a modal
              // sheet keyed by a full TaskModel, so there is nothing to push
              // by id. Fall back to the work list until a real route exists.
              nav: NavTargetKind.workList,
              urgency: computeUrgency(
                now: window.now,
                start: task.startTime,
                end: task.endTime,
                completed: task.isCompleted,
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}
