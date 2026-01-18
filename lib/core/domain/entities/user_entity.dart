// ignore_for_file: public_member_api_docs, sort_constructors_first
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

  UserEntity copyWith({
    String? name,
    String? email,
    Role? role,
    String? verificationCode,
    String? updatedAt,
    String? createdAt,
    int? id,
    bool? isBanned,
  }) {
    return UserEntity(
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      verificationCode: verificationCode ?? this.verificationCode,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
      id: id ?? this.id,
      isBanned: isBanned ?? this.isBanned,
    );
  }
}

enum Role { user, admin, manager }
