import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/utils/constants.dart';
import 'package:task/features/auth/data/data_source/auth_data_source.dart';
import 'package:task/core/data/models/user_model.dart';
import 'package:task/features/auth/domain/use_cases/register_use_case.dart';
import 'package:task/features/auth/domain/use_cases/reset_password_use_case.dart';

@LazySingleton(as: AuthDataSource)
class AuthDataSourceImpl implements AuthDataSource {
  final Dio _dio;
  const AuthDataSourceImpl(this._dio);

  @override
  Future<UserModel> register(RegisterParams params) async {
    final response = await _dio.post(
      APIConstants.registerEndPoint,
      data: params.toMap(),
    );
    return UserModel.fromJson(response.data['data']);
  }

  @override
  Future<bool> verifyEmail({
    required String email,
    required String verificationCode,
  }) async {
    final response = await _dio.post(
      APIConstants.verifyEmailEndPoint,
      data: {'email': email, 'code': verificationCode},
    );
    return response.data['status'] ?? false;
  }

  @override
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      APIConstants.loginEndPoint,
      data: {'email': email, 'password': password},
    );
    return response.data['data'];
  }

  @override
  Future<bool> forgotPassword({required String email}) async {
    final response = await _dio.post(
      APIConstants.forgotPasswordEmailEndPoint,
      data: {'email': email},
    );
    return response.data['status'] ?? false;
  }

  @override
  Future<bool> resetPassword(ResetPasswordParams params) async {
    final response = await _dio.post(
      APIConstants.resetPasswordEmailEndPoint,
      data: params.toMap(),
    );
    return response.data['status'] ?? false;
  }

  @override
  Future<Map<String, dynamic>> socialLogin() async {
    try {
      // we need to create Google account so that we can get token
      final token = await _getGoogleToken();
    } catch (e) {}

    final response = await _dio.post(
      APIConstants.socialLoginEndPoint,
      data: {'access_token': 'token', 'provider': 'google'},
    );
    return response.data['data'];
  }
}

Future<String?> _getGoogleToken() async {
  final googleSignIn = GoogleSignIn.instance;

  await googleSignIn.initialize(serverClientId: 'SERVER_CLIENT_ID');
  final googleAccount = await googleSignIn.authenticate();

  final idToken = googleAccount.authentication.idToken;

  return idToken;
}
