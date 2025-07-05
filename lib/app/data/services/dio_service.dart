import 'package:dio/dio.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

/// Adds the `Authentication` header to a header configuration.
typedef AuthHeader = String? Function();
typedef FetchRefreshToken = Future<Result<void>> Function();

class DioService {
  DioService() : _dio = Dio(BaseOptions(baseUrl: AppInformation.apiURI)) {
    _dio.interceptors.add(
      QueuedInterceptorsWrapper(
        onRequest: (options, handler) async {
          // Check if access token header should be skipped
          final skipToken = options.extra['skipAccessToken'] == true;
          if (!skipToken) {
            final authHeader = _authHeader?.call();
            if (authHeader != null) {
              options.headers['Authorization'] = authHeader;
            }
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          logger.d('[onResponse] '
              '${response.requestOptions.path} | time:'
              '${DateTime.now().toIso8601String()}'
              '\n\tStatus: ${response.statusCode}'
              '\n\tData: ${response.data}');
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          // If 401, try to refresh token and retry
          if (_isUnauthorized(e)) {
            await _fetchRefreshToken?.call();
            final authHeader = _authHeader?.call();
            if (authHeader != null) {
              // retry the request
              final clonedRequest =
                  _cloneRequestWithAuthHeader(e.requestOptions, authHeader);
              try {
                final response = await _dio.fetch(clonedRequest);
                return handler.resolve(response);
              } catch (e) {
                return handler.next(e as DioException);
              }
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  AuthHeader? _authHeader;
  FetchRefreshToken? _fetchRefreshToken;

  final Dio _dio;
  // _isRefreshing flag is no longer needed with QueuedInterceptorsWrapper

  Dio get client => _dio;

  // ignore: avoid_setters_without_getters
  set authHeader(AuthHeader? authHeader) {
    _authHeader = authHeader;
  }

  // ignore: avoid_setters_without_getters
  set refreshAccessToken(FetchRefreshToken? refreshToken) {
    _fetchRefreshToken = refreshToken;
  }

  bool _isUnauthorized(DioException err) {
    return err.response?.statusCode == 401;
  }

  /// Call this to make a request without access token header
  Options noAuth([Options? options]) =>
      (options ?? Options()).copyWith(extra: {'skipAccessToken': true});

  RequestOptions _cloneRequestWithAuthHeader(
    RequestOptions requestOptions,
    String authHeader,
  ) {
    final newHeaders = Map<String, dynamic>.from(requestOptions.headers);
    newHeaders['Authorization'] = authHeader;
    return requestOptions.copyWith(headers: newHeaders);
  }
}
