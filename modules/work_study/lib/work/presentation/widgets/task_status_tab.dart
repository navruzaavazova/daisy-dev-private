/// The three status filters shown above the calendar's task list. Single
/// source of truth for the tab → API `status` mapping, so changing what
/// "Pending" means is a one-line edit here and nowhere else.
enum TaskStatusTab {
  all,
  pending,
  completed;

  /// Value for `FetchTasksEvent.status` — `null` means "don't filter".
  String? get query => switch (this) {
        TaskStatusTab.all => null,
        TaskStatusTab.pending => 'not_completed',
        TaskStatusTab.completed => 'completed',
      };

  String get label => switch (this) {
        TaskStatusTab.all => 'All',
        TaskStatusTab.pending => 'Pending',
        TaskStatusTab.completed => 'Completed',
      };
}
