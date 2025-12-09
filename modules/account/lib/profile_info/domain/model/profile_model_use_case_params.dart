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
  });

  final String? user;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? profilePicture;
  final String? dateOfBirth;
  final bool? isAppleCalendarEnabled;
  final bool? isGoogleCalendarEnabled;
  final String? timezone;
}
