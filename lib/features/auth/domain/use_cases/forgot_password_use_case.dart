import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class ForgotPasswordUseCase {
  final AuthRepository repository;
  const ForgotPasswordUseCase(this.repository);
  Future<Result<bool>> call({required String email}) {
    return repository.forgotPassword(email: email);
  }
}
