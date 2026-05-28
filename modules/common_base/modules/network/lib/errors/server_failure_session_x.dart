import 'package:network/network.dart';

/// Detects API responses that mean the stored session/token must be cleared.
extension ServerFailureSessionX on ServerFailure {
  bool get requiresReAuthentication {
    if (statusCode == 401) return true;

    final dto = errorDto;
    if (dto == null) return false;

    return _isTokenAuthErrorCode(dto.code) ||
        _containsTokenRejection(dto.message) ||
        _detailsContainTokenRejection(dto.details);
  }
}

bool _isTokenAuthErrorCode(String? code) {
  if (code == null) return false;
  switch (code.toUpperCase()) {
    case 'TOKEN_NOT_VALID':
    case 'AUTHENTICATION_FAILED':
    case 'INVALID_TOKEN':
      return true;
    default:
      return false;
  }
}

bool _containsTokenRejection(String? text) {
  if (text == null || text.isEmpty) return false;
  final lower = text.toLowerCase();
  return lower.contains('blacklisted') ||
      lower.contains('token_not_valid') ||
      lower.contains('invalid token') ||
      lower.contains('token is invalid') ||
      lower.contains('token has expired') ||
      lower.contains('session expired');
}

bool _detailsContainTokenRejection(Map<String, dynamic>? details) {
  if (details == null || details.isEmpty) return false;

  final nonFieldErrors = details['non_field_errors'];
  if (nonFieldErrors is List) {
    for (final item in nonFieldErrors) {
      if (item is String && _containsTokenRejection(item)) return true;
    }
  }

  for (final value in details.values) {
    if (value is String && _containsTokenRejection(value)) return true;
    if (value is List) {
      for (final item in value) {
        if (item is String && _containsTokenRejection(item)) return true;
      }
    }
  }

  return false;
}
