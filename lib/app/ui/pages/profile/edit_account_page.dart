import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/controllers/edit_account_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/ui/widgets/form.dart';

class EditAccountPage extends GetView<EditAccountController> {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MainLayout(
      title: 'Edit Account Information',
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: Obx(
                  () => Stack(
                    children: [
                      SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 24,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF191919),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 32,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'Account Information',
                                  style:
                                      theme.textTheme.headlineSmall?.copyWith(
                                    color: theme.colorScheme.onSurface,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 32),
                                _EditAccountForm(),
                                const SizedBox(height: 32),
                                Row(
                                  children: [
                                    Expanded(
                                      child: AbortButton(
                                        onPressed: Get.back<void>,
                                        title: 'Cancel',
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: SubmitButton(
                                        title: controller.isLoading.value
                                            ? 'Saving...'
                                            : 'Save Changes',
                                        onPressed: controller.isLoading.value
                                            ? null
                                            : controller.saveAccountInfo,
                                        enabled: !controller.isLoading.value,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (controller.isLoading.value)
                        Positioned.fill(
                          child: ColoredBox(
                            color: Colors.black.withValues(alpha: 0.4),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const BottomNavBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditAccountForm extends GetView<EditAccountController> {
  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: controller.formKey,
      child: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextFormField(
            name: 'first_name',
            label: 'First Name',
            required: true,
            hintText: 'Enter your first name',
            initialValue: controller.firstName.value,
            onSaved: (v) => controller.firstName.value = v ?? '',
            onChanged: (v) => controller.firstName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'last_name',
            label: 'Last Name',
            required: true,
            hintText: 'Enter your last name',
            initialValue: controller.lastName.value,
            onSaved: (v) => controller.lastName.value = v ?? '',
            onChanged: (v) => controller.lastName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'email',
            label: 'Email',
            required: true,
            hintText: 'Enter your email',
            initialValue: controller.email.value,
            onSaved: (v) => controller.email.value = v ?? '',
            onChanged: (v) => controller.email.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.email(),
            ],
          ),
          AppTextFormField(
            name: 'phone',
            label: 'Phone',
            required: true,
            hintText: 'Enter your phone number',
            initialValue: controller.phone.value,
            onSaved: (v) => controller.phone.value = v ?? '',
            onChanged: (v) => controller.phone.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.numeric(),
              FormBuilderValidators.minLength(9),
            ],
          ),
          AppDropdownButtonFormField<String>(
            label: 'Gender',
            required: true,
            hint: const Text('Select Gender'),
            value: controller.gender.value.isNotEmpty
                ? controller.gender.value
                : null,
            items: controller.genderList
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (v) => controller.gender.value = v ?? '',
          ),
          AppDateTimePickerFormField(
            label: 'Birth Date',
            inputType: InputType.date,
            required: true,
            hintText: 'dd/mm/yyyy',
            dateFormat: DateFormat('dd/MM/yyyy'),
            initialDate: controller.birthDate.value,
            initialValue: controller.birthDate.value,
            onSaved: (v) => controller.birthDate.value = v ?? DateTime.now(),
            onChanged: (v) => controller.birthDate.value = v ?? DateTime.now(),
            additionalValidators: [
              (date) => date != null && date.isAfter(DateTime.now())
                  ? 'Birth date must be in the past'
                  : null,
            ],
          ),
        ],
      ),
    );
  }
}
