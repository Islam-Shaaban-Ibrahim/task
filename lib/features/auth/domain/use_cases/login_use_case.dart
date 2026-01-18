import 'package:injectable/injectable.dart';
import 'package:task/core/result.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class LoginUseCase {
  final AuthRepository repository;
  const LoginUseCase(this.repository);
  Future<Result<UserEntity>> call({
    required String email,
    required String password,
  }) {
    return repository.login(email: email, password: password);
  }
}
