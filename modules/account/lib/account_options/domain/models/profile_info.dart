class ProfileInfo {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String? profilePicture;
  final String? dateOfBirth;
  final String? timezone;
  final bool isAppleCalendarEnabled;
  final bool isGoogleCalendarEnabled;
  final List<String> authProviders;
  final List<String?> healthDataProviders;

  const ProfileInfo({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.isAppleCalendarEnabled,
    required this.isGoogleCalendarEnabled,
    required this.authProviders,
    required this.healthDataProviders,
    this.profilePicture,
    this.dateOfBirth,
    this.timezone,
  });
}
