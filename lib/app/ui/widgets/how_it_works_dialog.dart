import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HowItWorksDialog extends StatelessWidget {
  const HowItWorksDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                "How's this work?",
                style: context.theme.textTheme.titleLarge,
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'There are 3 types of redeem method\n',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildParagraph(
                    title: '1. Shippable Items:',
                    description:
                        "You can request to have the item shipped to you by clicking the \"Request to Ship\" button on the item detail page. If you haven't saved your address, you'll be prompted to add it first, then you can return to request shipping.",
                    context: context,
                  ),
                  const SizedBox(height: 8),
                  _buildParagraph(
                    title: '2. Redeem by yourself:',
                    description:
                        'Click the "Redeem" button on the item detail page to generate a redeem code. Show this code to staff to claim your item.',
                    context: context,
                  ),
                  const SizedBox(height: 8),
                  _buildParagraph(
                    title: '3. Redeem by staff:',
                    description:
                        'Click the "Redeem" button on the item detail page to display a QR code. Show this QR code to staff for scanning.',
                    context: context,
                  ),
                  const SizedBox(height: 8),
                  _buildParagraph(
                      title: '4. Unredeemable',
                      description:
                          'This type of item cannot be shipped or redeemed by yourself. Please contact staff for assistance.',
                      context: context),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Back to Backpack button
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  border: Border.all(color: context.theme.colorScheme.outline),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),
                      child: const Text(
                        'Back to Backpack',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParagraph({
    required String title,
    required String description,
    required BuildContext context,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '$title\n',
                style: TextStyle(
                  color: context.theme.colorScheme.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: SizedBox(width: 16), // Indent using a SizedBox
              ),
              TextSpan(
                text: description,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
