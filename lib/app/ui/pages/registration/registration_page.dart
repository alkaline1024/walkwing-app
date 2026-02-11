import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/controllers/registration_controller.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart'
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

class _RegistrationStepperState extends State<_RegistrationStepper> {
  final _formKeys = [
    GlobalKey<FormBuilderState>(),
  ];
  int _currentStep = 0;

  void _nextStep() {
    if (_currentStep < 1) {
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
                        setState(() => _currentStep = 1);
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
    return AppInformation.enableRegistrationDebugMode;
  }

  Widget _buildStepContent(int step, RegistrationController controller) {
    switch (step) {
      case 0:
        return AccountStepForm(formKey: _formKeys[0], controller: controller);
      case 1:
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
    final localizedStepTitles = [l10n.account, l10n.review];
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
            title: l10n.back,
          )
        else
          const SizedBox(width: 100),
        if (currentStep < 1)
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
          AppPasswordFormField(
            name: 'password',
            label: l10n.password,
            required: true,
            hintText: l10n.enterYourPassword,
            initialValue: controller.password.value,
            onSaved: (v) => controller.password.value = v ?? '',
            autovalidateMode: AutovalidateMode.onUserInteraction,
            additionalValidators: [
              FormBuilderValidators.password(
                minSpecialCharCount: 0,
                errorText: l10n.passwordMustHaveDigitUppercaseAndLowercase,
              ),
            ],
          ),
          AppPasswordFormField(
            name: 'confirm_password',
            label: l10n.confirmPassword,
            required: true,
            hintText: l10n.enterYourPasswordAgain,
            initialValue: controller.confirmPassword.value,
            onSaved: (v) => controller.confirmPassword.value = v ?? '',
            autovalidateMode: AutovalidateMode.onUserInteraction,
            additionalValidators: [
              (value) {
                if (value != formKey.currentState?.fields['password']?.value) {
                  return l10n.passwordsDoNotMatch;
                }
                return null;
              },
            ],
          ),
          AppTextFormField(
            name: 'first_name',
            label: l10n.firstName,
            hintText: l10n.enterYourFirstName,
            initialValue: controller.firstName.value,
            onSaved: (v) => controller.firstName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'last_name',
            label: l10n.lastName,
            hintText: l10n.enterYourLastName,
            initialValue: controller.lastName.value,
            onSaved: (v) => controller.lastName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'email',
            label: l10n.email,
            hintText: l10n.enterYourEmail,
            initialValue: controller.email.value,
            onSaved: (v) => controller.email.value = v ?? '',
            additionalValidators: [
              (value) {
                if (value == null || value.isEmpty) {
                  return null;
                }
                return FormBuilderValidators.email()(value);
              },
            ],
          ),
        ],
      ),
    );
  }
}

/// Step 2: Review and confirm all input.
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
