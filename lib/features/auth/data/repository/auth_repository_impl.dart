import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:task/core/utils/constants.dart';
import 'package:task/core/utils/helper_methods.dart';
import 'package:task/core/utils/result.dart';
import 'package:task/core/utils/storage/secure_storage.dart';
import 'package:task/features/auth/data/data_source/auth_data_source.dart';
import 'package:task/core/data/models/user_model.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/repository/auth_repository.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/domain/use_cases/reset_password_use_case.dart';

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
      await _verifyUser();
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

      final user = UserModel.fromJson(response['user']);

      await _secureStorage.save(CacheConstants.tokenKey, response['token']);
      await _secureStorage.save(CacheConstants.user, jsonEncode(user.toJson()));

      return Result.success(user.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<bool>> forgotPassword({required String email}) async {
    try {
      final response = await _dataSource.forgotPassword(email: email);
      return Result.success(response);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  @override
  Future<Result<bool>> resetPassword(ResetPasswordParams params) async {
    try {
      final response = await _dataSource.resetPassword(params);
      return Result.success(response);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }

  Future<void> _verifyUser() async {
    final json = await _secureStorage.get(CacheConstants.user);
    if (json != null) {
      final userJson = jsonDecode(json) as Map<String, dynamic>;
      userJson['verification_code'] = null;
      await _secureStorage.save(CacheConstants.user, jsonEncode(userJson));
    }
  }

  @override
  Future<Result<bool>> logout() async {
    try {
      await _secureStorage.deleteAll();

      return Result.success(true);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  @override
  Future<Result<UserEntity>> socialLogin() async {
    try {
      final response = await _dataSource.socialLogin();
      final user = UserModel.fromJson(response['user']);
      await _secureStorage.save(CacheConstants.tokenKey, response['token']);
      await _secureStorage.save(CacheConstants.user, jsonEncode(user.toJson()));
      return Result.success(user.toEntity);
    } catch (e) {
      return Result.failure(mapException(e));
    }
  }
}
