import 'package:walkwing/app/data/models/login_request_model.dart';
import 'package:walkwing/app/data/models/login_response_model.dart';
import 'package:walkwing/app/data/services/api/auth_api_client.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UsernameAuthRepository {
  UsernameAuthRepository({
    required AuthApiClient authApiClient,
    required GetStorageService getStorageService,
  })  : _authApiClient = authApiClient,
        _getStorageService = getStorageService;

  final AuthApiClient _authApiClient;
  final GetStorageService _getStorageService;
  bool? _isAuthenticated;
  String? _accessToken;

  /// Fetch token from storage
  void _fetch() {
    final result = _getStorageService.fetchAccessToken();
    switch (result) {
      case Ok<String?>():
        _accessToken = result.value;
        _isAuthenticated = result.value != null;
      case Error<String?>():
        logger.e(
          'Failed to fech Token from SharedPreferences',
          error: result.error,
        );
    }
  }

  // String? _authHeaderProvider() =>
  //     _accessToken != null ? 'Bearer $_authToken' : null;

  bool get isAuthenticated {
    // Status is cached
    if (_isAuthenticated != null) {
      return _isAuthenticated!;
    }
    // No status cached, fetch from storage
    _fetch();
    return _isAuthenticated ?? false;
  }

  Future<Result<void>> login({
    required String username,
    required String password,
  }) async {
    final result = await _authApiClient
        .login(LoginRequestModel(username: username, password: password));
    switch (result) {
      case Ok<LoginResponseModel>():
        logger.i('User logged in');
        // Set auth status
        _isAuthenticated = true;
        _accessToken = result.value.accessToken;
        // logger
        //   ..d(_isAuthenticated)
        //   ..d(_accessToken);
        // Save token using GetStorage
        return _getStorageService.saveAccessToken(_accessToken);
      case Error<LoginResponseModel>():
        logger.e('Error logging in: ${result.error}');
        return Result.error(result.error);
    }
  }

  Result<void> logout() {
    logger.i('User logged out');
    // Clear stored auth token
    final result = _getStorageService.saveAccessToken(null);
    if (result is Error<void>) {
      logger.e('Failed to clear stored auth token');
    }
    // Clear token in ApiClient
    _accessToken = null;
    // Clear authenticated status
    _isAuthenticated = false;
    return result;
  }
}
