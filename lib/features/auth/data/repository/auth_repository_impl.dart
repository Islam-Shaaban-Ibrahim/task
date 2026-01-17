import 'package:injectable/injectable.dart';
import 'package:task/core/helper_methods.dart';
import 'package:task/core/result.dart';
import 'package:task/features/auth/data/data_source/auth_data_source.dart';
import 'package:task/features/auth/data/models/user_model.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _dataSource;
  const AuthRepositoryImpl(this._dataSource);
  @override
  Future<Result<UserEntity>> register(RegisterParams params) async {
    try {
      final response = await _dataSource.register(params);
      return Result.success(response.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }
}
