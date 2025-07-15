import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/controllers/registration_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/button.dart'
    show AbortButton, SubmitButton;
import 'package:walkwing/app/ui/widgets/form.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';

class RegistrationPage extends GetView<RegistrationController> {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NoauthLayout(
      title: 'Registration',
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: _RegistrationStepper(),
          ),
        ),
      ),
    );
  }
}

class _RegistrationStepper extends StatefulWidget {
  @override
  State<_RegistrationStepper> createState() => _RegistrationStepperState();
}

class _RegistrationStepperState extends State<_RegistrationStepper> {
  final _formKeys = [
    GlobalKey<FormBuilderState>(),
    GlobalKey<FormBuilderState>(),
  ];
  int _currentStep = 0;

  void _nextStep() {
    if (_currentStep < 2) {
      if (_formKeys[_currentStep].currentState?.saveAndValidate() ?? false) {
        setState(() => _currentStep++);
      }
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  Future<void> _submit(
    BuildContext context,
    RegistrationController controller,
  ) async {
    final result = await controller.register();
    if (context.mounted) {
      if (result is Ok) {
        Get.snackbar(
          'Successfully registered',
          'Continue to OTP verification',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Theme.of(context).colorScheme.primary,
        );
        await Get.offAllNamed<void>(AppRoutes.OTP);
      } else if (result is Error) {
        Get.snackbar(
          'Failed to Register',
          exceptionToMessage(result.error),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Theme.of(context).colorScheme.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RegistrationController>();
    return Obx(
      () => Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StepperHeader(currentStep: _currentStep),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 24),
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
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: _buildStepContent(_currentStep, controller),
                          transitionBuilder: (child, animation) =>
                              FadeTransition(opacity: animation, child: child),
                        ),
                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (_currentStep > 0)
                              AbortButton(
                                onPressed: _previousStep,
                                title: _currentStep == 1 ? 'Back' : 'Cancel',
                              )
                            else
                              const SizedBox(width: 100),
                            if (_currentStep < 2)
                              SubmitButton(
                                title: 'Next',
                                onPressed: _nextStep,
                              )
                            else
                              Obx(
                                () => SubmitButton(
                                  title: controller.isLoading.value
                                      ? 'Submitting...'
                                      : 'Submit',
                                  onPressed: controller.isLoading.value
                                      ? null
                                      : () => _submit(context, controller),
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
              const SizedBox(height: 24),
            ],
          ),
          if (controller.isLoading.value)
            Positioned.fill(
              child: ColoredBox(
                color: Colors.black.withValues(alpha: 0.4),
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStepContent(int step, RegistrationController controller) {
    if (step == 0) {
      return FormBuilder(
        key: _formKeys[0],
        child: Column(
          spacing: 14,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextFormField(
              name: 'username',
              label: 'Username',
              required: true,
              hintText: 'Enter your username',
              initialValue: controller.username.value,
              onSaved: (v) => controller.username.value = v ?? '',
              additionalValidators: [FormBuilderValidators.minLength(6)],
            ),
            AppTextFormField(
              name: 'password',
              label: 'Password',
              required: true,
              obscureText: true,
              hintText: 'Enter your password',
              initialValue: controller.password.value,
              onSaved: (v) => controller.password.value = v ?? '',
              additionalValidators: [
                FormBuilderValidators.minLength(8),
              ],
            ),
            AppTextFormField(
              name: 'first_name',
              label: 'First Name',
              required: true,
              hintText: 'Enter your first name',
              initialValue: controller.firstName.value,
              onSaved: (v) => controller.firstName.value = v ?? '',
            ),
            AppTextFormField(
              name: 'last_name',
              label: 'Last Name',
              required: true,
              hintText: 'Enter your last name',
              initialValue: controller.lastName.value,
              onSaved: (v) => controller.lastName.value = v ?? '',
            ),
            AppTextFormField(
              name: 'email',
              label: 'Email',
              required: true,
              hintText: 'Enter your email',
              initialValue: controller.email.value,
              onSaved: (v) => controller.email.value = v ?? '',
              additionalValidators: [FormBuilderValidators.email()],
            ),
          ],
        ),
      );
    } else if (step == 1) {
      return FormBuilder(
        key: _formKeys[1],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextFormField(
              name: 'phoneNumber',
              label: 'Phone Number',
              required: true,
              hintText: 'Enter your phone number',
              initialValue: controller.phoneNumber.value,
              onSaved: (v) => controller.phoneNumber.value = v ?? '',
              additionalValidators: [FormBuilderValidators.phoneNumber()],
            ),
            const SizedBox(height: 16),
            const _CountryPicker(label: 'Country', required: true),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: AppTextFormField(
                    name: 'province',
                    label: 'Province',
                    required: true,
                    hintText: 'Enter your province',
                    initialValue: controller.province.value,
                    onSaved: (v) => controller.province.value = v ?? '',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AppTextFormField(
                    name: 'district',
                    label: 'District',
                    required: true,
                    hintText: 'Enter your district',
                    initialValue: controller.district.value,
                    onSaved: (v) => controller.district.value = v ?? '',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: AppTextFormField(
                    name: 'subDistrict',
                    label: 'Subdistrict',
                    required: true,
                    hintText: 'Enter your subdistrict',
                    initialValue: controller.subdistrict.value,
                    onSaved: (v) => controller.subdistrict.value = v ?? '',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AppTextFormField(
                    name: 'zipCode',
                    label: 'Zip Code',
                    required: true,
                    hintText: 'Enter your zip code',
                    initialValue: controller.zipCode.value,
                    onSaved: (v) => controller.zipCode.value = v ?? '',
                    additionalValidators: [FormBuilderValidators.numeric()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AppDropdownButtonFormField(
              label: 'Gender',
              required: true,
              hint: const Text('Select Gender'),
              value: controller.gender.value.isNotEmpty
                  ? controller.gender.value
                  : null,
              items: controller.genderlist
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => controller.gender.value = v ?? '',
            ),
            const SizedBox(height: 16),
            AppDateTimePickerFormField(
              label: 'Birth Date',
              inputType: InputType.date,
              required: true,
              hintText: 'dd/mm/yyyy',
              dateFormat: DateFormat('dd/MM/yyyy'),
              initialDate: controller.birthDate.value,
              initialValue: controller.birthDate.value,
              onSaved: (v) => controller.birthDate.value = v ?? DateTime.now(),
              onChanged: (v) =>
                  controller.birthDate.value = v ?? DateTime.now(),
            ),
          ],
        ),
      );
    } else {
      return _ReviewStep(controller: controller);
    }
  }
}

class _StepperHeader extends StatelessWidget {
  const _StepperHeader({required this.currentStep});
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final steps = ['Account', 'Personal', 'Review'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(steps.length, (i) {
        final isActive = i == currentStep;
        return Expanded(
          child: Column(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: isActive
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade300,
                child: Text(
                  '${i + 1}',
                  style: TextStyle(
                    color: isActive ? Colors.black : Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                steps[i],
                style: TextStyle(
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  color: isActive
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _ReviewStep extends StatelessWidget {
  const _ReviewStep({required this.controller});
  final RegistrationController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _reviewRow('Username', controller.username.value),
          _reviewRow('First Name', controller.firstName.value),
          _reviewRow('Last Name', controller.lastName.value),
          _reviewRow('Email', controller.email.value),
          _reviewRow('Phone', controller.phoneNumber.value),
          _reviewRow('Country', controller.country.value),
          _reviewRow('Province', controller.province.value),
          _reviewRow('District', controller.district.value),
          _reviewRow('Subdistrict', controller.subdistrict.value),
          _reviewRow('Zip Code', controller.zipCode.value),
          _reviewRow('Gender', controller.gender.value),
          _reviewRow(
            'Birth Date',
            DateFormat('dd/MM/yyyy').format(controller.birthDate.value),
          ),
        ],
      ),
    );
  }

  Widget _reviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _CountryPicker extends GetView<RegistrationController> {
  const _CountryPicker({required this.label, this.required = false});
  final String label;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label),
            if (required) const Text(' *', style: TextStyle(color: Colors.red)),
          ],
        ),
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
          ),
          padding: EdgeInsets.zero,
          child: CountryCodePicker(
            searchDecoration: const InputDecoration(
              hintText: 'Search country',
              border: OutlineInputBorder(),
            ),
            onChanged: (code) {
              controller.updateCountry(code);
            },
            onInit: controller.updateCountry,
            initialSelection: controller.country.value.isNotEmpty
                ? controller.country.value
                : 'TH',
            favorite: const ['TH'],
            showDropDownButton: true,
            alignLeft: true,
            dialogBackgroundColor: Colors.black,
            textStyle: const TextStyle(color: Colors.black),
            barrierColor: Colors.black54,
          ),
        ),
      ],
    );
  }
}
