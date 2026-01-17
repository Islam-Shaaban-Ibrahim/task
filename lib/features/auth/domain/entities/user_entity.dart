import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String name;
  final String email;
  final Role role;
  final String? verificationCode;
  final String updatedAt;
  final String createdAt;
  final int id;
  final bool isBanned;

  const UserEntity({
    required this.name,
    required this.email,
    required this.role,
    required this.isBanned,
    this.verificationCode,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  @override
  List<Object?> get props => [
    name,
    email,
    role,
    verificationCode,
    updatedAt,
    isBanned,
    createdAt,
    id,
  ];
  bool get isVerified => verificationCode == null;
}

class RegisterParams {
  final String email;
  final String password;
  final String passwordConfirmation;
  final String name;
  RegisterParams({
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }
}

enum Role { user, admin, manager }
