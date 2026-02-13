import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class AuthController extends GetxController {
  AuthController({
    required AuthRepository authRepository,
  }) : _authRepository = authRepository;

  final AuthRepository _authRepository;
  RxBool isLoading = false.obs;
  RxBool isLogin = true.obs;
  RxBool isSendingResetLink = false.obs;

  void switchToLogin() {
    isLogin.value = true;
    Get.offNamed(AppRoutes.LOGIN);
  }

  void switchToRegister() {
    isLogin.value = false;
    Get.offNamed(AppRoutes.REGISTER);
  }

  Future<Result<void>> login(String username, String password) async {
    isLoading.value = true;
    final result = await _authRepository.login(
      username: username,
      password: password,
    );
    isLoading.value = false;
    if (result is Error<void>) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  Future<Result<void>> register({
    required String username,
    required String password,
    required String email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
  }) async {
    isLoading.value = true;
    final result = await _authRepository.register(
      username: username,
      password: password,
      email: email,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
    );
    isLoading.value = false;
    if (result is Error<void>) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  Future<Result<void>> forgotPassword(String email) async {
    isSendingResetLink.value = true;
    final result = await _authRepository.forgotPassword(
      email: email,
    );
    isSendingResetLink.value = false;
    if (result is Error<void>) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  Future<Result<void>> loginWithGoogle(String idToken) async {
    isLoading.value = true;
    final result = await _authRepository.loginWithGoogle(idToken: idToken);
    isLoading.value = false;
    if (result is Error<void>) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  Future<Result<void>> loginWithApple({
    required String identityToken,
    String? authorizationCode,
    String? appleUserId,
    String? email,
    String? fullName,
  }) async {
    isLoading.value = true;

    final result = await _authRepository.loginWithApple(
      identityToken: identityToken,
      authorizationCode: authorizationCode,
      appleUserId: appleUserId,
      email: email,
      fullName: fullName,
    );

    isLoading.value = false;

    if (result is Error<void>) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  Result<void> logout() {
    isLoading.value = true;
    try {
      _authRepository.logout();
      logger.i('User logged out');
    } on Exception catch (e) {
      logger.e('Failed to log out', error: e);
      return Result.error(e);
    } finally {
      isLoading.value = false;
    }
    return const Result.ok(null);
  }
}
