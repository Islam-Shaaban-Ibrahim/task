import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:task/features/auth/domain/use_cases/forgot_password_use_case.dart';
import 'package:task/features/auth/domain/use_cases/login_use_case.dart';
import 'package:task/features/auth/domain/use_cases/logout_use_case.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:task/features/auth/domain/use_cases/social_login_use_case.dart';
import 'package:task/features/auth/domain/use_cases/verify_email_use_case.dart';
import 'package:task/features/auth/presentation/cubit/auth_states.dart';

@singleton
class AuthCubit extends Cubit<AuthStates> {
  final RegisterUseCase _registerUseCase;
  final LoginUseCase _loginUseCase;
  final VerifyEmailUseCase _verifyEmailUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final LogoutUseCase _logoutUseCase;
  final SocialLoginUseCase _socialLoginUseCase;
  AuthCubit(
    this._registerUseCase,
    this._verifyEmailUseCase,
    this._loginUseCase,
    this._forgotPasswordUseCase,
    this._resetPasswordUseCase,
    this._logoutUseCase,
    this._socialLoginUseCase,
  ) : super(AuthInitial());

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

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    final result = await _loginUseCase.call(email: email, password: password);
    result.when(
      (error) => emit(AuthError(error)),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> forgotPassword({required String email}) async {
    emit(const ForgotPasswordLoading());
    final result = await _forgotPasswordUseCase.call(email: email);
    result.when(
      (error) => emit(ForgotPasswordError(error)),
      (user) => emit(ForgotPasswordSuccess()),
    );
  }

  Future<void> resetPassword(ResetPasswordParams params) async {
    emit(const ResetPasswordLoading());
    final result = await _resetPasswordUseCase.call(params);
    result.when(
      (error) => emit(ResetPasswordError(error)),
      (user) => emit(ResetPasswordSuccess()),
    );
  }

  Future<void> logout() async {
    emit(AuthLoading());
    final result = await _logoutUseCase.call();
    result.when(
      (error) => emit(AuthError(error)),
      (user) => emit(LogoutSuccess()),
    );
  }

  Future<void> socialLogin() async {
    emit(AuthLoading());
    final result = await _socialLoginUseCase.call();
    result.when(
      (error) => emit(AuthError(error)),
      (user) => emit(AuthSuccess(user)),
    );
  }
}
