import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/ui/widgets/password_strength_bar.dart';
import 'package:walkwing/l10n/l10n.dart';

class AppTextFormField extends StatelessWidget {
  const AppTextFormField({
    required this.name,
    required this.label,
    this.onChanged,
    this.onSaved,
    this.required = false,
    this.obscureText = false,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.fieldKey,
    this.additionalValidators,
    this.readOnly = false,
    this.onTap,
    this.controller,
    this.autovalidateMode,
    this.initialValue,
    this.autofocus = false,
    super.key,
  });

  final String name;
  final String label;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool required;
  final bool obscureText;
  final Key? fieldKey;
  // FormBuilderTextField use String type
  final List<FormFieldValidator<String>>? additionalValidators;
  final ValueChanged<String?>? onChanged;
  final FormFieldSetter<String>? onSaved;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final AutovalidateMode? autovalidateMode;
  final String? initialValue;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label.capitalizeFirst!),
            if (required)
              Text(
                context.l10n.requiredFieldMarker,
                style: TextStyle(
                  color: theme.textTheme.labelMedium?.color ?? Colors.red,
                ),
              )
            else
              const SizedBox(),
          ],
        ),
        const SizedBox(height: 8),
        FormBuilderTextField(
          key: fieldKey,
          name: name,
          autofocus: autofocus,
          obscureText: obscureText,
          style: TextStyle(
            color: theme.textTheme.bodyMedium?.color ?? Colors.black,
            height: theme.textTheme.bodyMedium?.height ?? 2.0,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            fillColor: theme.inputDecorationTheme.fillColor ?? Colors.white,
            filled: theme.inputDecorationTheme.filled,
            errorMaxLines: 3,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
          ).applyDefaults(theme.inputDecorationTheme),
          onChanged: onChanged,
          onSaved: onSaved,
          readOnly: readOnly,
          initialValue: initialValue,
          onTap: onTap,
          controller: controller,
          autovalidateMode: autovalidateMode,
          validator: FormBuilderValidators.compose([
            if (required) FormBuilderValidators.required(),
            ...?additionalValidators,
          ]),
        ),
      ],
    );
  }
}

class AppPasswordFormField extends StatefulWidget {
  const AppPasswordFormField({
    required this.name,
    required this.label,
    this.onChanged,
    this.onSaved,
    this.required = false,
    this.hintText,
    this.prefixIcon,
    this.additionalValidators,
    this.autovalidateMode,
    this.initialValue,
    this.autofocus = false,
    this.showStrengthMeter = false,
    super.key,
  });

  final String name;
  final String label;
  final String? hintText;
  final Widget? prefixIcon;
  final bool required;
  final List<FormFieldValidator<String>>? additionalValidators;
  final ValueChanged<String?>? onChanged;
  final FormFieldSetter<String>? onSaved;
  final AutovalidateMode? autovalidateMode;
  final String? initialValue;
  final bool autofocus;
  final bool showStrengthMeter;

  @override
  State<AppPasswordFormField> createState() => _AppPasswordFormFieldState();
}

class _AppPasswordFormFieldState extends State<AppPasswordFormField> {
  bool _obscureText = true;
  String _currentValue = '';

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextFormField(
          name: widget.name,
          label: widget.label,
          required: widget.required,
          hintText: widget.hintText,
          prefixIcon: widget.prefixIcon,
          autofocus: widget.autofocus,
          obscureText: _obscureText,
          additionalValidators: widget.additionalValidators,
          onChanged: (value) {
            setState(() {
              _currentValue = value ?? '';
            });
            widget.onChanged?.call(value);
          },
          onSaved: widget.onSaved,
          autovalidateMode: widget.autovalidateMode,
          initialValue: widget.initialValue,
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
            child: Icon(
              color:
                  theme.inputDecorationTheme.suffixIconColor ?? Colors.black54,
              _obscureText ? LucideIcons.eyeClosed : LucideIcons.eye,
            ),
          ),
        ),
        if (widget.showStrengthMeter)
          PasswordStrengthBar(password: _currentValue),
      ],
    );
  }
}

