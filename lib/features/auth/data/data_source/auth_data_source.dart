import 'package:task/core/data/models/user_model.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/domain/use_cases/reset_password_use_case.dart';

abstract class AuthDataSource {
  Future<UserModel> register(RegisterParams params);
  Future<bool> verifyEmail({
    required String email,
    required String verificationCode,
  });
  Future<bool> forgotPassword({required String email});
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });
  Future<bool> resetPassword(ResetPasswordParams params);
  Future<Map<String, dynamic>> socialLogin();
}
