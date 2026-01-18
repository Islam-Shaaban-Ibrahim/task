import 'package:task/core/utils/result.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/home/domain/entities/report_entity.dart';

abstract class HomeRepository {
  Future<Result<List<UserEntity>>> getUsers();

  Future<Result<bool>> toggleUserBanStatus(int userId);
  Future<Result<bool>> deleteUser(int userId);
  Future<Result<Map<String, dynamic>>> getStats();
  Future<Result<ReportEntity>> getReport();
}
