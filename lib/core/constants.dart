class APIConstants {
  static const String baseUrl = 'http://10.0.2.2:8000/api/v1';
  static const String registerEndPoint = '/register';
  static const String loginEndPoint = '/login';
  static const String verifyEmailEndPoint = '/verify';
  static const String forgotPasswordEmailEndPoint = '/forgot-password';
  static const String resetPasswordEmailEndPoint = '/reset-password';
  static const String profileEndPoint = '/profile';
}

class CacheConstants {
  static const String tokenKey = 'TOKEN';
  static const String user = 'USER';
}
