import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/intro_controller.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/l10n/l10n.dart';

class IntroPage extends GetView<IntroController> {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    final l10n = context.l10n;
    return NoauthLayout(
      title: l10n.intro,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (controller.error.value != null) {
                    return Center(
                      child: Text(
                        l10n.errorLoadingIntroductions(
                            controller.error.value ?? ''),
                      ),
                    );
                  } else {
                    return PageView.builder(
                      controller: pageController,
                      itemCount: controller.introductions.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${l10n.welcome}!',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                ).animate().fadeIn().slideY(
                                    duration: 750.ms, curve: Curves.easeOut),
                                const SizedBox(height: 24),
                                Text(l10n.to,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall)
                                    .animate(delay: 1000.ms)
                                    .fadeIn(duration: 500.ms)
                                    .slideY(
                                        duration: 500.ms,
                                        curve: Curves.easeInOut),
                                Image.asset(
                                  'assets/images/walkwing_logo.png',
                                  width: MediaQuery.of(context).size.width,
                                  height: 300,
                                )
                                    .animate(delay: 2000.ms)
                                    .fadeIn(duration: 1500.ms)
                                    .slideY(
                                        begin: 0.15,
                                        duration: 1500.ms,
                                        curve: Curves.easeInOut),
                                const SizedBox(height: 24),
                              ],
                            ),
                          );
                        }
                        final intro = controller.introductions[index - 1];
                        final mediaType = intro.mediaType;

                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (mediaType == IntroductionMediaType.image)
                                Image.network(
                                  ApiUrlHelper.getIntroductionImageUrl(
                                      intro.id),
                                  fit: BoxFit.cover,
                                )
                              else
                                const SizedBox.shrink(),
                              const SizedBox(height: 24),
                              // Text(
                              //   intro.name ?? '',
                              //   style: Theme.of(context).textTheme.headlineLarge,
                              //   textAlign: TextAlign.center,
                              // ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        );
                      },
                    );
                  }
                }),
              ),
              SubmitButton(
                onPressed: () {
                  if ((pageController.page ?? 0) <
                      controller.introductions.length) {
                    pageController.nextPage(
                        duration: 500.ms, curve: Curves.easeIn);
                  } else {
                    Get.find<GetStorageService>().setShowIntro(value: false);
                    Get.offAllNamed<void>(AppRoutes.HOME);
                  }
                },
                title: l10n.continueButton,
              ).animate(delay: 3000.ms).fadeIn(duration: 2000.ms),
            ],
          ),
        ),
      ),
    );
  }
}
