import 'package:dio/dio.dart';
import '../utils/local_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final LocalStorageService _localStorageService;

  AuthInterceptor(this._localStorageService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _localStorageService.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }
}
