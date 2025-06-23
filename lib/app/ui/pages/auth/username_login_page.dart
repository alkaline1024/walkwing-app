import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
import 'package:walkwing/app/ui/global_widgets/button.dart';
import 'package:walkwing/app/ui/global_widgets/form.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class UsernameLoginPage extends GetView<UsernameLoginController> {
  UsernameLoginPage({super.key});
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return MainLayout(
      title: l10n.login,
      child: FormBuilder(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  spacing: 8,
                  children: [
                    const AppTextFormField(
                      name: 'email',
                      required: true,
                      placeHolder: 'Enter your email',
                      // TODO(karn): turn on after have email as username
                      // additionalValidators: [
                      //   FormBuilderValidators.email(),
                      // ],
                    ),
                    AppTextFormField(
                      name: 'password',
                      required: true,
                      obscureText: true,
                      placeHolder: 'Enter your password',
                      onChanged: (val) {},
                    ),
                    const SizedBox(height: 12),
                    Obx(
                      () => controller.isLoading.value
                          ? const CircularProgressIndicator()
                          : SizedBox(
                              width: double.infinity,
                              child: Button(
                                title: l10n.login,
                                onPressed: () async {
                                  _formKey.currentState?.saveAndValidate();
                                  if (_formKey.currentState!.isValid) {
                                    final result = await controller.login(
                                      _formKey.currentState!.value['email']
                                          .toString(),
                                      _formKey.currentState!.value['password']
                                          .toString(),
                                    );
                                    if (result is Ok) {
                                      logger.d('ok');
                                    } else if (result is Error) {
                                      Get.snackbar(
                                        'Failed to Login',
                                        exceptionToMessage(result.error),
                                        snackPosition: SnackPosition.BOTTOM,
                                        backgroundColor:
                                            theme.colorScheme.error,
                                      );
                                    }
                                  }
                                },
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
