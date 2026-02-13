import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:walkwing/app/config/app_key.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/ui/widgets/form.dart';
import 'package:walkwing/app/ui/widgets/dialog_html_viewer.dart';
import 'package:walkwing/app/data/repositories/content_repository.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class AuthPage extends GetView<AuthController> {
  AuthPage({super.key});
  final _formKey = GlobalKey<FormBuilderState>();

  Future<void> _submit(BuildContext context) async {
    _formKey.currentState?.saveAndValidate();
    if (_formKey.currentState!.isValid) {
      final value = _formKey.currentState!.value;
      if (controller.isLogin.value) {
        final result = await controller.login(
          value['username'].toString(),
          value['password'].toString(),
        );
        _handleLoginResult(context, result);
      } else {
        if (value['password'] != value['confirmPassword']) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.passwordsDoNotMatch),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
          return;
        }

        final result = await controller.register(
          username: value['username'].toString(),
          password: value['password'].toString(),
          email: value['email'].toString(),
          firstName: value['firstName']?.toString(),
          lastName: value['lastName']?.toString(),
          phoneNumber: value['phoneNumber']?.toString(),
        );

        if (result is Ok) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.registrationSuccessfulPleaseLogin),
                backgroundColor: Colors.green,
              ),
            );
            controller.switchToLogin();
          }
        } else if (result is Error) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    '${context.l10n.failedToLogin}: ${exceptionToMessage(result.error)}'),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        }
      }
    }
  }

  Future<void> _handleLoginResult(
      BuildContext context, Result<void> result) async {
    if (result is Ok) {
      final storage = Get.find<GetStorageService>();
      if (storage.getShowIntro()) {
        storage.setShowIntro(value: false);
        await Get.offAllNamed<void>(AppRoutes.INTRO);
      } else {
        await Get.offAllNamed<void>(AppRoutes.HOME);
      }
    } else if (result is Error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${context.l10n.failedToLogin}: ${exceptionToMessage(result.error)}'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _authenticateWithGoogle(BuildContext context) async {
    try {
      final googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize(
        serverClientId: AppKey.googleServerClientId,
      );
      final account = await googleSignIn.authenticate(
        scopeHint: ['email'],
      );
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        throw Exception('Google Sign-In failed: No ID token received');
      }
      await _loginWithGoogle(context, idToken);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${context.l10n.failedToLogin}: ${exceptionToMessage(error)}'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _loginWithGoogle(BuildContext context, String idToken) async {
    final result = await controller.loginWithGoogle(idToken);
    _handleLoginResult(context, result);
  }

  Future<void> _authenticateWithApple(BuildContext context) async {
    try {
      print('Starting Apple Sign-In process V2');

      final credential = await Future.microtask(() {
        return SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
        );
      });

      print('Apple Credential: $credential');

      final identityToken = credential.identityToken;
      if (identityToken == null) {
        throw Exception('Apple Sign-In failed: No identity token received');
      }

      print('Apple Identity Token: $identityToken');

      await _loginWithApple(
        context: context,
        identityToken: identityToken,
        authorizationCode: credential.authorizationCode,
        userIdentifier: credential.userIdentifier,
        email: credential.email,
        fullName: credential.givenName != null
            ? '${credential.givenName} ${credential.familyName ?? ''}'.trim()
            : null,
      );
    } catch (error) {
      print('Apple Sign-In failed: $error');
      if (context.mounted) {
        Get.snackbar(
          context.l10n.failedToLogin,
          exceptionToMessage(error),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Theme.of(context).colorScheme.error,
        );
      }
    }
  }

  Future<void> _loginWithApple({
    required BuildContext context,
    required String identityToken,
    String? authorizationCode,
    String? userIdentifier,
    String? email,
    String? fullName,
  }) async {
    final result = await controller.loginWithApple(
      identityToken: identityToken,
      authorizationCode: authorizationCode,
      appleUserId: userIdentifier,
      email: email,
      fullName: fullName,
    );
    _handleLoginResult(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return NoauthLayout(
      title: l10n.login,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),

              // logo
              Center(
                child: Column(
                  children: [
                    Container(
                      child: SizedBox(
                        width: 120,
                        height: 120,
                        child: Image.asset(
                          'assets/images/walkwing_logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                        children: [
                          TextSpan(
                              text: 'WalkWing',
                              style:
                                  TextStyle(color: theme.colorScheme.primary)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Explore. Walk. Discover.',
                      style: TextStyle(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 48),

              // tab switcher (Login / Register)
              Obx(() => Container(
                    height: 56,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: controller.isLogin.value
                                ? null
                                : controller.switchToLogin,
                            behavior: HitTestBehavior.opaque,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: controller.isLogin.value
                                    ? theme.colorScheme.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(26),
                              ),
                              child: Text(
                                l10n.login,
                                style: TextStyle(
                                  color: controller.isLogin.value
                                      ? Colors.black
                                      : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: !controller.isLogin.value
                                ? null
                                : controller.switchToRegister,
                            behavior: HitTestBehavior.opaque,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: !controller.isLogin.value
                                    ? theme.colorScheme.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(26),
                              ),
                              child: Text(
                                l10n.register,
                                style: TextStyle(
                                  color: !controller.isLogin.value
                                      ? Colors.black
                                      : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),

              const SizedBox(height: 32),

              Obx(() => Column(
                    children: [
                      if (!controller.isLogin.value) ...[
                        AppTextFormField(
                          key: const ValueKey('register_username'),
                          name: 'username',
                          label: l10n.username,
                          required: true,
                          hintText: l10n.chooseAUsername,
                          prefixIcon: const Icon(LucideIcons.user),
                        ),
                        const SizedBox(height: 16),
                        AppTextFormField(
                          name: 'email',
                          label: l10n.email,
                          required: true,
                          hintText: l10n.enterYourEmail,
                          prefixIcon: const Icon(LucideIcons.mail),
                          additionalValidators: [
                            FormBuilderValidators.email(),
                          ],
                        ),
                        const SizedBox(height: 16),
                        AppPasswordFormField(
                          key: const ValueKey('register_password'),
                          name: 'password',
                          label: l10n.password,
                          required: true,
                          hintText: l10n.createAPassword,
                          prefixIcon: const Icon(LucideIcons.lock),
                          showStrengthMeter: true,
                          additionalValidators: [
                            FormBuilderValidators.match(
                              RegExp(
                                  r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[a-zA-Z\d]{8,}$'),
                              errorText: l10n.passwordValidationError,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        AppPasswordFormField(
                          name: 'confirmPassword',
                          label: l10n.confirmPassword,
                          required: true,
                          hintText: l10n.confirmYourPassword,
                          prefixIcon: const Icon(LucideIcons.lock),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: AppTextFormField(
                                name: 'firstName',
                                label: l10n.firstName,
                                required: false,
                                hintText: l10n.firstName,
                                prefixIcon: const Icon(LucideIcons.user),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: AppTextFormField(
                                name: 'lastName',
                                label: l10n.lastName,
                                required: false,
                                hintText: l10n.lastName,
                                prefixIcon: const Icon(LucideIcons.user),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        AppTextFormField(
                          name: 'phoneNumber',
                          label: l10n.phoneNumber,
                          required: false,
                          hintText: l10n.enterYourPhoneNumber,
                          prefixIcon: const Icon(LucideIcons.phone),
                        ),
                        const SizedBox(height: 16),
                      ] else ...[
                        AppTextFormField(
                          key: const ValueKey('login_username'),
                          name: 'username',
                          label: l10n.username,
                          required: true,
                          hintText: l10n.enterYourUsername,
                          prefixIcon: const Icon(LucideIcons.user),
                        ),
                        const SizedBox(height: 16),
                        AppPasswordFormField(
                          key: const ValueKey('login_password'),
                          name: 'password',
                          label: l10n.password,
                          required: true,
                          hintText: l10n.enterYourPassword,
                          prefixIcon: const Icon(LucideIcons.lock),
                        ),
                      ],
                    ],
                  )),

              // forgot password / accept tos
              Obx(() {
                if (controller.isLogin.value) {
                  return Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Get.toNamed<void>(AppRoutes.FORGOT_PASSWORD);
                      },
                      child: Text(
                        l10n.forgotPassword,
                        style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                } else {
                  return Column(
                    children: [
                      const SizedBox(height: 4),
                      FormBuilderCheckbox(
                        name: 'accept_terms',
                        visualDensity:
                            const VisualDensity(horizontal: -4, vertical: -4),
                        contentPadding: EdgeInsets.zero,
                        title: RichText(
                          text: TextSpan(
                            style: TextStyle(
                                color: theme.textTheme.bodyMedium?.color,
                                fontSize: 14),
                            children: [
                              TextSpan(text: l10n.iAgreeToThe),
                              TextSpan(
                                text: l10n.termsOfService,
                                style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => _showTermsOfService(context),
                              ),
                              TextSpan(text: l10n.andText),
                              TextSpan(
                                text: l10n.privacyPolicy,
                                style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => _showPrivacyPolicy(context),
                              ),
                            ],
                          ),
                        ),
                        validator: FormBuilderValidators.equal(
                          true,
                          errorText: l10n.youMustAcceptTermsToContinue,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          filled: false,
                          isDense: true,
                        ),
                      ),
                    ],
                  );
                }
              }),

              const SizedBox(height: 24),

              // login/register button
              Obx(
                () => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : SubmitButton(
                        title: controller.isLogin.value
                            ? l10n.login
                            : l10n.createAccount,
                        onPressed: () => _submit(context),
                      ),
              ),

              const SizedBox(height: 40),

              // Divider "Or continue with"
              Obx(() => Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          controller.isLogin.value
                              ? l10n.orContinueWith
                              : l10n.orRegisterWith,
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.5),
                              fontSize: 14),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  )),

              const SizedBox(height: 24),

              // Apple Login Button (iOS only)
              if (GetPlatform.isIOS) ...[
                Obx(() => ElevatedButton.icon(
                      onPressed: () => _authenticateWithApple(context),
                      icon: SizedBox(
                        width: 30,
                        height: 30,
                        child: Image.asset(
                          'assets/images/apple_logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              Icon(Icons.g_mobiledata, size: 30),
                        ),
                      ),
                      label: Text(controller.isLogin.value
                          ? l10n.signInWithApple
                          : l10n.signUpWithApple),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      ),
                    )),
                const SizedBox(height: 12),
              ],

              // Google Login Button
              Obx(() => ElevatedButton.icon(
                    onPressed: () => _authenticateWithGoogle(context),
                    icon: SizedBox(
                      width: 30,
                      height: 30,
                      child: Image.asset(
                        'assets/images/google_g_logo.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.g_mobiledata, size: 30),
                      ),
                    ),
                    label: Text(controller.isLogin.value
                        ? l10n.signInWithGoogle
                        : l10n.signUpWithGoogle),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                  )),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  /// Shows Terms of Service in a modal dialog.
  Future<void> _showTermsOfService(BuildContext context) async {
    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final repository = Get.find<ContentRepository>();
      final result = await repository.getTermsAndCondition();

      if (!context.mounted) return;

      // Close loading indicator
      Navigator.of(context).pop();

      switch (result) {
        case Ok():
          final htmlContent = result.value?.content ?? '';
          if (htmlContent.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.noDataAvailable),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
            return;
          }

          await showHtmlDialog(
            context,
            title: context.l10n.termsOfService,
            htmlContent: htmlContent,
          );

        case Error():
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.noDataAvailable),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }
    } catch (e) {
      if (!context.mounted) return;
      Navigator.of(context).pop(); // Close loading indicator
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  /// Shows Privacy Policy in a modal dialog.
  Future<void> _showPrivacyPolicy(BuildContext context) async {
    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final repository = Get.find<ContentRepository>();
      final result = await repository.getPrivacyPolicy();

      if (!context.mounted) return;

      // Close loading indicator
      Navigator.of(context).pop();

      switch (result) {
        case Ok():
          final htmlContent = result.value;
          if (htmlContent.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.l10n.noDataAvailable),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
            return;
          }

          await showHtmlDialog(
            context,
            title: context.l10n.privacyPolicy,
            htmlContent: htmlContent,
            customStyle: {}, // Empty style to preserve original HTML CSS
          );

        case Error():
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.noDataAvailable),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }
    } catch (e) {
      if (!context.mounted) return;
      Navigator.of(context).pop(); // Close loading indicator
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}
