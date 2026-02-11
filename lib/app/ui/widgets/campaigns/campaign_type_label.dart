import 'package:flutter/material.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/l10n/l10n.dart';

class CampaignTypeLabel extends StatelessWidget {
  const CampaignTypeLabel({
    required this.type,
    super.key,
  });

  final CampaignType type;

  @override
  Widget build(BuildContext context) {
    final _LabelStyle style = _styleByType(context, type);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: BorderRadius.circular(999), // rounded-full
      ),
      child: Text(
        style.label,
        style: TextStyle(
          fontSize: 12, // text-xs
          fontWeight: FontWeight.w600, // font-semibold
          color: style.textColor,
        ),
      ),
    );
  }

  _LabelStyle _styleByType(BuildContext context, CampaignType type) {
    final l10n = context.l10n;
    switch (type) {
      case CampaignType.missionWalk:
        return  _LabelStyle(
          label:  l10n.missionWalk,
          backgroundColor: Color(0xFF00FF9D),
          textColor: Colors.black,
        );
      case CampaignType.tripWalk:
        return  _LabelStyle(
          label: l10n.tripWalk,
          backgroundColor: Color(0xFF8B5CF6), // purple-500
          textColor: Colors.white,
        );
      case CampaignType.cityWalk:
        return  _LabelStyle(
          label: l10n.cityWalk,
          backgroundColor: Color(0xFF3B82F6), // blue-500
          textColor: Colors.white,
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
