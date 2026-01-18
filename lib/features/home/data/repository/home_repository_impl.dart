import 'package:injectable/injectable.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/data/models/user_model.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/home/data/data_source/home_data_source.dart';
import 'package:task/features/home/data/models/report_model.dart';
import 'package:task/features/home/domain/entities/report_entity.dart';
import 'package:task/features/home/domain/repository/home_repository.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource _homeDataSource;
  HomeRepositoryImpl(this._homeDataSource);
  @override
  Future<Result<List<UserEntity>>> getUsers() async {
    try {
      final users = await _homeDataSource.getUsers();

      return Result.success(users.map((e) => e.toEntity).toList());
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<bool>> toggleUserBanStatus(int userId) async {
    try {
      return Result.success(await _homeDataSource.toggleUserBanStatus(userId));
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<bool>> deleteUser(int userId) async {
    try {
      return Result.success(await _homeDataSource.deleteUser(userId));
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<Map<String, dynamic>>> getStats() async {
    try {
      return Result.success(await _homeDataSource.getStats());
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<ReportEntity>> getReport() async {
    try {
      final report = await _homeDataSource.getReport();
      return Result.success(report.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }
}
