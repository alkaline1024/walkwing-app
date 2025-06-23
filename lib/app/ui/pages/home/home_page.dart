import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/global_widgets/button.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/utils/result.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  void _logout() {
    final authController = Get.find<AuthController>();
    final result = authController.logout();
    switch (result) {
      case Ok():
        Get.offAllNamed<void>(AppRoutes.LOGIN_OPTION);
      case Error():
        Get.snackbar(
          'Error',
          'Failed to logout',
          snackPosition: SnackPosition.BOTTOM,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Home'),
              Button(
                title: 'Logout',
                onPressed: _logout,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