class AppDropdownButtonFormField<T> extends StatelessWidget {
  const AppDropdownButtonFormField({
    required this.label,
    required this.items,
    this.value,
    this.hint,
    this.required = false,
    this.onChanged,
    this.onSaved,
    this.additionalValidators,
    this.autovalidateMode,
    this.decoration,
    this.onTap,
    this.isExpanded = false,
    this.minFontSize = 12.0,
    this.maxFontSize = 14.0,
    super.key,
  });
  final String label;
  final bool required;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final Widget? hint;
  final ValueChanged<T?>? onChanged;
  final FormFieldSetter<T>? onSaved;
  final List<FormFieldValidator<T>>? additionalValidators;
  final AutovalidateMode? autovalidateMode;
  final InputDecoration? decoration;
  final void Function()? onTap;
  final bool isExpanded;
  final double minFontSize;
  final double maxFontSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label.capitalizeFirst!,
              style: TextStyle(color: theme.colorScheme.onSurface),
            ),
            if (required)
              Text(context.l10n.requiredFieldMarker,
                  style: TextStyle(color: theme.colorScheme.error))
            else
              const SizedBox(),
          ],
        ),
        DropdownButtonFormField<T>(
          isExpanded: isExpanded,
          items: items.map((item) {
            return DropdownMenuItem<T>(
              value: item.value,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: DefaultTextStyle(
                      style: TextStyle(
                        color: theme.colorScheme.onSurface,
                        fontSize: maxFontSize,
                      ),
                      child: item.child,
                    ),
                  );
                },
              ),
            );
          }).toList(),
          value: value,
          hint: hint != null
              ? DefaultTextStyle(
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                  child: hint!,
                )
              : null,
          onChanged: onChanged,
          onSaved: onSaved,
          validator: FormBuilderValidators.compose([
            if (required) FormBuilderValidators.required(),
            ...?additionalValidators,
          ]),
          autovalidateMode: autovalidateMode,
          onTap: onTap,
          style: TextStyle(color: theme.colorScheme.onSurface),
          dropdownColor: theme.colorScheme.surface,
          decoration: decoration ??
              InputDecoration(
                filled: true,
                fillColor: theme.inputDecorationTheme.fillColor,
              ),
        ),
      ],
    );
  }
}

class AppDateTimePickerFormField extends StatelessWidget {
  const AppDateTimePickerFormField({
    required this.label,
    this.name,
    this.hintText,
    this.required = false,
    this.dateFormat,
    this.onChanged,
    this.onSaved,
    this.additionalValidators,
    this.inputType = InputType.both,
    this.initialDate,
    this.initialValue,
    this.decoration,
    this.style = const TextStyle(color: Colors.black),
    super.key,
  });
  final String label;
  final String? name;
  final bool required;
  final String? hintText;
  final DateFormat? dateFormat;
  final ValueChanged<DateTime?>? onChanged;
  final FormFieldSetter<DateTime>? onSaved;
  final List<FormFieldValidator<DateTime>>? additionalValidators;
  final InputType inputType;
  final DateTime? initialDate;
  final DateTime? initialValue;
  final InputDecoration? decoration;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label.capitalizeFirst!,
              style: TextStyle(color: theme.colorScheme.onSurface),
            ),
            if (required)
              Text(context.l10n.requiredFieldMarker,
                  style: TextStyle(color: theme.colorScheme.error))
            else
              const SizedBox(),
          ],
        ),
        FormBuilderDateTimePicker(
          name: name ?? label,
          inputType: inputType,
          format: dateFormat,
          style: style,
          decoration: decoration ??
              InputDecoration(
                fillColor: theme.inputDecorationTheme.fillColor,
                filled: true,
                hintText: hintText,
              ),
          validator: FormBuilderValidators.compose([
            if (required) FormBuilderValidators.required(),
            ...?additionalValidators,
          ]),
          initialDate: initialDate,
          initialValue: initialValue,
          onSaved: onSaved,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
