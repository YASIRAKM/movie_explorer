import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  static const String _apiKey = '8711112';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters.addAll({'apikey': _apiKey});
    super.onRequest(options, handler);
  }
}
