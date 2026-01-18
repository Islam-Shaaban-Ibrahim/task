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

class RegisterParams {
  final String email;
  final String password;
  final String passwordConfirmation;
  final String name;
  RegisterParams({
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }
}
