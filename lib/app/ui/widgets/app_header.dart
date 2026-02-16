import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/routes/app_routes.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    required this.title,
    this.description,
    this.rightWidget,
    this.padding,
    this.decoration,
    this.titleCrossAlign = CrossAxisAlignment.start,
    super.key,
  });

  final String title;
  final String? description;
  final Widget? rightWidget;
  final CrossAxisAlignment titleCrossAlign;
  final EdgeInsetsGeometry? padding;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: Container(
        padding: padding ?? const EdgeInsets.all(8),
        decoration: decoration ??
            BoxDecoration(
              color: theme.scaffoldBackgroundColor.withOpacity(0.95),
              border: Border(
                bottom: BorderSide(color: theme.dividerColor),
              ),
            ),
        child: Row(
          children: [
            IconButton(
              icon: Icon(Icons.chevron_left, color: theme.colorScheme.primary),
              onPressed: () {
                const mainRoutes = [
                  AppRoutes.CAMPAIGN,
                  AppRoutes.CHALLENGE,
                  AppRoutes.GASHAPON_MACHINES,
                  AppRoutes.SHOP,
                ];
                if (mainRoutes.contains(Get.currentRoute)) {
                  Get.offAllNamed(AppRoutes.HOME);
                  return;
                }
                Get.back(closeOverlays: true);
              },
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: titleCrossAlign,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (description != null)
                    Text(
                      description!,
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.textTheme.bodySmall!.color,
                      ),
                    ),
                ],
              ),
            ),
            if (rightWidget != null) rightWidget!,
          ],
        ),
      ),
    );
  }
}
