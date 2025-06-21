import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/username_login_controller.dart';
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
                    TextFormField(
                      controller: controller,
                      name: 'email',
                      required: true,
                      placeHolder: 'Enter your email',
                      // TODO(karn): turn on after have email as username
                      // additionalValidators: [
                      //   FormBuilderValidators.email(),
                      // ],
                    ),
                    TextFormField(
                      controller: controller,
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
                              child: SubmitButton(
                                controller: controller,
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

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    required this.controller,
    required this.title,
    required this.onPressed,
    super.key,
  });

  final UsernameLoginController controller;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      ),
      onPressed: onPressed,
      child: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}

class TextFormField extends StatelessWidget {
  const TextFormField({
    required this.controller,
    required this.name,
    this.onChanged,
    this.required = false,
    this.obscureText = false,
    this.placeHolder,
    this.fieldKey,
    this.additionalValidators,
    super.key,
  });

  final UsernameLoginController controller;
  final String name;
  final String? placeHolder;
  final bool required;
  final bool obscureText;
  final Key? fieldKey;
  // FormBuilderTextField use String type
  final List<FormFieldValidator<String>>? additionalValidators;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(name.capitalizeFirst!),
            if (required)
              const Text(' *', style: TextStyle(color: Colors.red))
            else
              const SizedBox(),
          ],
        ),
        FormBuilderTextField(
          key: fieldKey,
          name: name,
          autofocus: true,
          obscureText: obscureText,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            hintText: placeHolder,
            fillColor: Colors.white,
            filled: true,
          ),
          onChanged: onChanged,
          validator: FormBuilderValidators.compose([
            if (required) FormBuilderValidators.required(),
            ...?additionalValidators,
          ]),
        ),
      ],
    );
  }
}
