import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/username_auth_repository.dart';
import 'package:walkwing/app/utils/dio_error_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UsernameLoginController extends GetxController {
  UsernameLoginController({
    required UsernameAuthRepository usernameAuthRepository,
  }) : _usernameAuthRepository = usernameAuthRepository;

  final UsernameAuthRepository _usernameAuthRepository;
  RxBool isLoading = false.obs;

  Future<Result<void>> login(String username, String password) async {
    isLoading.value = true;
    final result = await _usernameAuthRepository.login(
      username: username,
      password: password,
    );
    isLoading.value = false;
    if (result is Error<void>) {
      final msg = extractErrorDetail(result.error as DioException);
      logger.e(msg, error: result.error);
      return Result.error(Exception(msg));
    }
    return result;
  }
}
