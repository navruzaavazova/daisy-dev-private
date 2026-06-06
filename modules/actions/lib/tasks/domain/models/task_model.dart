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
    this.completedAt,
  });

  final int id;
  final String title;
  final int? subCategory;
  final String? subCategoryDisplay;
  final String? categoryDisplay;
  final DateTime? startTime;
  final DateTime? endTime;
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
        status: status ?? this.status,
        statusDisplay: statusDisplay ?? this.statusDisplay,
        isVoiceAdded: isVoiceAdded ?? this.isVoiceAdded,
        completedAt: completedAt ?? this.completedAt,
        createdAt: createdAt ?? this.createdAt,
      );
}
