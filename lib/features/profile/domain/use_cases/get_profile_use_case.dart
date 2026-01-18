import 'package:injectable/injectable.dart';
import 'package:task/core/result.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/profile/domain/repository/profile_repository.dart';

@singleton
class GetProfileUseCase {
  final ProfileRepository repository;
  const GetProfileUseCase(this.repository);
  Future<Result<UserEntity>> call() {
    return repository.getProfile();
  }
}
