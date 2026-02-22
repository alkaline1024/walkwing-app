import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/main_controller.dart';
import 'package:walkwing/app/ui/theme/theme.dart';
import 'package:walkwing/app/ui/widgets/app_header.dart';

export 'package:flutter_screenutil/flutter_screenutil.dart';

class MainLayout extends GetView<MainController> {
  const MainLayout({
    required this.child,
    required this.title,
    super.key,
  });
  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(
      //     title,
      //     style: Theme.of(context).textTheme.headlineSmall?.copyWith(
      //           fontWeight: FontWeight.w600,
      //           color: Theme.of(context).colorScheme.primary,
      //         ),
      //   ),
      // actions: [
      //   IconButton(
      //     icon: const Icon(LucideIcons.backpack),
      //     color: Theme.of(context).appBarTheme.iconTheme?.color,
      //     onPressed: () => Get.toNamed(AppRoutes.BACKPACK),
      //   ),
      //   IconButton(
      //     icon: const Icon(LucideIcons.bell),
      //     color: Theme.of(context).appBarTheme.iconTheme?.color,
      //     onPressed: () => Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS),
      //   ),
      //   IconButton(
      //     icon: const Icon(LucideIcons.circleUserRound),
      //     color: Theme.of(context).appBarTheme.iconTheme?.color,
      //     onPressed: () => Get.toNamed(AppRoutes.PROFILE),
      //   ),
      // ],
      // ),
      body: DecoratedBox(
        decoration: WalkWingTheme.appBackgroundDecoration,
        child: Column(
          children: [
            AppHeader(title: title),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
