import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/home/domain/repository/home_repository.dart';

@singleton
class GetUsersUseCase {
  final HomeRepository repository;
  const GetUsersUseCase(this.repository);
  Future<Result<List<UserEntity>>> call() {
    return repository.getUsers();
  }
}
