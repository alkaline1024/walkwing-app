import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ChallengeGashaponRollSuccessModal extends StatelessWidget {
  const ChallengeGashaponRollSuccessModal({
    required this.imgUrl,
    required this.itemName,
    required this.onGoToBackpack,
    required this.onUseNow,
    required this.onGoBack,
    required this.goBackTitle,
    super.key,
  });

  final String itemName;
  final String imgUrl;
  final VoidCallback onGoToBackpack;
  final VoidCallback onUseNow;
  final VoidCallback onGoBack;
  final String goBackTitle;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: context.theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Reward Received!',
              style: context.theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 32),
            Text(
              'Congratulations! You received',
              style: context.theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            _buildImageWidget(imgUrl, 120, 120),
            const SizedBox(height: 8),
            Text(
              itemName,
              style: context.theme.textTheme.bodyLarge?.copyWith(
                color: context.theme.colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Column(
              spacing: 8,
              children: [
                _buildCustomButton(
                  context,
                  onPressed: onGoToBackpack,
                  title: 'Go to Backpack',
                  isFill: true,
                ),
                _buildCustomButton(
                  context,
                  onPressed: onUseNow,
                  title: 'Use Now',
                  isFill: true,
                ),
                _buildCustomButton(
                  context,
                  onPressed: onGoBack,
                  title: goBackTitle,
                  isFill: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget(String imageUrl, double width, double height) {
    return Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: width,
          height: height,
          color: Colors.white,
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: Colors.white,
          child: const Icon(
            LucideIcons.archive,
            color: Colors.grey,
            size: 20,
          ),
        );
      },
    );
  }

  Widget _buildCustomButton(
    BuildContext context, {
    required VoidCallback? onPressed,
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
                  borderRadius: BorderRadius.circular(4),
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
                foregroundColor: const Color(0xFFF7F9FB),
                side: const BorderSide(color: Color(0xFFD1D5DC)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  title,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
    );
  }
}
