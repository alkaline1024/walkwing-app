import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/pages/registration/registration_controller.dart';
import 'package:walkwing/app/ui/widgets/button.dart'
    show AbortButton, SubmitButton;
import 'package:walkwing/app/ui/widgets/form.dart';

class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NoauthLayout(
      title: 'Registration',
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Registration Form
            _RegistrationForm(),
          ],
        ),
      ),
    );
  }
}

class _RegistrationForm extends StatefulWidget {
  @override
  State<_RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<_RegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final RegistrationController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextFormField(
            name: 'username',
            required: true,
            placeHolder: 'Enter your username',
            onChanged: (val) {},
            onSaved: (v) => controller.username.value = v ?? '',
          ),
          const SizedBox(height: 16),
          AppTextFormField(
            name: 'first_name',
            required: true,
            placeHolder: 'Enter your first name',
            onSaved: (v) => controller.firstName.value = v ?? '',
          ),
          const SizedBox(height: 16),
          AppTextFormField(
            name: 'last_name',
            required: true,
            placeHolder: 'Enter your last name',
            onSaved: (v) => controller.lastName.value = v ?? '',
          ),
          const SizedBox(height: 16),
          AppTextFormField(
            name: 'email',
            required: true,
            placeHolder: 'Enter your email',
            onSaved: (v) => controller.email.value = v ?? '',
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: DropdownButtonFormField(
                  decoration: const InputDecoration(
                    labelText: 'Country Code',
                    border: OutlineInputBorder(),
                  ),
                  items: ['+1', '+44', '+86', '+91']
                      .map(
                        (code) =>
                            DropdownMenuItem(value: code, child: Text(code)),
                      )
                      .toList(),
                  onChanged: (v) => controller.countryCode.value = v ?? '',
                  validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 5,
                child: AppTextFormField(
                  name: 'phone',
                  required: true,
                  placeHolder: 'Enter your phone number',
                  onSaved: (v) => controller.phone.value = v ?? '',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField(
            decoration: const InputDecoration(
              labelText: 'Gender',
              border: OutlineInputBorder(),
            ),
            items: ['Male', 'Female', 'Other']
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (v) => controller.gender.value = v ?? '',
            validator: (v) => v == null || v.isEmpty ? 'Required' : null,
          ),
          const SizedBox(height: 16),
          AppTextFormField(
            name: 'birth_date',
            required: true,
            placeHolder: 'Select your birth date',
            readOnly: true,
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime(2000),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (picked != null) {
                controller.birthDate.value =
                    '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
                setState(() {});
              }
            },
            controller: TextEditingController(text: controller.birthDate.value),
            onSaved: (v) => controller.birthDate.value = v ?? '',
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AbortButton(
                onPressed: () => Navigator.of(context).maybePop(),
                title: 'Cancel',
              ),
              const SizedBox(width: 8),
              Obx(
                () => SubmitButton(
                  title:
                      controller.isLoading.value ? 'Submitting...' : 'Submit',
                  onPressed: controller.isLoading.value
                      ? null
                      : () {
                          if (_formKey.currentState?.validate() ?? false) {
                            _formKey.currentState?.save();
                            controller.submit();
                          }
                        },
                  enabled: !controller.isLoading.value,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
