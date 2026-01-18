import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/home/domain/repository/home_repository.dart';

@singleton
class GetUserBanStatusUseCase {
  final HomeRepository repository;
  const GetUserBanStatusUseCase(this.repository);
  Future<Result<bool>> call(int userId) {
    return repository.toggleUserBanStatus(userId);
  }
}
