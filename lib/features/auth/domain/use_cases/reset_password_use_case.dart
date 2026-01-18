import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class ResetPasswordUseCase {
  final AuthRepository repository;
  const ResetPasswordUseCase(this.repository);
  Future<Result<bool>> call(ResetPasswordParams params) {
    return repository.resetPassword(params);
  }
}

class ResetPasswordParams {
  final String email;
  final String password;
  final String passwordConfirmation;
  final String token;
  ResetPasswordParams({
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.token,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': token,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }
}
