import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/otp_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';

class OtpPage extends GetView<OtpController> {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final focusNodes = List<FocusNode>.generate(6, (_) => FocusNode());
    final formKey = GlobalKey<FormBuilderState>();
    final isFilled = ValueNotifier<bool>(false);

    void onChanged(String? value, int index) {
      if (value != null && value.isNotEmpty && index < 5) {
        focusNodes[index + 1].requestFocus();
      }
      if ((value == null || value.isEmpty) && index > 0) {
        focusNodes[index - 1].requestFocus();
      }
      final otp = List.generate(
        6,
        (i) => formKey.currentState?.fields['otp$i']?.value ?? '',
      ).join();
      controller.otp.value = otp;
      final filled = List.generate(
        6,
        (i) => formKey.currentState?.fields['otp$i']?.value ?? '',
      ).every((v) => v != null && v.toString().length == 1);
      isFilled.value = filled;
    }

    return NoauthLayout(
      title: 'Verify OTP',
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF191919),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF4B4B4B)),
          ),
          child: FormBuilder(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Enter the 6-digit code sent to your phone',
                  style: TextStyle(
                    color: Color(0xFFF7F9FB),
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: Color(0xFFF7F9FB),
                      fontSize: 18,
                    ),
                    children: [
                      TextSpan(text: 'which ending with '),
                      TextSpan(
                        text: '1234',
                        style: TextStyle(
                          color: Color(0xFF01DF71),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (index) {
                    return SizedBox(
                      width: 40,
                      height: 50,
                      child: FormBuilderTextField(
                        name: 'otp$index',
                        focusNode: focusNodes[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        style: const TextStyle(
                          color: Color(0xFFF7F9FB),
                          fontSize: 24,
                        ),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: const Color(0xFF1F292B),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xFFD1D5DC)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xFFD1D5DC)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xFF01DF71)),
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 8),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.required(),
                          FormBuilderValidators.numeric(),
                          FormBuilderValidators.equalLength(1),
                        ]),
                        onChanged: (val) => onChanged(val, index),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 8),
                const _OtpResendButton(),
                const SizedBox(height: 32),
                ValueListenableBuilder<bool>(
                  valueListenable: isFilled,
                  builder: (context, filled, child) {
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        onPressed: filled
                            ? () {
                                if (formKey.currentState?.saveAndValidate() ??
                                    false) {
                                  // TODO(cotton): submit logic here
                                  Get.offAllNamed(AppRoutes.HOME);
                                }
                              }
                            : null,
                        child: const Text(
                          'Submit',
                          style: TextStyle(
                            color: Color(0xFF010516),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpResendButton extends GetView<OtpController> {
  const _OtpResendButton();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Didn’t receive the code?',
          style: TextStyle(
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 8),
        Obx(
          () => controller.isResendEnabled.value
              ? ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  onPressed: controller.resendCode,
                  child: const Text(
                    'Resend',
                    style: TextStyle(
                      color: Color(0xFF010516),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                )
              : Text(
                  'Can resend in ${controller.timer.value}s',
                  style: const TextStyle(
                    color: Color(0xFFF7F9FB),
                  ),
                ),
        ),
      ],
    );
  }
}
