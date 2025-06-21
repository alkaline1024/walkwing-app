import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/utils/result.dart';

class DioService {
  DioService() : _dio = Dio(BaseOptions(baseUrl: AppInformation.apiURI)) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Check if access token header should be skipped
          final skipToken = options.extra['skipAccessToken'] == true;
          if (!skipToken) {
            final storageService = Get.find<GetStorageService>();
            final result = storageService.fetchAccessToken();
            if (result is Ok<String?> && result.value != null) {
              options.headers['Authorization'] = 'Bearer ${result.value}';
            }
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          // If 401, try to refresh token and retry
          if (e.response?.statusCode == 401 && !_isRefreshing) {
            _isRefreshing = true;
            try {
              final newToken = await _refreshToken();
              if (newToken != null) {
                Get.find<GetStorageService>().saveAccessToken(newToken);
                // Retry original request with new token
                final opts = e.requestOptions;
                opts.headers['Authorization'] = 'Bearer $newToken';
                final cloneReq = await _dio.fetch<dynamic>(opts);
                return handler.resolve(cloneReq);
              }
            } catch (err) {
              // Token refresh failed, forward error
            } finally {
              _isRefreshing = false;
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  final Dio _dio;
  bool _isRefreshing = false;

  Dio get client => _dio;

  /// Call this to make a request without access token header
  Options noAuth([Options? options]) =>
      (options ?? Options()).copyWith(extra: {'skipAccessToken': true});

  /// Implement your token refresh logic here
  Future<String?> _refreshToken() async {
    // TODO: Implement refresh token logic (API call, etc.)
    // Example:
    // final response = await _dio.post('/auth/refresh', ...);
    // return response.data['accessToken'];
    return null;
  }
}
