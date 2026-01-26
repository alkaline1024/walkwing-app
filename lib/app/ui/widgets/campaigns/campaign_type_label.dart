import 'package:flutter/material.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';

class CampaignTypeLabel extends StatelessWidget {
  final CampaignType type;

  const CampaignTypeLabel({
    super.key,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final _LabelStyle style = _styleByType(type);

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

  _LabelStyle _styleByType(CampaignType type) {
    switch (type) {
      case CampaignType.missionWalk:
        return const _LabelStyle(
          label: 'Mission',
          backgroundColor: Color(0xFF00FF9D),
          textColor: Colors.black,
        );
      case CampaignType.tripWalk:
        return const _LabelStyle(
          label: 'Trip',
          backgroundColor: Color(0xFF8B5CF6), // purple-500
          textColor: Colors.white,
        );
      case CampaignType.cityWalk:
        return const _LabelStyle(
          label: 'City',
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
