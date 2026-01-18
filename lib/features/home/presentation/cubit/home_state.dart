import 'package:equatable/equatable.dart';
import 'package:task/features/home/domain/entities/report_entity.dart';

extension HomeStateX on HomeState {
  bool get isGetUsers =>
      this is GetUsersLoading ||
      this is GetUsersSuccess ||
      this is GetUsersError;

  bool get isBanUser =>
      this is BanLoading || this is BanSuccess || this is BanError;

  bool get isDeleteUser =>
      this is DeleteUserLoading ||
      this is DeleteUserSuccess ||
      this is DeleteUserError;
  bool get isGetStats =>
      this is GetStatsLoading ||
      this is GetStatsSuccess ||
      this is GetStatsError;

  bool get isGetReport =>
      this is GetReportLoading ||
      this is GetReportSuccess ||
      this is GetReportError;
}

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
  @override
  List<Object> get props => [];
}

final class GetUsersLoading extends HomeState {
  const GetUsersLoading();
  @override
  List<Object> get props => [];
}

final class GetUsersSuccess extends HomeState {
  const GetUsersSuccess();

  @override
  List<Object> get props => [];
}

final class GetUsersError extends HomeState {
  const GetUsersError(this.message);
  final String message;
  @override
  List<Object> get props => [message];
}

final class BanLoading extends HomeState {
  const BanLoading();
  @override
  List<Object> get props => [];
}

final class BanSuccess extends HomeState {
  const BanSuccess(this.userId);
  final int userId;
  @override
  List<Object> get props => [userId];
}

final class BanError extends HomeState {
  const BanError(this.message);
  final String message;
  @override
  List<Object> get props => [message];
}

final class DeleteUserLoading extends HomeState {
  const DeleteUserLoading();
  @override
  List<Object> get props => [];
}

final class DeleteUserSuccess extends HomeState {
  const DeleteUserSuccess(this.userId);
  final int userId;
  @override
  List<Object> get props => [userId];
}

final class DeleteUserError extends HomeState {
  const DeleteUserError(this.message);
  final String message;
  @override
  List<Object> get props => [message];
}

final class GetStatsLoading extends HomeState {
  const GetStatsLoading();
  @override
  List<Object> get props => [];
}

final class GetStatsSuccess extends HomeState {
  const GetStatsSuccess(this.stats);
  final Map<String, dynamic> stats;
  @override
  List<Object> get props => [stats];
}

final class GetStatsError extends HomeState {
  const GetStatsError(this.message);
  final String message;
  @override
  List<Object> get props => [message];
}

final class GetReportLoading extends HomeState {
  const GetReportLoading();
  @override
  List<Object> get props => [];
}

final class GetReportSuccess extends HomeState {
  const GetReportSuccess(this.report);
  final ReportEntity report;
  @override
  List<Object> get props => [report];
}

final class GetReportError extends HomeState {
  const GetReportError(this.message);
  final String message;
  @override
  List<Object> get props => [message];
}
