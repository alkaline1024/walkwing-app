import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      child: Text('Home'),
    );
  }
}
