import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/domain/entities/user_entity.dart';
import 'package:task/features/home/domain/use_cases/delete_user_use_case.dart';
import 'package:task/features/home/domain/use_cases/get_report_use_case.dart';
import 'package:task/features/home/domain/use_cases/get_stats_use_case.dart';
import 'package:task/features/home/domain/use_cases/get_user_ban_status_use_case.dart';
import 'package:task/features/home/domain/use_cases/get_users_use_case.dart';
import 'package:task/features/home/presentation/cubit/home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetUsersUseCase _getUsersUseCase;
  final GetUserBanStatusUseCase _getUserBanStatusUseCase;
  final DeleteUserUseCase _deleteUserUseCase;
  final GetStatsUseCase _getStatsUseCase;
  final GetReportUseCase _getReportUseCase;
  HomeCubit(
    this._getUsersUseCase,
    this._getUserBanStatusUseCase,
    this._deleteUserUseCase,
    this._getStatsUseCase,
    this._getReportUseCase,
  ) : super(HomeInitial());

  List<UserEntity> users = [];

  Future<void> getUsers() async {
    emit(GetUsersLoading());
    final result = await _getUsersUseCase.call();
    result.when((failure) => emit(GetUsersError(failure)), (users) {
      this.users = users;
      emit(GetUsersSuccess());
    });
  }

  Future<void> toggleUserBanStatus(int userId) async {
    emit(BanLoading());

    final result = await _getUserBanStatusUseCase.call(userId);
    result.when(
      (failure) => emit(BanError(failure)),
      (isBanned) => emit(BanSuccess(userId)),
    );
  }

  void updateUsersList(int userId, [bool isDelete = false]) {
    if (isDelete) {
      users.removeWhere((element) => element.id == userId);
    } else {
      final index = users.indexWhere((element) => element.id == userId);

      if (index != -1) {
        final user = users[index];
        users[index] = user.copyWith(isBanned: !user.isBanned);
      }
    }
  }

  Future<void> deleteUser(int userId) async {
    emit(DeleteUserLoading());
    final result = await _deleteUserUseCase.call(userId);
    result.when(
      (failure) => emit(DeleteUserError(failure)),
      (isDeleted) => emit(DeleteUserSuccess(userId)),
    );
  }

  Future<void> getStats() async {
    emit(GetStatsLoading());
    final result = await _getStatsUseCase.call();
    result.when((failure) => emit(GetStatsError(failure)), (stats) {
      emit(GetStatsSuccess(stats));
    });
  }

  Future<void> getReport() async {
    emit(GetReportLoading());
    final result = await _getReportUseCase.call();
    result.when((failure) => emit(GetReportError(failure)), (report) {
      emit(GetReportSuccess(report));
    });
  }
}
