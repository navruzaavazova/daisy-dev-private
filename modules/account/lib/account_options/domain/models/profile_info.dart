import 'package:account/account.dart';

class ProfileInfo {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final UserProfile profile;
  final Subscription? subscription;
  final List<String> authProviders;

  const ProfileInfo({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.profile,
    required this.subscription,
    required this.authProviders,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'profile': profile.toJson(),
      'subscription': subscription?.toJson(),
      'auth_providers': authProviders,
    };
  }
}
