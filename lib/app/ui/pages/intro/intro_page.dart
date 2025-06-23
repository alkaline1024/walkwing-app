import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/button.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NoauthLayout(
      title: 'Intro',
      child: SafeArea(
        child: Stack(
          children: [
            const Center(
              child: Text('video'),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SubmitButton(
                onPressed: () {
                  Get.find<GetStorageService>().setShowIntro(value: false);
                  Get.offAllNamed<void>(AppRoutes.HOME);
                },
                title: 'Continue',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
