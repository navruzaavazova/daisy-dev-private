class GoalRequestModel {
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int category;
  final String status;

  const GoalRequestModel({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.category,
    required this.status,
  });
}