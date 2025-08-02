class Endpoints {
  const Endpoints._();

  //Base Url
  static const prodBaseUrl = 'https://backend.aidaisy.ai';

  /// JWT Authentication
  static const refreshToken = '/api/v1/accounts/token/refresh/';
  static const verifyToken = '/api/v1/accounts/token/verify/';

  /// Manual Registration
  static const signUp = '/api/v1/accounts/register/';
  static const signIn = '/api/v1/accounts/token/';
  static const resendActivationLink = '/api/v1/accounts/resend-activation/';

  /// Auth with Apple and Google
  static const authApple = '/api/v1/accounts/auth/apple/';
  static const authGoogle = '/api/v1/accounts/auth/google/';

  /// Forgot Password
  static const requestResetPasswordOtp =
      '/api/v1/accounts/password/reset/request/';
  static const requestResetPasswordOtpResend =
      '/api/v1/accounts/password/reset/resend-otp/';
  static const verifyResetPasswordOtp =
      '/api/v1/accounts/password/reset/verify-otp/';
  static const resetPasswordConfirm =
      '/api/v1/accounts/password/reset/confirm/';

  ///Log out
  static const logOut = '/api/v1/accounts/logout/';
}
