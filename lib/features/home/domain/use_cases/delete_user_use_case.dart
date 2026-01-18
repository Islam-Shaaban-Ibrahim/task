import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/home/domain/repository/home_repository.dart';

@singleton
class DeleteUserUseCase {
  final HomeRepository repository;
  const DeleteUserUseCase(this.repository);
  Future<Result<bool>> call(int userId) {
    return repository.deleteUser(userId);
  }
}
