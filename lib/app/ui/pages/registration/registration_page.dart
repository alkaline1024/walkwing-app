import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/controllers/registration_controller.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/button.dart'
    show AbortButton, SubmitButton;
import 'package:walkwing/app/ui/widgets/form.dart';
import 'package:walkwing/l10n/l10n.dart';

class RegistrationPage extends GetView<RegistrationController> {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return NoauthLayout(
      title: l10n.registration,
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

/// The main stepper widget for registration.
class _RegistrationStepper extends StatefulWidget {
  @override
  State<_RegistrationStepper> createState() => _RegistrationStepperState();
}

// Stepper-specific constants (private to this file)
const double _stepperCardRadius = 14;
const double _stepperCardPaddingH = 24;
const double _stepperCardPaddingV = 32;
const double _stepperCardShadowBlur = 24;
const double _stepperCardShadowOffsetY = 8;
const double _reviewLabelWidth = 120;
const double _stepSpacing = 16;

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
      await controller.handleRegistrationResult(context, result);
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
              if (_currentStep == 0 && _isDebugMode)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        controller.debugAutoFillForm();
                        setState(() => _currentStep = 2);
                      },
                      child: const Text('[DEBUG] Auto fill form'),
                    ),
                  ),
                ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF191919),
                      borderRadius: BorderRadius.circular(_stepperCardRadius),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: _stepperCardShadowBlur,
                          offset: const Offset(0, _stepperCardShadowOffsetY),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: _stepperCardPaddingH,
                      vertical: _stepperCardPaddingV,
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
                        _StepperButtonRow(
                          currentStep: _currentStep,
                          isLoading: controller.isLoading.value,
                          onBack: _previousStep,
                          onNext: _nextStep,
                          onSubmit: () => _submit(context, controller),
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

  bool get _isDebugMode {
    return AppInformation.isDevelopment;
  }

  Widget _buildStepContent(int step, RegistrationController controller) {
    switch (step) {
      case 0:
        return AccountStepForm(formKey: _formKeys[0], controller: controller);
      case 1:
        return PersonalStepForm(formKey: _formKeys[1], controller: controller);
      case 2:
      default:
        return ReviewStepForm(controller: controller);
    }
  }
}

/// Stepper header showing the current step.
class _StepperHeader extends StatelessWidget {
  const _StepperHeader({required this.currentStep});
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localizedStepTitles = [l10n.account, l10n.personal, l10n.review];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(localizedStepTitles.length, (i) {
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
                localizedStepTitles[i],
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

/// Button row for the stepper (Back/Cancel, Next/Submit).
class _StepperButtonRow extends StatelessWidget {
  const _StepperButtonRow({
    required this.currentStep,
    required this.isLoading,
    required this.onBack,
    required this.onNext,
    required this.onSubmit,
  });
  final int currentStep;
  final bool isLoading;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (currentStep > 0)
          AbortButton(
            onPressed: onBack,
            title: currentStep == 1 ? l10n.back : l10n.cancel,
          )
        else
          const SizedBox(width: 100),
        if (currentStep < 2)
          SubmitButton(
            title: l10n.next,
            onPressed: onNext,
          )
        else
          SubmitButton(
            title: isLoading ? l10n.submitting : l10n.submit,
            onPressed: isLoading ? null : onSubmit,
            enabled: !isLoading,
          ),
      ],
    );
  }
}

/// Step 1: Account form fields.
class AccountStepForm extends StatelessWidget {
  const AccountStepForm({
    required this.formKey,
    required this.controller,
    super.key,
  });
  final GlobalKey<FormBuilderState> formKey;
  final RegistrationController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormBuilder(
      key: formKey,
      child: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextFormField(
            name: 'username',
            label: l10n.username,
            required: true,
            hintText: l10n.enterYourUsername,
            initialValue: controller.username.value,
            onSaved: (v) => controller.username.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.minLength(6),
            ],
          ),
          AppTextFormField(
            name: 'password',
            label: l10n.password,
            required: true,
            obscureText: true,
            hintText: l10n.enterYourPassword,
            initialValue: controller.password.value,
            onSaved: (v) => controller.password.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.password(
                minSpecialCharCount: 0,
                errorText: l10n.passwordMustHaveDigitUppercaseAndLowercase,
              ),
            ],
          ),
          AppTextFormField(
            name: 'first_name',
            label: l10n.firstName,
            required: true,
            hintText: l10n.enterYourFirstName,
            initialValue: controller.firstName.value,
            onSaved: (v) => controller.firstName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'last_name',
            label: l10n.lastName,
            required: true,
            hintText: l10n.enterYourLastName,
            initialValue: controller.lastName.value,
            onSaved: (v) => controller.lastName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'email',
            label: l10n.email,
            required: true,
            hintText: l10n.enterYourEmail,
            initialValue: controller.email.value,
            onSaved: (v) => controller.email.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.email(),
            ],
          ),
        ],
      ),
    );
  }
}

