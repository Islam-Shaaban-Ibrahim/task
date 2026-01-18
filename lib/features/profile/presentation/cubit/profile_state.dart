import 'package:equatable/equatable.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

final class ProfileInitial extends ProfileState {
  const ProfileInitial();
  @override
  List<Object> get props => [];
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
  @override
  List<Object> get props => [];
}

final class ProfileSuccess extends ProfileState {
  final UserEntity user;
  const ProfileSuccess(this.user);
  @override
  List<Object> get props => [user];
}

final class ProfileError extends ProfileState {
  final String error;
  const ProfileError(this.error);
  @override
  List<Object> get props => [error];
}
