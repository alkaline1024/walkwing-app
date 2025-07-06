import 'dart:async';
import 'dart:io';

import 'package:chopper/chopper.dart';
import 'package:get/get.dart' as getx;
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/data/services/api/walkwing_api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';

/// Refactored ApiClient using Chopper and Walkwingapi singleton
class ApiClient {
  factory ApiClient() {
    return _instance;
  }

  ApiClient._internal() {
    api = WalkwingApiClient(
      authenticator: ApiAuthenticator(getx.Get.find()),
      interceptors: [
        AuthInterceptor(getx.Get.find()),
      ],
    ).api;
  }
  static final ApiClient _instance = ApiClient._internal();
  late final Walkwingapi api;
}

class AuthInterceptor implements Interceptor {
  AuthInterceptor(this._repo);

  final AuthRepository _repo;

  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(
    Chain<BodyType> chain,
  ) async {
    logger.i(_repo.authHeader);
    final request = applyHeader(
      chain.request,
      'authorization',
      _repo.authHeader,
      override: false,
    );

    final response = await chain.proceed(request);

    if (response.statusCode == HttpStatus.unauthorized) {
      _repo.logout();
      // Navigate to some login page or just request new token
    }

    return response;
  }
}

class ApiAuthenticator implements Authenticator {
  ApiAuthenticator(this._repo);

  final AuthRepository _repo;
  Completer<String>? _completer;

  @override
  FutureOr<Request?> authenticate(
    Request request,
    Response response, [
    Request? originalRequest,
  ]) async {
    logger.d('response.statusCode: ${response.statusCode}\n'
        'request Retry-Count: ${request.headers['Retry-Count'] ?? 0}');

    // 401
    if (response.statusCode == HttpStatus.unauthorized) {
      // Trying to update token only 1 time
      if (request.headers['Retry-Count'] != null) {
        logger.d(
          'Unable to refresh token, retry count exceeded',
        );
        return null;
      }

      try {
        final newToken = await _refreshToken();

        return applyHeaders(
          request,
          {
            HttpHeaders.authorizationHeader: newToken,
            // Setting the retry count to not end up in an infinite loop
            // of unsuccessful updates
            'Retry-Count': '1',
          },
        );
      } catch (e) {
        logger.d('Unable to refresh token: $e');
        return null;
      }
    }

    return null;
  }

  Future<String> _refreshToken() {
    var completer = _completer;
    if (completer != null && !completer.isCompleted) {
      logger.d('Token refresh is already in progress');
      return completer.future;
    }

    completer = Completer<String>();
    _completer = completer;

    _repo.refreshAccessToken().then((_) {
      // Completing with a new token
      completer?.complete(_repo.accessToken);
    }).onError((error, stackTrace) {
      // Completing with an error
      completer?.completeError(error ?? 'Refresh token error', stackTrace);
    });

    return completer.future;
  }

  @override
  AuthenticationCallback? get onAuthenticationFailed =>
      throw UnimplementedError();

  @override
  AuthenticationCallback? get onAuthenticationSuccessful =>
      throw UnimplementedError();
}
