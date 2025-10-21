import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/data/services/get_storage_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/button.dart';
import 'package:walkwing/app/ui/widgets/form.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class UsernameLoginPage extends GetView<UsernameLoginController> {
  UsernameLoginPage({super.key});
  final _formKey = GlobalKey<FormBuilderState>();

  Future<void> _login(BuildContext context) async {
    _formKey.currentState?.saveAndValidate();
    if (_formKey.currentState!.isValid) {
      final result = await controller.login(
        _formKey.currentState!.value['username'].toString(),
        _formKey.currentState!.value['password'].toString(),
      );
      if (result is Ok) {
        final storage = Get.find<GetStorageService>();
        if (storage.getShowIntro()) {
          // First time show intro, then set flag to false
          storage.setShowIntro(value: false);
          await Get.offAllNamed<void>(AppRoutes.INTRO);
        } else {
          await Get.offAllNamed<void>(AppRoutes.HOME);
        }
      } else if (result is Error) {
        if (context.mounted) {
          Get.snackbar(
            context.l10n.failedToLogin,
            exceptionToMessage(result.error),
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Theme.of(context).colorScheme.error,
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return NoauthLayout(
      title: l10n.login,
      child: FormBuilder(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      spacing: 8,
                      children: [
                        AppTextFormField(
                          name: 'username',
                          label: l10n.username,
                          required: true,
                          hintText: l10n.enterYourUsername,
                        ),
                        AppTextFormField(
                          name: 'password',
                          label: l10n.password,
                          required: true,
                          obscureText: true,
                          hintText: l10n.enterYourPassword,
                          onChanged: (val) {},
                        ),
                        const SizedBox(height: 12),
                        Obx(
                          () => controller.isLoading.value
                              ? const CircularProgressIndicator()
                              : SizedBox(
                                  width: double.infinity,
                                  child: SubmitButton(
                                    title: l10n.login,
                                    onPressed: () => _login(context),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
