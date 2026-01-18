import 'package:equatable/equatable.dart';

class ReportEntity extends Equatable {
  final int totalUsers;
  final int activeUsers;
  final int bannedUsers;
  final int newUsersLast7Days;

  const ReportEntity({
    required this.totalUsers,
    required this.activeUsers,
    required this.bannedUsers,
    required this.newUsersLast7Days,
  });

  @override
  List<Object?> get props => [
    totalUsers,
    activeUsers,
    bannedUsers,
    newUsersLast7Days,
  ];
}
