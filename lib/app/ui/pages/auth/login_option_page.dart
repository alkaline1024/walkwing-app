import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:walkwing/app/routes/app_routes.dart';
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Welcome to',
          style: GoogleFonts.staatliches(
            color: theme.colorScheme.primary,
            fontSize: 24,
            fontWeight: FontWeight.w400,
            height: 0.8,
          ),
        ),
        Text(
          'WalkWing',
          style: GoogleFonts.staatliches(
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

class _LoginButtonList extends StatelessWidget {
  const _LoginButtonList();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LoginButton(
          text: 'Continue with WhatsApp',
          icon: CupertinoIcons.padlock_solid,
          onPressed: () {},
        ),
        _LoginButton(
          text: 'Continue with Google',
          icon: CupertinoIcons.padlock_solid,
          onPressed: () async {
            try {
              final googleSignIn = GoogleSignIn.instance;
              await googleSignIn.initialize(
                clientId: 'secret-client-id.apps.googleusercontent.com',
              );
              final GoogleSignInAccount account =
                  await googleSignIn.authenticate(
                scopeHint: ['email'], // Specify required scopes
              );
            } on GoogleSignInException catch (e) {
              print(
                  'Google Sign In error: code: ${e.code.name} description:${e.description} details:${e.details} error: $e');
            } catch (e) {
              print('Google Sign-In failed: $e');
              Get.snackbar('Google Sign-In Error', e.toString());
            }
          },
        ),
        _LoginButton(
          text: 'Continue with Line',
          icon: CupertinoIcons.padlock_solid,
          onPressed: () {},
        ),
        _LoginButton(
          text: 'Sign Up',
          icon: CupertinoIcons.person_add_solid,
          onPressed: () async => await Get.toNamed(AppRoutes.REGISTRATION),
        ),
        _LoginButton(
          text: l10n.login,
          icon: CupertinoIcons.arrow_right_circle_fill,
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
        style: GoogleFonts.robotoCondensed(
          fontWeight: FontWeight.w400,
          color: Theme.of(context).colorScheme.onSurface,
          fontSize: 16,
        ),
      ),
    );
  }
}
