class UserProfile {
  final String? profilePicture;
  final String? dateOfBirth;

  const UserProfile({
    this.profilePicture,
    this.dateOfBirth,
  });

  Map<String, dynamic> toJson() => {
        'profile_picture': profilePicture,
        'date_of_birth': dateOfBirth,
      };
}
