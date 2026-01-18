import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@singleton
class SocialLoginUseCase {
  final AuthRepository repository;
  const SocialLoginUseCase(this.repository);
  Future<Result<UserEntity>> call() {
    return repository.socialLogin();
  }
}
