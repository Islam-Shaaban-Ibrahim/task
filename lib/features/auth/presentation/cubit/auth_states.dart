import 'package:equatable/equatable.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

extension AuthStatesX on AuthStates {
  bool get isAuth =>
      this is AuthError ||
      this is AuthLoading ||
      this is AuthSuccess ||
      this is LogoutSuccess;
  bool get isVerifyEmail =>
      this is VerifyEmailError ||
      this is VerifyEmailLoading ||
      this is VerifyEmailSuccess;

  bool get isForgotPassword =>
      this is ForgotPasswordError ||
      this is ForgotPasswordLoading ||
      this is ForgotPasswordSuccess;

  bool get isResetPassword =>
      this is ResetPasswordError ||
      this is ResetPasswordLoading ||
      this is ResetPasswordSuccess;
}

sealed class AuthStates extends Equatable {
  const AuthStates();
}

class AuthInitial extends AuthStates {
  @override
  List<Object?> get props => [];
}

class AuthLoading extends AuthStates {
  const AuthLoading();
  @override
  List<Object?> get props => [];
}

class AuthSuccess extends AuthStates {
  final UserEntity user;
  const AuthSuccess(this.user);
  @override
  List<Object?> get props => [user];
}

class AuthError extends AuthStates {
  final String message;
  const AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

class LogoutSuccess extends AuthStates {
  const LogoutSuccess();
  @override
  List<Object?> get props => [];
}

class VerifyEmailLoading extends AuthStates {
  const VerifyEmailLoading();
  @override
  List<Object?> get props => [];
}

class VerifyEmailSuccess extends AuthStates {
  const VerifyEmailSuccess();
  @override
  List<Object?> get props => [];
}

class VerifyEmailError extends AuthStates {
  final String message;
  const VerifyEmailError(this.message);
  @override
  List<Object?> get props => [message];
}

class ForgotPasswordLoading extends AuthStates {
  const ForgotPasswordLoading();
  @override
  List<Object?> get props => [];
}

class ForgotPasswordSuccess extends AuthStates {
  const ForgotPasswordSuccess();
  @override
  List<Object?> get props => [];
}

class ForgotPasswordError extends AuthStates {
  final String message;
  const ForgotPasswordError(this.message);
  @override
  List<Object?> get props => [message];
}

class ResetPasswordLoading extends AuthStates {
  const ResetPasswordLoading();
  @override
  List<Object?> get props => [];
}

class ResetPasswordSuccess extends AuthStates {
  const ResetPasswordSuccess();
  @override
  List<Object?> get props => [];
}

class ResetPasswordError extends AuthStates {
  final String message;
  const ResetPasswordError(this.message);
  @override
  List<Object?> get props => [message];
}
