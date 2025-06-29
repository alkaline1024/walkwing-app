import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/registration_controller.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/app/ui/widgets/button.dart'
    show AbortButton, SubmitButton;
import 'package:walkwing/app/ui/widgets/form.dart';

class RegistrationPage extends GetView<RegistrationController> {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NoauthLayout(
      title: 'Registration',
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Registration Form
            Stack(
              children: [
                _RegistrationForm(),
                Obx(
                  () => controller.isLoading.value
                      ? Positioned.fill(
                          child: ColoredBox(
                            color: Colors.black.withValues(alpha: .4),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RegistrationForm extends GetView<RegistrationController> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          AppTextFormField(
            name: 'username',
            label: 'username',
            required: true,
            hintText: 'Enter your username',
            onSaved: (v) => controller.username.value = v ?? '',
          ),
          AppTextFormField(
            name: 'password',
            label: 'password',
            required: true,
            obscureText: true,
            hintText: 'Enter your password',
            onSaved: (v) => controller.username.value = v ?? '',
          ),
          AppTextFormField(
            name: 'first_name',
            label: 'first name',
            required: true,
            hintText: 'Enter your first name',
            onSaved: (v) => controller.firstName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'last_name',
            label: 'last name',
            required: true,
            hintText: 'Enter your last name',
            onSaved: (v) => controller.lastName.value = v ?? '',
          ),
          AppTextFormField(
            name: 'email',
            label: 'email',
            required: true,
            hintText: 'Enter your email',
            onSaved: (v) => controller.email.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.email(),
            ],
          ),
          const _CountryPicker(
            label: 'Country',
            required: true,
          ),
          AppTextFormField(
            name: 'province',
            label: 'province',
            required: true,
            hintText: 'Enter your province',
            onSaved: (v) => controller.province.value = v ?? '',
          ),
          AppTextFormField(
            name: 'district',
            label: 'district',
            required: true,
            hintText: 'Enter your district',
            onSaved: (v) => controller.district.value = v ?? '',
          ),
          AppTextFormField(
            name: 'subdistrict',
            label: 'subdistrict',
            required: true,
            hintText: 'Enter your subdistrict',
            onSaved: (v) => controller.subdistrict.value = v ?? '',
          ),
          AppTextFormField(
            name: 'phone',
            label: 'phone',
            required: true,
            hintText: 'Enter your phone number',
            onSaved: (v) => controller.phone.value = v ?? '',
            additionalValidators: [
              FormBuilderValidators.phoneNumber(),
            ],
          ),
          AppDropdownButtonFormField(
            label: 'Gender',
            required: true,
            hint: const Text('Select Gender'),
            items: ['Male', 'Female', 'Other']
                .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                .toList(),
            onChanged: (v) => controller.gender.value = v ?? '',
          ),
          // AppTextFormField(
          //   name: 'birth_date',
          //   label: 'birth_date',
          //   required: true,
          //   hintText: 'Select your birth date',
          //   readOnly: true,
          //   onTap: () async {
          //     final picked = await showDatePicker(
          //       context: context,
          //       initialDate: DateTime(2000),
          //       firstDate: DateTime(1900),
          //       lastDate: DateTime.now(),
          //     );
          //     if (picked != null) {
          //       controller.birthDate.value =
          //           '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
          //     }
          //   },
          //   onSaved: (v) => controller.birthDate.value = v ?? '',
          // ),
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
            if (required)
              const Text(' *', style: TextStyle(color: Colors.red))
            else
              const SizedBox(),
          ],
        ),
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
          ),
          child: CountryCodePicker(
            searchDecoration: const InputDecoration(
              hintText: 'Search country',
              border: OutlineInputBorder(),
            ),
            onChanged: controller.updateCountry,
            onInit: controller.updateCountry,
            initialSelection: 'TH',
            favorite: const ['TH'],
            alignLeft: true,
            showDropDownButton: true,
            dialogBackgroundColor: Colors.black,
            textStyle: const TextStyle(color: Colors.black),
            barrierColor: Colors.black54,
          ),
        ),
      ],
    );
  }
}
