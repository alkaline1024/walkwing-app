import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';

class AuthGuard extends GetMiddleware {
  final AuthRepository authRepository = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (authRepository.isAuthenticated) {
      // If already authenticated, redirect away from login option
      if (route == AppRoutes.LOGIN_OPTION) {
        return const RouteSettings(name: '/home');
      }
    }
    return null;
  }
}
