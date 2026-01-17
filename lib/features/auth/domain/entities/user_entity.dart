class UserEntity {
  final String name;
  final String email;
  final String role;
  final String? verificationCode;
  final String updatedAt;
  final String createdAt;
  final int id;

  const UserEntity({
    required this.name,
    required this.email,
    required this.role,
    this.verificationCode,
    required this.updatedAt,
    required this.createdAt,
    required this.id,
  });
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
