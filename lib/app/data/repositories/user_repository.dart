import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UserRepository {
  UserRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;
  User? _user;

  User? get user => _user;

  /// Fetch the current user's information
  Future<Result<void>> fetchUser() async {
    final response = await _api.apiV1AuthMeGet();
    if (response.isSuccessful) {
      _user = response.body;
      return const Result.ok(null);
    } else {
      logger.e(AppException(response.error!));
      return Result.error(AppException(response.error!));
    }
  }

  /// Reset user state (useful for logout)
  void reset() {
    _user = null;
  }
}
