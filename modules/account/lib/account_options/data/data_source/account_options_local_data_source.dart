import 'dart:convert';

import 'package:account/account.dart';
import 'package:common_base/common_base.dart';

class AccountOptionsLocalDataSource {
  const AccountOptionsLocalDataSource(
      {required TokensStorage tokensStorage,
      required LocalStorage localStorage})
      : _tokensStorage = tokensStorage,
        _localStorage = localStorage;
  final TokensStorage _tokensStorage;
  final LocalStorage _localStorage;

  Future<void> deleteUserTokens() async {
    await _tokensStorage.clear();
  }

  Future<String?> readUserTokens() async {
    final token = await _tokensStorage.readRefreshToken();

    return token;
  }

  Future<void> saveProfileInfo(ProfileInfoDto profileInfo) async {
    await _localStorage.setString(
      LocalStorageKey.profile,
      jsonEncode(
        profileInfo.toJson(),
      ),
    );
  }

  ProfileInfoDto? getProfileInfo() {
    final data = _localStorage.getString(
      LocalStorageKey.profile,
    );

    if (data != null && data.isNotEmpty) {
      return ProfileInfoDto.fromJson(jsonDecode(data));
    }
    return null;
  }
}
