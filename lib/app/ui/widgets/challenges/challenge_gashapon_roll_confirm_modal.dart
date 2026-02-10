import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChallengeGashaponRollConfirmModal extends StatelessWidget {
  const ChallengeGashaponRollConfirmModal({
    required this.gashaponMachineName,
    required this.onConfirm,
    required this.onCancel,
    super.key,
  });

  final String gashaponMachineName;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Confirm Roll', style: context.textTheme.titleLarge),
            const SizedBox(height: 32),
            Text(
              'You are about to roll',
              style: context.textTheme.bodyLarge,
            ),
            Text(
              gashaponMachineName,
              style: context.textTheme.bodyLarge,
            ),
            RichText(
              text: TextSpan(
                style: context.textTheme.titleMedium,
                children: [
                  const TextSpan(
                    text: 'Cost ',
                  ),
                  TextSpan(
                    text: '1 ',
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      color: context.theme.colorScheme.primary,
                    ),
                  ),
                  const TextSpan(
                    text: 'Roll',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildCustomButton(
              context,
              onPressed: onConfirm,
              title: 'Confirm',
              isFill: true,
            ),
            const SizedBox(height: 8),
            _buildCustomButton(
              context,
              onPressed: onCancel,
              title: 'Cancel',
              isFill: false,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCustomButton(
    BuildContext context, {
    required VoidCallback onPressed,
    required String title,
    required bool isFill,
  }) {
    return SizedBox(
      width: double.infinity,
      child: isFill
          ? ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.theme.colorScheme.primary,
                foregroundColor: context.theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  title,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.theme.colorScheme.onPrimary,
                  ),
                ),
              ),
            )
          : OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: context.theme.colorScheme.onSurface,
                side: BorderSide(color: context.theme.colorScheme.outline),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  title,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
    );
  }
}
