class ProfileModelUseCaseParams {
  ProfileModelUseCaseParams({
    this.user,
    this.firstName,
    this.lastName,
    this.email,
    this.profilePicture,
    this.dateOfBirth,
    this.isAppleCalendarEnabled,
    this.isGoogleCalendarEnabled,
    this.timezone,
    this.removeProfilePicture = false,
  });

  final int? user;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? profilePicture;
  final String? dateOfBirth;
  final bool? isAppleCalendarEnabled;
  final bool? isGoogleCalendarEnabled;
  final String? timezone;

  /// Clears the current photo on the backend; ignored when [profilePicture]
  /// carries a new file.
  final bool removeProfilePicture;
}
