import 'package:task/core/utils/result.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/domain/use_cases/reset_password_use_case.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> register(RegisterParams params);
  Future<Result<bool>> verifyEmail({
    required String email,
    required String verificationCode,
  });
  Future<Result<bool>> forgotPassword({required String email});
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Result<UserEntity>> socialLogin();
  Future<Result<bool>> resetPassword(ResetPasswordParams params);
  Future<Result<bool>> logout();
}
