import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class LogoutUseCase {
  final AuthRepository repository;
  const LogoutUseCase(this.repository);
  Future<Result<bool>> call() {
    return repository.logout();
  }
}
