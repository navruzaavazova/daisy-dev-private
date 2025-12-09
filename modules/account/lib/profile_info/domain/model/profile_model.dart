class ProfileModel {
  const ProfileModel({
    required this.user,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.isAppleCalendarEnabled,
    required this.isGoogleCalendarEnabled,
    required this.timezone,
    required this.createdAt,
    required this.updatedAt,
    this.profilePicture,
    this.dateOfBirth,
    this.authProviders,
    this.healthDataProviders,
  });
    final String user;
  final String firstName;
  final String lastName;
  final String email;
  final String? profilePicture;
  final String? dateOfBirth;
  final bool isAppleCalendarEnabled;
  final bool isGoogleCalendarEnabled;
  final List<String>? authProviders;
  final List<String>? healthDataProviders;
  final String timezone;
  final String createdAt;
  final String updatedAt;
}