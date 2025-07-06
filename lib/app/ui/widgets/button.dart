import 'package:flutter/material.dart';
import 'package:walkwing/app/ui/theme/colors.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    required this.title,
    required this.onPressed,
    this.icon,
    this.fontSize = 16,
    this.enabled = true,
    this.padding,
    super.key,
  });

  final String title;
  final VoidCallback? onPressed;
  final Icon? icon;
  final bool enabled;
  final double fontSize;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: padding ?? const EdgeInsets.fromLTRB(16, 8, 16, 8),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      onPressed: enabled ? onPressed : null,
      icon: icon ?? const SizedBox.shrink(),
      label: Text(
        title,
        style: TextStyle(fontSize: fontSize),
      ),
    );
  }
}

class AbortButton extends StatelessWidget {
  const AbortButton({
    required this.title,
    required this.onPressed,
    this.icon,
    this.enabled = true,
    super.key,
  });

  final String title;
  final VoidCallback? onPressed;
  final Icon? icon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.grey400,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      onPressed: enabled ? onPressed : null,
      icon: icon ?? const SizedBox.shrink(),
      label: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
