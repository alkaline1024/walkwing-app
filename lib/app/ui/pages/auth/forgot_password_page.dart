import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/auth_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/theme/theme.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/ui/widgets/form.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class ForgotPasswordPage extends GetView<AuthController> {
  ForgotPasswordPage({super.key});
  final _formKey = GlobalKey<FormBuilderState>();

  Future<void> _requestForgotPassword(BuildContext context) async {
    _formKey.currentState?.saveAndValidate();
    if (!_formKey.currentState!.isValid) {
      return;
    }
    final value = _formKey.currentState!.value;
    final email = value['email'].toString();
    final result = await controller.forgotPassword(email);

    if (!context.mounted) return;

    if (result is Error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to reset password: ${exceptionToMessage(result.error)}',
          ),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
      return;
    }
    await showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: Text(context.l10n.success),
        content: Text(context.l10n.sendResetLinkSuccess),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(_, true),
            isDefaultAction: true,
            child: Text(context.l10n.backToLogin),
          ),
        ],
      ),
    );
    // Back to login page
    await Get.offAllNamed(AppRoutes.LOGIN);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return NoauthLayout(
      title: l10n.login,
      child: Container(
        height: double.infinity,
        decoration: WalkWingTheme.appBackgroundDecoration,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: FormBuilder(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(LucideIcons.x),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ],
                ),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                    children: [
                      TextSpan(
                          text: l10n.forgotPasswordTitle,
                          style: TextStyle(color: theme.colorScheme.primary)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.forgotPasswordDescription,
                  style: TextStyle(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 24),
                Obx(
                  () => Column(
                    children: [
                      AppTextFormField(
                        name: 'email',
                        label: l10n.email,
                        required: true,
                        hintText: l10n.enterYourEmail,
                        prefixIcon: const Icon(LucideIcons.mail),
                        additionalValidators: [
                          FormBuilderValidators.email(),
                        ],
                      ),
                      const SizedBox(height: 24),
                      if (controller.isSendingResetLink.value)
                        const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(),
                          ),
                        )
                      else
                        SubmitButton(
                          icon: const Icon(LucideIcons.sendHorizontal),
                          title: l10n.sendResetLink,
                          onPressed: () => _requestForgotPassword(context),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
