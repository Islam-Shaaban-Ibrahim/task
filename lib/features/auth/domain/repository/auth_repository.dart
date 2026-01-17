import 'package:task/core/result.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> register(RegisterParams params);
}
