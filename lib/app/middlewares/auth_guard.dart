import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/repositories/auth_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';

class AuthGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authRepository = Get.find<AuthRepository>();
    if (!authRepository.isAuthenticated) {
      return const RouteSettings(name: AppRoutes.LOGIN_OPTION);
    }

    if (authRepository.isAuthenticated && route == AppRoutes.LOGIN_OPTION) {
      return const RouteSettings(name: AppRoutes.HOME);
    }
    return null;
  }
}
