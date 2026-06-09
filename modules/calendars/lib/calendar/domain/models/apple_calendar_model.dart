class AppleCalendarModel {
  const AppleCalendarModel({
    required this.id,
    required this.name,
    required this.isReadOnly,
    required this.isDefault,
    this.accountName = '',
    this.accountType = '',
  });
  final String id;
  final String name;
  final bool isReadOnly;
  final bool isDefault;

  /// The owning account as reported by the OS, e.g. "iCloud" or a Google email.
  final String accountName;

  /// The account technology, e.g. "CalDAV", "Local", "com.google" — used to
  /// derive a friendly provider name in the UI.
  final String accountType;
}
