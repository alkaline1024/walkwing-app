import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class RegistrationController extends GetxController {
  RegistrationController({
    required AuthRepository authRepository,
  }) : _authRepository = authRepository;

  final AuthRepository _authRepository;

  // Form fields
  final username = ''.obs;
  final password = ''.obs;
  final confirmPassword = ''.obs;
  final firstName = ''.obs;
  final lastName = ''.obs;
  final email = ''.obs;

  // Loading state
  final isLoading = false.obs;

  Future<Result<void>> register() async {
    isLoading.value = true;

    final result = await _authRepository.register(
      username: username.toString(),
      password: password.toString(),
      email: email.value.isEmpty ? null : email.value,
      firstName: firstName.value.isEmpty ? null : firstName.value,
      lastName: lastName.value.isEmpty ? null : lastName.value,
    );
    isLoading.value = false;
    if (result is Error) {
      final detail = extractErrorDetail(result.error);
      logger.e(detail, error: result.error);
      return Result.error(Exception(detail));
    }
    return result;
  }

  // DEBUG: Skip to step 2 with autofill
  void debugAutoFillForm() {
    username.value = 'testuser';
    password.value = 'Testuser123';
    confirmPassword.value = 'Testuser123';
    firstName.value = 'Test';
    lastName.value = 'User';
    email.value = 'test@example.com';
  }

  Future<void> handleRegistrationResult(
    BuildContext context,
    Result<void> result,
  ) async {
    if (result is Ok) {
      Get.snackbar(
        context.l10n.successfullyRegistered,
        context.l10n.successfullyRegistered,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.primary,
      );
      // await Get.offAllNamed<void>(AppRoutes.OTP); // Disable for now
      await Get.offAllNamed(AppRoutes.HOME);
    } else if (result is Error) {
      Get.snackbar(
        context.l10n.failedToRegister,
        exceptionToMessage(result.error),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }
}
