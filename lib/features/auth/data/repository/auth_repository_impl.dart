import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:task/core/constants.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/result.dart';
import 'package:task/core/storage/secure_storage.dart';
import 'package:task/features/auth/data/data_source/auth_data_source.dart';
import 'package:task/features/auth/data/models/user_model.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _dataSource;
  final SecureStorage _secureStorage;
  const AuthRepositoryImpl(this._dataSource, this._secureStorage);
  @override
  Future<Result<UserEntity>> register(RegisterParams params) async {
    try {
      final response = await _dataSource.register(params);

      await _secureStorage.save(
        CacheConstants.user,
        jsonEncode(response.toJson()),
      );

      return Result.success(response.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<bool>> verifyEmail({
    required String email,
    required String verificationCode,
  }) async {
    try {
      final response = await _dataSource.verifyEmail(
        email: email,
        verificationCode: verificationCode,
      );
      return Result.success(response);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dataSource.login(
        email: email,
        password: password,
      );
      final data = response['data'];
      final user = UserModel.fromJson(data['user']);

      await _secureStorage.save(CacheConstants.tokenKey, response['token']);
      await _secureStorage.save(CacheConstants.user, jsonEncode(user.toJson()));

      return Result.success(user.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }
}
