import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/constants.dart';
import 'package:task/features/auth/data/data_source/auth_data_source.dart';
import 'package:task/features/auth/data/models/user_model.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

@LazySingleton(as: AuthDataSource)
class AuthDataSourceImpl implements AuthDataSource {
  final Dio _dio;
  const AuthDataSourceImpl(this._dio);

  @override
  Future<UserModel> register(RegisterParams params) async {
    final response = await _dio.post(
      APIConstants.registerEndPoint,
      data: params.toMap(),
    );
    return UserModel.fromJson(response.data['data']);
  }
}
