import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/edit_address_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/ui/widgets/form.dart';

class EditAddressPage extends GetView<EditAddressController> {
  const EditAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MainLayout(
      title: 'Profile',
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
                              color: context.theme.colorScheme.surfaceContainer,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: context.theme.colorScheme.shadow
                                      .withValues(alpha: 0.12),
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
                                  'Edit Address Information',
                                  style:
                                      theme.textTheme.headlineSmall?.copyWith(
                                    color: theme.colorScheme.onSurface,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 32),
                                _EditAddressForm(),
                                const SizedBox(height: 32),
                                Row(
                                  children: [
                                    Expanded(
                                      child: AbortButton(
                                        onPressed: () =>
                                            Get.back(result: false),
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
                                            : controller.saveAddressInfo,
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
                            color: context.theme.colorScheme.scrim
                                .withValues(alpha: 0.4),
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

class _EditAddressForm extends GetView<EditAddressController> {
  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: controller.formKey,
      child: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _CountryPicker(label: 'Country', required: true),
          Obx(() {
            if (controller.isThailand.value) {
              return Column(
                children: [
                  const SizedBox(height: 14),
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: AppDropdownButtonFormField<String>(
                            label: 'Province',
                            required: true,
                            isExpanded: true,
                            hint: const Text('Province'),
                            items: controller.provinceList
                                .map(
                                  (p) => DropdownMenuItem(
                                    value: p,
                                    child: Text(p),
                                  ),
                                )
                                .toList(),
                            value: controller.province.value.isNotEmpty
                                ? controller.province.value
                                : null,
                            onChanged: controller.updateProvince,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: AppDropdownButtonFormField<String>(
                            label: 'District',
                            required: true,
                            isExpanded: true,
                            hint: const Text('District'),
                            items: controller.districtList
                                .map(
                                  (d) => DropdownMenuItem(
                                    value: d,
                                    child: Text(d),
                                  ),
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
                  ),
                  const SizedBox(height: 14),
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: AppDropdownButtonFormField<String>(
                            label: 'Subdistrict',
                            required: true,
                            isExpanded: true,
                            hint: const Text('Subdistrict'),
                            items: controller.subdistrictList
                                .map(
                                  (s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(s),
                                  ),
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
                        const SizedBox(width: 14),
                        Expanded(
                          child: AppDropdownButtonFormField<String>(
                            label: 'Zip Code',
                            required: true,
                            isExpanded: true,
                            hint: const Text('Zip Code'),
                            items: controller.zipCodeList
                                .map(
                                  (z) => DropdownMenuItem(
                                    value: z,
                                    child: Text(z),
                                  ),
                                )
                                .toList(),
                            value: controller.thailandZipCode.value.isNotEmpty
                                ? controller.thailandZipCode.value
                                : null,
                            onChanged: controller.subdistrict.value.isNotEmpty
                                ? controller.updateZipCode
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Obx(
                    () => AppTextFormField(
                      name: 'address_line1',
                      label: 'Address Line 1 (Optional)',
                      hintText: 'Enter additional address details',
                      initialValue: controller.addressLine1.value,
                      onSaved: (v) => controller.addressLine1.value = v ?? '',
                      onChanged: (v) => controller.addressLine1.value = v ?? '',
                    ),
                  ),
                  Obx(
                    () => AppTextFormField(
                      name: 'address_line2',
                      label: 'Address Line 2 (Optional)',
                      hintText: 'Enter additional address details',
                      initialValue: controller.addressLine2.value,
                      onSaved: (v) => controller.addressLine2.value = v ?? '',
                      onChanged: (v) => controller.addressLine2.value = v ?? '',
                    ),
                  ),
                ],
              );
            } else {
              // Non-Thailand: Show manual address fields
              return Column(
                children: [
                  const SizedBox(height: 14),
                  Obx(
                    () => AppTextFormField(
                      name: 'address_line1',
                      label: 'Address Line 1',
                      required: true,
                      hintText: 'Enter your address line 1',
                      initialValue: controller.addressLine1.value,
                      onSaved: (v) => controller.addressLine1.value = v ?? '',
                      onChanged: (v) => controller.addressLine1.value = v ?? '',
                    ),
                  ),
                  Obx(
                    () => AppTextFormField(
                      name: 'address_line2',
                      label: 'Address Line 2',
                      hintText: 'Enter your address line 2 (optional)',
                      initialValue: controller.addressLine2.value,
                      onSaved: (v) => controller.addressLine2.value = v ?? '',
                      onChanged: (v) => controller.addressLine2.value = v ?? '',
                    ),
                  ),
                  Obx(
                    () => AppTextFormField(
                      name: 'city',
                      label: 'City',
                      required: true,
                      hintText: 'Enter your city',
                      initialValue: controller.city.value,
                      onSaved: (v) => controller.city.value = v ?? '',
                      onChanged: (v) => controller.city.value = v ?? '',
                    ),
                  ),
                  Obx(
                    () => AppTextFormField(
                      name: 'state',
                      label: 'State / Province',
                      required: true,
                      hintText: 'Enter your state or province',
                      initialValue: controller.state.value,
                      onSaved: (v) => controller.state.value = v ?? '',
                      onChanged: (v) => controller.state.value = v ?? '',
                    ),
                  ),
                  Obx(
                    () => AppTextFormField(
                      name: 'zip_code',
                      label: 'Zip / Postal Code',
                      required: true,
                      hintText: 'Enter your zip or postal code',
                      initialValue: controller.zipCode.value,
                      onSaved: (v) => controller.zipCode.value = v ?? '',
                      onChanged: (v) => controller.zipCode.value = v ?? '',
                      additionalValidators: [
                        FormBuilderValidators.zipCode(),
                      ],
                    ),
                  ),
                ],
              );
            }
          }),
        ],
      ),
    );
  }
}

class _CountryPicker extends GetView<EditAddressController> {
  const _CountryPicker({required this.label, this.required = false});
  final String label;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue:
          controller.country.value.isNotEmpty ? controller.country.value : 'TH',
      validator: required
          ? (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a country';
              }
              return null;
            }
          : null,
      onSaved: (value) => controller.country.value = value ?? 'TH',
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(label),
                if (required)
                  Text(' *',
                      style: TextStyle(color: context.theme.colorScheme.error)),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: context.theme.colorScheme.surfaceContainerHighest,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(4)),
                border: field.hasError
                    ? Border.all(color: context.theme.colorScheme.error)
                    : null,
              ),
              padding: EdgeInsets.zero,
              child: Obx(
                () => CountryCodePicker(
                  searchDecoration: const InputDecoration(
                    hintText: 'Search country',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (CountryCode countryCode) {
                    controller.updateCountry(countryCode);
                    field.didChange(countryCode.code);
                  },
                  initialSelection: controller.country.value.isNotEmpty
                      ? controller.country.value
                      : 'TH', // Default to Thailand
                  favorite: const ['TH'],
                  showDropDownButton: true,
                  alignLeft: true,
                  dialogBackgroundColor:
                      context.theme.colorScheme.surfaceContainer,
                  textStyle:
                      TextStyle(color: context.theme.colorScheme.onSurface),
                  barrierColor:
                      context.theme.colorScheme.scrim.withValues(alpha: 0.54),
                ),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 12),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                    color: context.theme.colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
