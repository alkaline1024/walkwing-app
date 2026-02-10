import 'package:flutter/material.dart';
import 'package:walkwing/l10n/l10n.dart';

class PasswordStrengthBar extends StatelessWidget {
  final String password;

  const PasswordStrengthBar({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final validation = _checkPasswordStrength(password);
    final strength = validation['strength'] as int;
    final message = validation['message'] as String;
    final color = validation['color'] as Color;
    final progress = validation['progress'] as double;

    if (password.isEmpty) {
      return const SizedBox.shrink();
    }

    String localizedMessage = '';
    final l10n = context.l10n;
    switch (message) {
      case 'weak':
        localizedMessage = l10n.weak;
        break;
      case 'fair':
        localizedMessage = l10n.fair;
        break;
      case 'strong':
        localizedMessage = l10n.strong;
        break;
      default:
        localizedMessage = '';
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Row(
        children: [
          Expanded(
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
              color: color,
              minHeight: 4,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            localizedMessage.isNotEmpty ? localizedMessage : message,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _checkPasswordStrength(String password) {
    bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
    bool hasDigits = password.contains(RegExp(r'[0-9]'));
    bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    bool hasSpecialCharacters = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    if (password.isEmpty) {
      return {'strength': 0, 'message': '', 'color': Colors.transparent, 'progress': 0.0};
    }

    if (password.length < 8) {
      return {'strength': 1, 'message': 'weak', 'color': Colors.red, 'progress': 0.33};
    }

    // Criteria: length>=8 + (upper && lower && digit) -> Strong
    if (password.length >= 8 && hasUppercase && hasLowercase && hasDigits && hasSpecialCharacters) {
      return {'strength': 3, 'message': 'strong', 'color': Colors.green, 'progress': 1.0};
    }

    // Otherwise fair
    return {'strength': 2, 'message': 'fair', 'color': Colors.orange, 'progress': 0.66};
  }
}
