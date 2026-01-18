import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/constants.dart';
import 'package:task/features/auth/data/models/user_model.dart';
import 'package:task/features/profile/data/data_source/profile_data_source.dart';

@LazySingleton(as: ProfileDataSource)
class ProfileDataSourceImpl implements ProfileDataSource {
  final Dio _dio;

  ProfileDataSourceImpl(this._dio);
  @override
  Future<UserModel> getProfile() async {
    final response = await _dio.get(APIConstants.profileEndPoint);

    return UserModel.fromJson(response.data['data']);
  }
}
