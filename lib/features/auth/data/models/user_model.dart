import 'package:task/core/utils/helper_methods.dart';
import 'package:task/features/auth/domain/entities/user_entity.dart';

class UserModel {
  final String name;
  final String email;
  final Role role;
  final String? verificationCode;
  final String updatedAt;
  final String createdAt;
  final int id;
  final bool isBanned;

  const UserModel({
    required this.name,
    required this.email,
    required this.role,
    this.isBanned = false,
    this.verificationCode,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['name'] as String,
    email: json['email'] as String,
    role: getRole(json['role'] as String),
    verificationCode: json['verification_code'] as String?,
    updatedAt: json['updated_at'] as String,
    createdAt: json['created_at'] as String,
    isBanned: json['is_banned'] != null ? json['is_banned'] as bool : false,
    id: json['id'] as int,
  );

  Map<String, dynamic> toJson() => <String, dynamic>{
    'name': name,
    'email': email,
    'role': role.name,
    'verification_code': verificationCode,
    'updated_at': updatedAt,
    'created_at': createdAt,
    'is_banned': isBanned,
    'id': id,
  };
}

extension UserModelMapper on UserModel {
  UserEntity get toEntity => UserEntity(
    id: id,
    name: name,
    email: email,
    role: role,
    isBanned: isBanned,
    verificationCode: verificationCode,
    updatedAt: updatedAt,
    createdAt: createdAt,
  );
}
