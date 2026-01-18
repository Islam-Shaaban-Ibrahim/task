import 'package:task/core/data/models/user_model.dart';
import 'package:task/features/home/data/models/report_model.dart';

abstract class HomeDataSource {
  Future<List<UserModel>> getUsers();
  Future<bool> toggleUserBanStatus(int userId);
  Future<bool> deleteUser(int userId);
  Future<Map<String, dynamic>> getStats();
  Future<ReportModel> getReport();
}
