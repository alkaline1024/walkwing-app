import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/language_settings_controller.dart';
import 'package:walkwing/app/data/services/locale_service.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/l10n/l10n.dart';

class LanguageSettingsPage extends GetView<LanguageSettingsController> {
  const LanguageSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.settings,
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Column(
                      children: [
                        _buildLanguageCard(context),
                      ],
                    ),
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

  Widget _buildLanguageCard(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          // Header
          Row(
            children: [
              Text(
                context.l10n.changeLanguages,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Language options
          Column(
            children: controller.languages.map((language) {
              return _buildLanguageOption(context, language);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(BuildContext context, LanguageOption language) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: language.isAvailable
          ? () => controller.changeLanguage(language.code)
          : null,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Language info
            Row(
              children: [
                // Flag
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Center(
                    child: Text(
                      language.flag,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Language name
                Text(
                  language.name,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),

            // Checkbox or Coming Soon
            if (language.isAvailable)
              Obx(
                () => Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: controller.isLanguageSelected(language.code)
                        ? theme.colorScheme.primary
                        : Colors.transparent,
                    border: Border.all(
                      color: controller.isLanguageSelected(language.code)
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface
                              .withValues(alpha: 0.3),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: controller.isLanguageSelected(language.code)
                      ? Icon(
                          LucideIcons.check,
                          size: 8,
                          color: theme.colorScheme.onPrimary,
                        )
                      : null,
                ),
              )
            else
              Text(
                context.l10n.comingSoon,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
