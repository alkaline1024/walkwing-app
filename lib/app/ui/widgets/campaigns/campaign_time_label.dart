import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/l10n/l10n.dart';

enum CampaignTimeType {
  upcoming,
  inprogress,
  expired,
}

class CampaignTimeLabel extends StatelessWidget {
  const CampaignTimeLabel({
    required this.startedDate,
    required this.endedDate,
    super.key,
  });

  final DateTime startedDate;
  final DateTime endedDate;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final type = now.isBefore(startedDate)
        ? CampaignTimeType.upcoming
        : now.isAfter(endedDate)
            ? CampaignTimeType.expired
            : CampaignTimeType.inprogress;

    final style = _styleByType(context, type);

    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.75),
        borderRadius: BorderRadius.circular(999), // rounded-full
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: style.backgroundColor.withOpacity(0.25),
          borderRadius: BorderRadius.circular(999), // rounded-full
        ),
        child: Row(
          children: [
            Icon(
              _iconByType(type),
              size: 12,
              color: style.textColor,
            ),
            const SizedBox(width: 4),
            Text(
              style.label,
              style: TextStyle(
                fontSize: 12, // text-xs
                fontWeight: FontWeight.w600, // font-semibold
                color: style.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconByType(CampaignTimeType type) {
    switch (type) {
      case CampaignTimeType.upcoming:
        return LucideIcons.clock; // clock icon
      case CampaignTimeType.inprogress:
        return LucideIcons.play; // play icon
      case CampaignTimeType.expired:
        return LucideIcons.hourglass; // cross icon
    }
  }

  _LabelStyle _styleByType(BuildContext context, CampaignTimeType type) {
    final l10n = context.l10n;
    switch (type) {
      case CampaignTimeType.upcoming:
        return _LabelStyle(
          label: l10n.upcoming,
          backgroundColor: Color(0xFFFFD700), // yellow-400
          textColor: Color(0xFFFFD700),
        );
      case CampaignTimeType.inprogress:
        return _LabelStyle(
          label: l10n.inProgress,
          backgroundColor: Color(0xFF51A2FF), // blue-400
          textColor: Color(0xFF51A2FF),
        );
      case CampaignTimeType.expired:
        return _LabelStyle(
          label: l10n.expired,
          backgroundColor: Color(0xFFEF4444), // red-500
          textColor: Color(0xFFEF4444),
        );
    }
  }
}

class _LabelStyle {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const _LabelStyle({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });
}
