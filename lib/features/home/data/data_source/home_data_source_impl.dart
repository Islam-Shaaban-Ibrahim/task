import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/utils/constants.dart';
import 'package:task/core/data/models/user_model.dart';
import 'package:task/features/home/data/data_source/home_data_source.dart';
import 'package:task/features/home/data/models/report_model.dart';

@LazySingleton(as: HomeDataSource)
class HomeDataSourceImpl implements HomeDataSource {
  final Dio _dio;
  HomeDataSourceImpl(this._dio);
  @override
  Future<List<UserModel>> getUsers() async {
    final response = await _dio.get(APIConstants.usersEndPoint);

    return (response.data['data'] as List)
        .map((e) => UserModel.fromJson(e))
        .toList();
  }

  @override
  Future<bool> toggleUserBanStatus(int userId) async {
    final response = await _dio.post(
      APIConstants.toggleUserBanStatusEndPoint(userId),
    );
    return response.data['status'] ?? false;
  }

  @override
  Future<bool> deleteUser(int userId) async {
    final response = await _dio.delete(APIConstants.deleteUserEndPoint(userId));
    return response.data['status'] ?? false;
  }

  @override
  Future<Map<String, dynamic>> getStats() async {
    final response = await _dio.get(APIConstants.statsEndPoint);
    return response.data['data'];
  }

  @override
  Future<ReportModel> getReport() async {
    final response = await _dio.get(APIConstants.reportsEndPoint);
    return ReportModel.fromJson(response.data['data']);
  }
}
