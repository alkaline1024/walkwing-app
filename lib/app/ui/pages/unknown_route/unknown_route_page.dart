import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/unknown_route_controller.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';

class UnknownRoutePage extends GetView<UnknownRouteController> {
  const UnknownRoutePage({super.key});
  @override
  Widget build(BuildContext context) {
    return const NoauthLayout(
      title: 'Unknown Route',
      child: Text('UnknownRoute'),
    );
  }
}
