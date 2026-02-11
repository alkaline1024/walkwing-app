import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/ui/widgets/buttons/primary_button.dart';
import 'package:walkwing/l10n/l10n.dart';

class MissionButton extends StatelessWidget {
  const MissionButton({
    required this.type,
    required this.onPressed,
    this.completed = false,
    this.loading = false,
    this.height = 52,
    super.key,
  });

  final CampaignMissionType type;
  final VoidCallback? onPressed;
  final bool completed;
  final bool loading;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final icon = completed
        ? LucideIcons.check
        : (type == CampaignMissionType.scanQrCode
            ? LucideIcons.camera
            : LucideIcons.messageCircleQuestionMark);
    final label = completed
        ? l10n.missionCompleted
        : type == CampaignMissionType.scanQrCode
            ? l10n.scanQrCode
            : l10n.answerQuestion;
    return ElevatedButton.icon(
      icon: loading
          ? SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Icon(icon),
      label: Text(label),
      onPressed: completed || loading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size.fromHeight(height),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: type == CampaignMissionType.scanQrCode
            ? AppColors.missionScan
            : AppColors.missionQuestion,
      ),
    );
  }
}
