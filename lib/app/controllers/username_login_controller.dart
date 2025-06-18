import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/username_auth_repository.dart';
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
    if (result is Error<void>) {
      logger.e('Login failed! ${result.error}');
    }
    isLoading.value = false;
    return result;
  }
}
