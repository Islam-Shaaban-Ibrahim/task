import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/domain/use_cases/verify_email_use_case.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

@singleton
class AuthCubit extends Cubit<AuthStates> {
  final RegisterUseCase _registerUseCase;
  final VerifyEmailUseCase _verifyEmailUseCase;
  AuthCubit(this._registerUseCase, this._verifyEmailUseCase)
    : super(AuthInitial());

  Future<void> register(RegisterParams params) async {
    emit(AuthLoading());
    final result = await _registerUseCase(params);
    result.when(
      (error) => emit(AuthError(error)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> verifyEmail({
    required String email,
    required String code,
  }) async {
    emit(VerifyEmailLoading());
    final result = await _verifyEmailUseCase.call(
      email: email,
      verificationCode: code,
    );
    result.when(
      (error) => emit(VerifyEmailError(error)),
      (user) => emit(VerifyEmailSuccess()),
    );
  }
}
