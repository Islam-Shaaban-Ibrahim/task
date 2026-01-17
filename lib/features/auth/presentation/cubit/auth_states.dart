import 'package:equatable/equatable.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

extension AuthStatesX on AuthStates {
  bool get isAuth =>
      this is AuthError || this is AuthLoading || this is AuthSuccess;
  bool get isVerifyEmail =>
      this is VerifyEmailError ||
      this is VerifyEmailLoading ||
      this is VerifyEmailSuccess;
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
