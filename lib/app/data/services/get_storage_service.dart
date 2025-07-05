import 'package:get_storage/get_storage.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class GetStorageService {
  static const _accessTokenKey = 'ACCESS_TOKEN';
  static const _refreshTokenKey = 'REFRESH_TOKEN';
  static const _showIntroKey = 'SHOW_INTRO';
  final GetStorage _storage = GetStorage();

  Result<String?> _fetchToken(String tokenKey) {
    try {
      final token = _storage.read<String>(tokenKey);
      return Result.ok(token);
    } on Exception catch (e) {
      logger.w(
        'Failed to get token from GetStorage',
        error: e,
      );
      return Result.error(e);
    }
  }

  Result<void> _saveToken(String tokenKey, String? token) {
    try {
      if (token == null) {
        _storage.remove(tokenKey);
        logger.d('Removed $tokenKey from GetStorage');
      } else {
        _storage.write(tokenKey, token);
        logger.d('Saved $tokenKey to GetStorage');
      }
      return const Result.ok(null);
    } on Exception catch (e) {
      logger.w(
        'Failed to save $tokenKey to GetStorage',
        error: e,
      );
      return Result.error(e);
    }
  }

  Result<String?> fetchAccessToken() => _fetchToken(_accessTokenKey);
  Result<String?> fetchRefreshToken() => _fetchToken(_refreshTokenKey);

  Result<void> saveAccessToken(String? token) =>
      _saveToken(_accessTokenKey, token);
  Result<void> saveRefreshToken(String? token) =>
      _saveToken(_refreshTokenKey, token);

  bool getShowIntro() {
    return _storage.read<bool>(_showIntroKey) ?? true;
  }

  void setShowIntro({required bool value}) {
    _storage.write(_showIntroKey, value);
  }
}
