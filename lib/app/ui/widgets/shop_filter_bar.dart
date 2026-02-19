import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Pill-shaped search field for the shop page.
class ShopSearchField extends StatelessWidget {
  const ShopSearchField({
    required this.hintText,
    this.onChanged,
    super.key,
  });

  final String hintText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextField(
      onChanged: onChanged,
      style: TextStyle(color: theme.colorScheme.onSurface),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        prefixIcon: Icon(
          LucideIcons.search,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        filled: true,
        fillColor: theme.colorScheme.surfaceContainer,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: theme.colorScheme.primary),
        ),
      ),
    );
  }
}

/// Pill-shaped province/location selector for the shop page.
class ShopLocationSelector extends StatelessWidget {
  const ShopLocationSelector({
    required this.selectedProvince,
    required this.provinces,
    required this.allLabel,
    this.onChanged,
    super.key,
  });

  final String selectedProvince;
  final List<String> provinces;
  final String allLabel;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DropdownButtonFormField<String>(
      initialValue: selectedProvince.isEmpty ? '' : selectedProvince,
      isExpanded: true,
      icon: const SizedBox.shrink(),
      style: TextStyle(color: theme.colorScheme.onSurface, fontSize: 14),
      dropdownColor: theme.colorScheme.surfaceContainer,
      items: [
        DropdownMenuItem<String>(value: '', child: Text(allLabel)),
        ...provinces.map(
          (p) => DropdownMenuItem<String>(value: p, child: Text(p)),
        ),
      ],
      onChanged: (value) => onChanged?.call(value ?? ''),
      decoration: InputDecoration(
        prefixIcon: Icon(
          LucideIcons.mapPin,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        filled: true,
        fillColor: theme.colorScheme.surfaceContainer,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: theme.colorScheme.primary),
        ),
      ),
    );
  }
}
