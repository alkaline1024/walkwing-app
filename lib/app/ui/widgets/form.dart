import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    required this.name,
    this.onChanged,
    this.onSaved,
    this.required = false,
    this.obscureText = false,
    this.placeHolder,
    this.fieldKey,
    this.additionalValidators,
    this.readOnly = false,
    this.onTap,
    this.controller,
    super.key,
  });

  final String name;
  final String? placeHolder;
  final bool required;
  final bool obscureText;
  final Key? fieldKey;
  // FormBuilderTextField use String type
  final List<FormFieldValidator<String>>? additionalValidators;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String?>? onSaved;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextEditingController? controller;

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
          onSaved: onSaved,
          readOnly: readOnly,
          onTap: onTap,
          controller: controller,
          validator: FormBuilderValidators.compose([
            if (required) FormBuilderValidators.required(),
            ...?additionalValidators,
          ]),
        ),
      ],
    );
  }
}
