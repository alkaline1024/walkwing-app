import 'package:walkwing/app/data/services/api/auth_api_client.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class AuthRepository {
  AuthRepository({
    required AuthApiClient authApiClient,
    required GetStorageService getStorageService,
  })  : _authApiClient = authApiClient,
        _getStorageService = getStorageService;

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
  bool? _isAuthenticated;
  String? _accessToken;
  String? _refreshToken;

  String? get accessToken => _accessToken;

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
    _refreshToken = null;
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

  String get authHeader => _accessToken != null ? 'Bearer $_accessToken' : '';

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
        .login(SignIn(username: username, password: password));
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

  Future<Result<void>> loginWithGoogle({required String idToken}) async {
    final result = await _authApiClient
        .loginWithGoogle(GoogleMobileSignIn(idToken: idToken));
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

  Future<Result<void>> loginWithApple({
    required String identityToken,
    String? authorizationCode,
    String? appleUserId,
    String? email,
    String? fullName,
  }) async {
    final result = await _authApiClient.loginWithApple(
      AppleMobileSignIn(
        identityToken: identityToken,
        authorizationCode: authorizationCode,
        appleUserId: appleUserId,
        email: email,
        fullName: fullName,
      ),
    );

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
    // Clear stored auth tokens (both access and refresh)
    final accessResult = _getStorageService.saveAccessToken(null);
    if (accessResult is Error<void>) {
      logger.e('Failed to clear stored access token');
    }

    final refreshResult = _getStorageService.saveRefreshToken(null);
    if (refreshResult is Error<void>) {
      logger.e('Failed to clear stored refresh token');
    }

    _accessToken = null;
    _refreshToken = null;
    _isAuthenticated = false;

    // Return error if either operation failed
    if (accessResult is Error<void>) return accessResult;
    if (refreshResult is Error<void>) return refreshResult;
    return const Result.ok(null);
  }

  Future<Result<void>> register({
    required String username,
    required String password,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
  }) async {
    final signUpParams = {
      'username': username,
      'password': password,
      if (email != null) 'email': email,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (phoneNumber != null) 'phone': phoneNumber,
    };
    final result = await _authApiClient.register(
      SignUp.fromJson(signUpParams),
    );
    switch (result) {
      case Ok():
        logger.d('User Registered');
        return const Result.ok(null);
      case Error():
        return result;
    }
  }

  Future<Result<void>> forgotPassword({
    required String email,
  }) async {
    final result = await _authApiClient.forgotPassword(email);
    switch (result) {
      case Ok():
        logger.d('Forgot Password request successful');
        return const Result.ok(null);
      case Error():
        return result;
    }
  }

  Future<Result<void>> refreshAccessToken({
    String grantType = 'refresh_token',
  }) async {
    _fetchRefreshToken();
    if (_refreshToken == null) {
      return Result.error(Exception('Refresh token not exists'));
    }
    final result = await _authApiClient.refreshToken(
      RefreshToken(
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
        return result;
    }
  }
}
