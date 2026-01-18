import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:task/core/utils/constants.dart';
import 'package:task/core/utils/storage/secure_storage.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: APIConstants.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: Duration(milliseconds: 500),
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
        onResponse: (response, handler) {
          final data = response.data;
          if ((data is Map && data['status'] == false) ||
              data['status'] == null) {
            return handler.reject(
              DioException(
                requestOptions: response.requestOptions,
                response: response,
              ),
            );
          }
          return handler.next(response);
        },
      ),
    );
    return dio;
  }
}
