import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/button.dart';
import 'package:walkwing/l10n/l10n.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return NoauthLayout(
      title: l10n.intro,
      child: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Text(l10n.video),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SubmitButton(
                onPressed: () {
                  Get.find<GetStorageService>().setShowIntro(value: false);
                  Get.offAllNamed<void>(AppRoutes.HOME);
                },
                title: l10n.continueButton,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
