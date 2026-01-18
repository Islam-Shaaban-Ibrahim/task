import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class VerifyEmailUseCase {
  final AuthRepository repository;
  const VerifyEmailUseCase(this.repository);
  Future<Result<bool>> call({
    required String email,
    required String verificationCode,
  }) {
    return repository.verifyEmail(
      email: email,
      verificationCode: verificationCode,
    );
  }
}
