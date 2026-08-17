class TaskModel {
  const TaskModel({
    required this.id,
    required this.title,
    required this.status,
    required this.isVoiceAdded,
    required this.createdAt,
    this.subCategory,
    this.subCategoryDisplay,
    this.categoryDisplay,
    this.statusDisplay,
    this.startTime,
    this.endTime,
    this.dueDate,
    this.isAllDay = false,
    this.completedAt,
  });

  final int id;
  final String title;
  final int? subCategory;
  final String? subCategoryDisplay;
  final String? categoryDisplay;
  final DateTime? startTime;
  final DateTime? endTime;

  /// When the task is owed, as distinct from when it is scheduled.
  ///
  /// The backend has no due-date column yet, so `TaskMapper` derives this from
  /// [endTime]. That derivation is deliberately invisible from here: domain
  /// code reads a real field and stays correct the day the column lands, when
  /// only the mapper changes.
  final DateTime? dueDate;

  /// A whole-day block rather than an appointment — the task flow stores an
  /// undated task as midnight → 23:59:59. Callers should render such a task as
  /// a date, never as a time, or every one of them reads as "due 23:59".
  final bool isAllDay;

  final String status;
  final String? statusDisplay;
  final bool isVoiceAdded;
  final DateTime? completedAt;
  final DateTime createdAt;

  bool get isCompleted => status == 'completed';

  TaskModel copyWith({
    int? id,
    String? title,
    int? subCategory,
    String? subCategoryDisplay,
    String? categoryDisplay,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? dueDate,
    bool? isAllDay,
    String? status,
    String? statusDisplay,
    bool? isVoiceAdded,
    DateTime? completedAt,
    DateTime? createdAt,
  }) =>
      TaskModel(
        id: id ?? this.id,
        title: title ?? this.title,
        subCategory: subCategory ?? this.subCategory,
        subCategoryDisplay: subCategoryDisplay ?? this.subCategoryDisplay,
        categoryDisplay: categoryDisplay ?? this.categoryDisplay,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
        dueDate: dueDate ?? this.dueDate,
        isAllDay: isAllDay ?? this.isAllDay,
        status: status ?? this.status,
        statusDisplay: statusDisplay ?? this.statusDisplay,
        isVoiceAdded: isVoiceAdded ?? this.isVoiceAdded,
        completedAt: completedAt ?? this.completedAt,
        createdAt: createdAt ?? this.createdAt,
      );
}
