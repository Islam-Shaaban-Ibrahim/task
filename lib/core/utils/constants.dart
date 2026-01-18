class APIConstants {
  static const String baseUrl = 'http://10.0.2.2:8000/api/v1';
  static const String registerEndPoint = '/register';
  static const String loginEndPoint = '/login';
  static const String socialLoginEndPoint = '/social-login';
  static const String verifyEmailEndPoint = '/verify';
  static const String forgotPasswordEmailEndPoint = '/forgot-password';
  static const String resetPasswordEmailEndPoint = '/reset-password';
  static const String profileEndPoint = '/profile';
  static const String usersEndPoint = '/users';
  static String toggleUserBanStatusEndPoint(int userId) => '/users/$userId/ban';
  static String deleteUserEndPoint(int userId) => '/users/$userId';
  static const String statsEndPoint = '/stats';
  static const String reportsEndPoint = '/reports';
}

class CacheConstants {
  static const String tokenKey = 'TOKEN';
  static const String user = 'USER';
}
