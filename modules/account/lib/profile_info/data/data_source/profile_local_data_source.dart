import 'dart:convert';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class ProfileLocalDataSource {
  const ProfileLocalDataSource({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  Future<void> saveProfile(ProfileDto profile) async {
    await _localStorage.setString(
      LocalStorageKey.profile,
      jsonEncode(profile.toJson()),
    );
  }

  ProfileDto? getProfile() {
    final data = _localStorage.getString(LocalStorageKey.profile);

    if (data != null && data.isNotEmpty) {
      return ProfileDto.fromJson(jsonDecode(data));
    }
    return null;
  }
}
