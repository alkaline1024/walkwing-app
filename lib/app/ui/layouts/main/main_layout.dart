import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/main_controller.dart';

export 'package:flutter_screenutil/flutter_screenutil.dart';

class MainLayout extends GetView<MainController> {
  const MainLayout({
    required this.child,
    this.title,
    super.key,
  });
  final Widget child;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: title != null
          ? AppBar(
              title: Text(
                title!,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              centerTitle: true,
              elevation: 0,
            )
          : null,
      body: child,
    );
  }
}
