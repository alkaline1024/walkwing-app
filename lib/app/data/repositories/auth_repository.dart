import 'package:walkwing/app/data/models/login_request_model.dart';
import 'package:walkwing/app/data/models/refresh_token/refresh_token_request_model.dart';
import 'package:walkwing/app/data/models/register_request_model.dart';
import 'package:walkwing/app/data/services/api/auth_api_client.dart';
import 'package:walkwing/app/data/services/dio_service.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class AuthRepository {
  AuthRepository({
    required AuthApiClient authApiClient,
    required GetStorageService getStorageService,
    required DioService dioService,
  })  : _authApiClient = authApiClient,
        _getStorageService = getStorageService,
        _dioService = dioService {
    _dioService.authHeader = _authHeader;
    _dioService.refreshAccessToken = _refreshAccessToken;
  }

  Result<void> _setAuthTokensAndPersist(
    String accessToken,
    String refreshToken,
  ) {
    _isAuthenticated = true;
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _getStorageService.saveRefreshToken(_refreshToken);
    return _getStorageService.saveAccessToken(_accessToken);
  }

  final AuthApiClient _authApiClient;
  final GetStorageService _getStorageService;
  final DioService _dioService;
  bool? _isAuthenticated;
  String? _accessToken;
  String? _refreshToken;

  String? _authHeader() => _accessToken != null ? 'Bearer $_accessToken' : null;

  /// Fetch access token from storage
  void _fetchAccessToken() {
    final result = _getStorageService.fetchAccessToken();
    switch (result) {
      case Ok<String?>():
        _accessToken = result.value;
        _isAuthenticated = result.value != null;
      case Error<String?>():
        logger.e(
          'Failed to fetch Access Token from Storage',
          error: result.error,
        );
    }
  }

  /// Fetch refresh token from storage
  void _fetchRefreshToken() {
    final result = _getStorageService.fetchRefreshToken();
    switch (result) {
      case Ok<String?>():
        _refreshToken = result.value;
      case Error<String?>():
        logger.e(
          'Failed to fetch Refresh Token from Storage',
          error: result.error,
        );
    }
  }

  String? get authHeader =>
      _accessToken != null ? 'Bearer $_accessToken' : null;

  bool get isAuthenticated {
    // Status is cached
    if (_isAuthenticated != null) {
      return _isAuthenticated!;
    }
    // No status cached, fetch from storage
    _fetchAccessToken();
    return _isAuthenticated ?? false;
  }

  Future<Result<void>> login({
    required String username,
    required String password,
  }) async {
    final result = await _authApiClient
        .login(LoginRequestModel(username: username, password: password));
    switch (result) {
      case Ok():
        return _setAuthTokensAndPersist(
          result.value.accessToken,
          result.value.refreshToken,
        );
      case Error():
        return result;
    }
  }

  Result<void> logout() {
    // Clear stored auth token
    final result = _getStorageService.saveAccessToken(null);
    if (result is Error<void>) {
      logger.e('Failed to clear stored auth token');
    }
    _accessToken = null;
    _refreshToken = null;
    _isAuthenticated = false;
    return result;
  }

  Future<Result<void>> register({
    required String username,
    required String password,
    required String phone,
    required String countryCode,
    required String email,
    required String firstName,
    required String lastName,
    required String birthdate,
    required String gender,
    required Address address,
  }) async {
    final result = await _authApiClient.register(
      RegisterRequestModel(
        username: username,
        password: password,
        phone: phone,
        countryCode: countryCode,
        email: email,
        firstName: firstName,
        lastName: lastName,
        birthdate: birthdate,
        gender: gender,
        address: address,
      ),
    );
    switch (result) {
      case Ok():
        logger.d('User Registered');
        return const Result.ok(null);
      case Error():
        return result;
    }
  }

  Future<Result<void>> _refreshAccessToken({
    String grantType = 'refresh_token',
  }) async {
    _fetchRefreshToken();
    if (_refreshToken == null) {
      return Result.error(Exception('Refresh token not exists'));
    }
    final result = await _authApiClient.refreshToken(
      RefreshTokenRequestModel(
        grantType: grantType,
        refreshToken: _refreshToken!,
      ),
    );
    switch (result) {
      case Ok():
        logger.d('token refreshed');
        return _setAuthTokensAndPersist(
          result.value.accessToken,
          result.value.refreshToken,
        );
      case Error():
        logger.e('Failed to refresh token', error: result.error);
        logout();
        return result;
    }
  }
}
