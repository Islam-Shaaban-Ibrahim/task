import 'package:task/features/auth/domain/entities/user_entity.dart';

class UserModel {
  final String name;
  final String email;
  final String role;
  final String? verificationCode;
  final String updatedAt;
  final String createdAt;
  final int id;

  const UserModel({
    required this.name,
    required this.email,
    required this.role,
    this.verificationCode,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['name'] as String,
    email: json['email'] as String,
    role: json['role'] as String,
    verificationCode: json['verification_code'] as String?,
    updatedAt: json['updated_at'] as String,
    createdAt: json['created_at'] as String,
    id: json['id'] as int,
  );
}

extension UserModelMapper on UserModel {
  UserEntity get toEntity => UserEntity(
    id: id,
    name: name,
    email: email,
    role: role,
    verificationCode: verificationCode,
    updatedAt: updatedAt,
    createdAt: createdAt,
  );
}
