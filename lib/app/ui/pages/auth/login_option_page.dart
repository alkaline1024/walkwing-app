import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/config/app_key.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class LoginOptionPage extends StatelessWidget {
  const LoginOptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            _Header(),
            Spacer(),
            _LoginButtonList(),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  static const _imageWidth = 253.0;
  static const _imageHeight = 206.0;

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image(
          image: AssetImage('assets/images/walkwing_logo.png'),
          width: _imageWidth,
          height: _imageHeight,
        ),
        _HeaderText(),
      ],
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Column(
      spacing: 16,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.welcomeTo,
          style: TextStyle(
            fontFamily: 'Staatliches',
            color: theme.colorScheme.primary,
            fontSize: 24,
            fontWeight: FontWeight.w400,
            height: 0.8,
          ),
        ),
        Text(
          l10n.walkwing,
          style: TextStyle(
            fontFamily: 'Staatliches',
            color: theme.colorScheme.primary,
            fontSize: 48,
            fontWeight: FontWeight.w400,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _LoginButtonList extends GetView<UsernameLoginController> {
  const _LoginButtonList();

  Future<void> _authenticateWithGoogle(BuildContext context) async {
    try {
      final googleSignIn = GoogleSignIn.instance;
      await googleSignIn.initialize(
        serverClientId: AppKey.googleServerClientId,
      );
      final account = await googleSignIn.authenticate(
        scopeHint: ['email'], // Specify required scopes
      );
      final idToken = account.authentication.idToken;
      if (idToken == null) {
        throw Exception('Google Sign-In failed: No ID token received');
      }
      await _loginWithGoogle(idToken);
      // } on GoogleSignInException catch (e) {
    } catch (error) {
      print('Google Sign-In failed: $error');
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

  Future<void> _loginWithGoogle(String idToken) async {
    final result = await controller.loginWithGoogle(idToken);
    if (result is Ok) {
      final storage = Get.find<GetStorageService>();
      if (storage.getShowIntro()) {
        // First time show intro, then set flag to false
        storage.setShowIntro(value: false);
        await Get.offAllNamed<void>(AppRoutes.INTRO);
      } else {
        await Get.offAllNamed<void>(AppRoutes.HOME);
      }
    } else if (result is Error) {
      throw Exception(
        'Failed to login with Google: ${result.error}',
      );
    }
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

      await _loginWithApple(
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

    if (result is Ok) {
      final storage = Get.find<GetStorageService>();
      if (storage.getShowIntro()) {
        storage.setShowIntro(value: false);
        await Get.offAllNamed<void>(AppRoutes.INTRO);
      } else {
        await Get.offAllNamed<void>(AppRoutes.HOME);
      }
    } else if (result is Error) {
      throw Exception(
        'Failed to login with Apple: ${result.error}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // _LoginButton(
        //   text: 'Continue with WhatsApp',
        //   icon: CupertinoIcons.padlock_solid,
        //   onPressed: () {},
        // ),
        // _LoginButton(
        //   text: l10n.continueWithLine,
        //   icon: CupertinoIcons.padlock_solid,
        //   onPressed: () {},
        // ),
        _LoginButton(
          text: l10n.continueWithGoogle,
          icon: Icons.mail,
          onPressed: () async => _authenticateWithGoogle(context),
        ),
        if (GetPlatform.isIOS)
          _LoginButton(
            text: l10n.continueWithApple,
            icon: Icons.apple,
            onPressed: () async => _authenticateWithApple(context),
          ),
        _LoginButton(
          text: l10n.signUp,
          icon: LucideIcons.userRoundPlus,
          onPressed: () async => await Get.toNamed(AppRoutes.REGISTRATION),
        ),
        _LoginButton(
          text: l10n.login,
          icon: LucideIcons.logIn,
          onPressed: () async => await Get.toNamed(AppRoutes.USERNAME_LOGIN),
        ),
      ],
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({
    required this.text,
    this.onPressed,
    this.icon,
  });

  final String text;
  final IconData? icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      ),
      onPressed: onPressed,
      icon: Icon(icon, color: Theme.of(context).colorScheme.onSurface),
      label: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'RobotoCondensed',
          fontWeight: FontWeight.w400,
          color: Theme.of(context).colorScheme.onSurface,
          fontSize: 16,
        ),
      ),
    );
  }
}
