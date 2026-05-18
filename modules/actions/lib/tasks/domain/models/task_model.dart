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
}
