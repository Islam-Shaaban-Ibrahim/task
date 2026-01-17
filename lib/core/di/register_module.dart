import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/constants.dart';
import 'package:task/core/storage/secure_storage.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: APIConstants.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SecureStorage().get(CacheConstants.tokenKey);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onResponse: (response, handler) async {
          if (response.data != null || response.data['status'] == false) {
            handler.reject(
              DioException(
                requestOptions: response.requestOptions,
                response: response,
              ),
            );
          }
        },
      ),
    );
    return dio;
  }
}
