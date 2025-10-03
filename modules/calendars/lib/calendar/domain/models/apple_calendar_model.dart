class AppleCalendarModel {
  const AppleCalendarModel({
    required this.id,
    required this.name,
    required this.isReadOnly,
    required this.isDefault,
  });
  final String id;
  final String name;
  final bool isReadOnly;
  final bool isDefault;
}
