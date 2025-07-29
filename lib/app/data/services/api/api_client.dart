import 'dart:async';
import 'dart:io';

import 'package:chopper/chopper.dart';
import 'package:get/get.dart' as getx;
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

// request -> interceptors -> authenticator -> api
class ApiClient {
  ApiClient({
    required Authenticator authenticator,
    required List<Interceptor> interceptors,
  }) : api = Walkwingapi.create(
          baseUrl: Uri.parse(AppInformation.apiURI),
          authenticator: authenticator,
          interceptors: interceptors,
        );
  final Walkwingapi api;
}

class AuthInterceptor implements Interceptor {
  AuthInterceptor(this._repo);

  final AuthRepository _repo;

  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(
    Chain<BodyType> chain,
  ) async {
    final request = applyHeader(
      chain.request,
      'authorization',
      _repo.authHeader,
      override: false,
    );

    final response = await chain.proceed(request);

    if (!response.isSuccessful) logger.e(response.error);

    if (response.statusCode == HttpStatus.unauthorized) {
      logger.t('unauthorized');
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
    logger.t('response.statusCode: ${response.statusCode}\n'
        'request Retry-Count: ${request.headers['Retry-Count'] ?? 0}\n'
        '$originalRequest');

    // 401 && 403
    if (response.statusCode == HttpStatus.unauthorized ||
        response.statusCode == HttpStatus.forbidden) {
      // Trying to update token only 1 time
      if (request.headers['Retry-Count'] != null) {
        logger.d(
          'Unable to refresh token, retry count exceeded',
        );
        return null;
      }

      try {
        final authHeader = await _refreshToken();

        return applyHeaders(
          request,
          {
            HttpHeaders.authorizationHeader: authHeader,
            // Setting the retry count to not end up in an infinite loop
            // of unsuccessful updates
            'Retry-Count': '1',
          },
        );
      } catch (e) {
        logger.e('Unable to refresh token: $e');
        _repo.logout();
        await getx.Get.offAllNamed(AppRoutes.LOGIN_OPTION);
        return null;
      }
    }

    return null;
  }

  Future<String> _refreshToken() async {
    var completer = _completer;
    if (completer != null && !completer.isCompleted) {
      logger.d('Token refresh is already in progress');
      return completer.future;
    }

    completer = Completer<String>();
    _completer = completer;

    final result = await _repo.refreshAccessToken();
    switch (result) {
      case Ok():
        completer.complete(_repo.authHeader);
      // ignore: pattern_never_matches_value_type
      case Error():
        completer.completeError(result.error, StackTrace.current);
    }
    return completer.future;
  }

  @override
  AuthenticationCallback? get onAuthenticationFailed => null;
  @override
  AuthenticationCallback? get onAuthenticationSuccessful => null;
}
