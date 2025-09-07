class ActivityRequestModel {
  const ActivityRequestModel({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.subCategory,
    required this.status,
  });
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final int subCategory;
  final String status;

}