import 'package:task/features/home/domain/entities/report_entity.dart';

class ReportModel {
  final int totalUsers;
  final int activeUsers;
  final int bannedUsers;
  final int newUsersLast7Days;

  const ReportModel({
    required this.totalUsers,
    required this.activeUsers,
    required this.bannedUsers,
    required this.newUsersLast7Days,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      totalUsers: json['total_users'] as int,
      activeUsers: json['active_users'] as int,
      bannedUsers: json['banned_users'] as int,
      newUsersLast7Days: json['new_users_last_7_days'] as int,
    );
  }
}

extension ReportModelMapper on ReportModel {
  ReportEntity get toEntity => ReportEntity(
    totalUsers: totalUsers,
    activeUsers: activeUsers,
    bannedUsers: bannedUsers,
    newUsersLast7Days: newUsersLast7Days,
  );
}
