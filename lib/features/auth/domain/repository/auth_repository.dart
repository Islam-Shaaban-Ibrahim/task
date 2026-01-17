import 'package:task/core/result.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> register(RegisterParams params);
  Future<Result<bool>> verifyEmail({
    required String email,
    required String verificationCode,
  });
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  });
}
