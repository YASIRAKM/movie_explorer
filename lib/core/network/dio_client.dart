import 'package:dio/dio.dart';
import 'interceptors/api_interceptor.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://www.omdbapi.com/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    dio.interceptors.addAll([
      ApiInterceptor(),
      LogInterceptor(responseBody: true, requestBody: true),
    ]);
  }
}
