import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';

class UsernameLoginPage extends GetView<UsernameLoginController> {
  const UsernameLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UsernameLoginPage')),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () async {},
                child: const Text('login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
