import 'package:task/features/auth/data/models/user_model.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

abstract class AuthDataSource {
  Future<UserModel> register(RegisterParams params);
  Future<bool> verifyEmail({
    required String email,
    required String verificationCode,
  });
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });
}
