import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/features/home/domain/repository/home_repository.dart';

@singleton
class GetStatsUseCase {
  final HomeRepository repository;
  const GetStatsUseCase(this.repository);
  Future<Result<Map<String, dynamic>>> call() {
    return repository.getStats();
  }
}
