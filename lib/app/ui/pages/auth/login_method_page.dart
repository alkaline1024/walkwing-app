import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginMethods extends StatelessWidget {
  const LoginMethods({super.key});

  @override
  Widget build(BuildContext context) {
    log(MediaQuery.sizeOf(context).width.toString());
    return const Scaffold(
      body: SafeArea(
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
            color: theme.primaryColor,
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),
        Text(
          'WalkWing',
          style: GoogleFonts.staatliches(
            fontWeight: FontWeight.w400,
            fontSize: 48,
            color: theme.primaryColor,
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
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LoginButton(
          text: 'Continue with WhatsApp',
          icon: CupertinoIcons.padlock_solid,
        ),
        _LoginButton(
          text: 'Continue with Google',
          icon: CupertinoIcons.padlock_solid,
        ),
        _LoginButton(
          text: 'Continue with Line',
          icon: CupertinoIcons.padlock_solid,
        ),
        _LoginButton(text: 'Sign Up', icon: CupertinoIcons.person_add_solid),
        _LoginButton(
          text: 'Login',
          icon: CupertinoIcons.arrow_right_circle_fill,
        ),
      ],
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({
    required this.text,
    this.icon,
  });

  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: const Color(0xFF1F292B),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(icon, color: Theme.of(context).colorScheme.surface),
        label: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.robotoCondensed(
            fontWeight: FontWeight.w400,
            color: const Color(0xFFF7F9FB),
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
