class GoalResponseModel {

  const GoalResponseModel(
      {required this.id,
      required this.user,
      required this.title,
      required this.description,
      required this.startTime,
      required this.endTime,
      required this.category,
      required this.categoryDisplay,
      required this.status,
      required this.statusDisplay,
      required this.isVoiceAdded,
      required this.taskCount,
      required this.createdAt,
      required this.updatedAt});
  final int id;
  final int user;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int category;
  final String categoryDisplay;
  final String status;
  final String statusDisplay;
  final bool isVoiceAdded;
  final int taskCount;
  final DateTime createdAt;
  final DateTime updatedAt;
}
