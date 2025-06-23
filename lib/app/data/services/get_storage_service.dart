import 'package:get_storage/get_storage.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class GetStorageService {
  static const _accessTokenKey = 'ACCESS_TOKEN';
  static const _showIntroKey = 'SHOW_INTRO';
  final GetStorage _storage = GetStorage();

  Result<String?> fetchAccessToken() {
    try {
      final token = _storage.read<String>(_accessTokenKey);
      return Result.ok(token);
    } on Exception catch (e) {
      logger.w(
        'Failed to get token from GetStorage',
        error: e,
      );
      return Result.error(e);
    }
  }

  Result<void> saveAccessToken(String? token) {
    try {
      if (token == null) {
        _storage.remove(_accessTokenKey);
        logger.i('Removed token from GetStorage');
      } else {
        _storage.write(_accessTokenKey, token);
        logger.i('Saved token to GetStorage');
      }
      return const Result.ok(null);
    } on Exception catch (e) {
      logger.w(
        'Failed to save token to GetStorage',
        error: e,
      );
      return Result.error(e);
    }
  }

  bool getShowIntro() {
    return _storage.read<bool>(_showIntroKey) ?? true;
  }

  void setShowIntro({required bool value}) {
    _storage.write(_showIntroKey, value);
  }
}
