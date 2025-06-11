import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/main_controller.dart';
export 'package:flutter_screenutil/flutter_screenutil.dart';

class MainLayout extends GetView<MainController> {
  const MainLayout({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(child: child);
  }
}