/// Step 2: Personal info form fields.
class PersonalStepForm extends StatelessWidget {
  const PersonalStepForm({
    required this.formKey,
    required this.controller,
    super.key,
  });
  final GlobalKey<FormBuilderState> formKey;
  final RegistrationController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormBuilder(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextFormField(
            name: 'phoneNumber',
            label: l10n.phoneNumber,
            required: true,
            hintText: l10n.enterYourPhoneNumber,
            initialValue: controller.phoneNumber.value,
            onSaved: (v) => controller.phoneNumber.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.phoneNumber(),
            ],
          ),
          const SizedBox(height: _stepSpacing),
          _CountryPicker(label: l10n.country, required: true),
          const SizedBox(height: _stepSpacing),
          Obx(() {
            if (controller.isThailand.value) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdownButtonFormField<String>(
                          label: l10n.province,
                          required: true,
                          isExpanded: true,
                          hint: Text(l10n.province),
                          items: controller.provinceList
                              .map(
                                (p) =>
                                    DropdownMenuItem(value: p, child: Text(p)),
                              )
                              .toList(),
                          value: controller.province.value.isNotEmpty
                              ? controller.province.value
                              : null,
                          onChanged: controller.updateProvince,
                        ),
                      ),
                      const SizedBox(width: _stepSpacing),
                      Expanded(
                        child: AppDropdownButtonFormField<String>(
                          label: l10n.district,
                          required: true,
                          isExpanded: true,
                          hint: Text(l10n.district),
                          items: controller.districtList
                              .map(
                                (d) =>
                                    DropdownMenuItem(value: d, child: Text(d)),
                              )
                              .toList(),
                          value: controller.district.value.isNotEmpty
                              ? controller.district.value
                              : null,
                          onChanged: controller.province.value.isNotEmpty
                              ? controller.updateDistrict
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: _stepSpacing),
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdownButtonFormField<String>(
                          label: l10n.subdistrict,
                          required: true,
                          isExpanded: true,
                          hint: Text(l10n.subdistrict),
                          items: controller.subdistrictList
                              .map(
                                (s) =>
                                    DropdownMenuItem(value: s, child: Text(s)),
                              )
                              .toList(),
                          value: controller.subdistrict.value.isNotEmpty
                              ? controller.subdistrict.value
                              : null,
                          onChanged: controller.district.value.isNotEmpty
                              ? controller.updateSubdistrict
                              : null,
                        ),
                      ),
                      const SizedBox(width: _stepSpacing),
                      Expanded(
                        child: AppDropdownButtonFormField<String>(
                          label: l10n.zipCode,
                          required: true,
                          isExpanded: true,
                          hint: Text(l10n.zipCode),
                          items: controller.zipCodeList
                              .map(
                                (z) =>
                                    DropdownMenuItem(value: z, child: Text(z)),
                              )
                              .toList(),
                          value: controller.zipCode.value.isNotEmpty
                              ? controller.zipCode.value
                              : null,
                          onChanged: controller.subdistrict.value.isNotEmpty
                              ? controller.updateZipCode
                              : null,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            } else {
              // Non-Thailand: Show only single Address field
              return AppTextFormField(
                name: 'address',
                label: l10n.address,
                required: true,
                hintText: l10n.enterYourFullAddress,
                initialValue: controller.address1.value,
                onChanged: (v) => controller.address1.value = v ?? '',
                onSaved: (v) => controller.address1.value = v ?? '',
              );
            }
          }),
          const SizedBox(height: _stepSpacing),
          AppDropdownButtonFormField(
            label: l10n.gender,
            required: true,
            hint: Text(l10n.selectGender),
            value: controller.gender.value.isNotEmpty
                ? controller.gender.value
                : null,
            items: controller.genderlist
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (v) => controller.gender.value = v ?? '',
          ),
          const SizedBox(height: _stepSpacing),
          AppDateTimePickerFormField(
            label: l10n.birthDate,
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
                  ? l10n.birthDateMustBeInThePast
                  : null,
            ],
          ),
        ],
      ),
    );
  }
}

/// Step 3: Review and confirm all input.
class ReviewStepForm extends StatelessWidget {
  const ReviewStepForm({required this.controller, super.key});
  final RegistrationController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF191919),
        borderRadius: BorderRadius.circular(_stepperCardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: _stepperCardShadowBlur,
            offset: const Offset(0, _stepperCardShadowOffsetY),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: _stepperCardPaddingH,
        vertical: _stepperCardPaddingV,
      ),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _reviewRow(l10n.username, controller.username.value),
            _reviewRow(l10n.firstName, controller.firstName.value),
            _reviewRow(l10n.lastName, controller.lastName.value),
            _reviewRow(l10n.email, controller.email.value),
            _reviewRow(l10n.phoneNumber, controller.phoneNumber.value),
            _reviewRow(l10n.country, controller.country.value),
            if (controller.isThailand.value) ...[
              _reviewRow(l10n.province, controller.province.value),
              _reviewRow(l10n.district, controller.district.value),
              _reviewRow(l10n.subdistrict, controller.subdistrict.value),
              _reviewRow(l10n.zipCode, controller.zipCode.value),
            ] else ...[
              _reviewRow(l10n.address, controller.address1.value),
            ],
            _reviewRow(l10n.gender, controller.gender.value),
            _reviewRow(
              l10n.birthDate,
              DateFormat('dd/MM/yyyy').format(controller.birthDate.value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: _reviewLabelWidth,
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
            searchDecoration: InputDecoration(
              hintText: context.l10n.searchCountry,
              border: const OutlineInputBorder(),
            ),
            onChanged: controller.updateCountry,
            initialSelection: controller.country.value.isNotEmpty
                ? controller.country.value
                : controller.defaultCountryIsoCode, // TH
            favorite: [controller.defaultCountryIsoCode],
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
