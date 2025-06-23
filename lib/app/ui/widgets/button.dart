import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  const Button({
    required this.title,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String title;
  final VoidCallback onPressed;
  final Icon? icon;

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
      onPressed: onPressed,
      icon: icon,
      label: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
    );
  }
}
