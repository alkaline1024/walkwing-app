import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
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
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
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
