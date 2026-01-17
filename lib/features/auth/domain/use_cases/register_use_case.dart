import 'package:injectable/injectable.dart';
import 'package:task/core/result.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class RegisterUseCase {
  final AuthRepository repository;
  const RegisterUseCase(this.repository);
  Future<Result<UserEntity>> call(RegisterParams params) {
    return repository.register(params);
  }
}
