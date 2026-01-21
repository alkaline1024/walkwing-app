import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaign_detail_controller.dart';
import 'package:walkwing/app/controllers/campaign_missions_controller.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_detail_page.dart';

class MissionListView extends StatelessWidget {
  final CampaignMissionsController controller;

  const MissionListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: controller.activity.missions.length,
      itemBuilder: (_, i) {
        final m = controller.activity.missions[i];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _MissionListItem(
            mission: m,
            index: i,
            isDark: Theme.of(context).brightness == Brightness.dark,
          ),
        );
      },
    );
  }
}

class _MissionListItem extends StatelessWidget {
  final Mission mission;
  final int index;
  final bool isDark;
  final VoidCallback? onTapAction;

  const _MissionListItem({
    super.key,
    required this.mission,
    required this.index,
    required this.isDark,
    this.onTapAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    // ===== Card colors =====
    final Color bgColor;
    final Color borderColor;
    final Color shadowColor;

    if (mission.completed) {
      bgColor = const Color(0xFF111827).withGreen(50); // gray-900
      borderColor = primary.withAlpha(200); // primary
      shadowColor = primary; // primary with opacity
    } else if (isDark) {
      bgColor = const Color(0xFF111827); // gray-900
      borderColor = const Color.fromARGB(255, 109, 113, 119); // gray-700
      shadowColor = Colors.black;
    } else {
      bgColor = Colors.white;
      borderColor = const Color(0xFFE5E7EB); // gray-200
      shadowColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: shadowColor.withValues(alpha: 0.5),
              blurRadius: 24,
              offset: const Offset(0, 6),
            )
          ]),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MissionIndexBadge(
              mission: mission,
              index: index,
              isDark: isDark,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _MissionContent(
                mission: mission,
                isDark: isDark,
                onTapAction: onTapAction,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MissionIndexBadge extends StatelessWidget {
  final Mission mission;
  final int index;
  final bool isDark;

  const _MissionIndexBadge({
    required this.mission,
    required this.index,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    Color bg;
    Color fg;

    if (mission.completed) {
      bg = primary;
      fg = Colors.black;
    } else if (mission.type == MissionType.qr) {
      bg = Colors.blue.withOpacity(0.2);
      fg = Colors.blue;
    } else {
      bg = Colors.purple.withOpacity(0.2);
      fg = Colors.purple;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: mission.completed
          ? const Icon(Icons.check, size: 18)
          : Text(
              '${index + 1}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: fg,
              ),
            ),
    );
  }
}

class _MissionContent extends StatelessWidget {
  final Mission mission;
  final bool isDark;
  final VoidCallback? onTapAction;

  const _MissionContent({
    required this.mission,
    required this.isDark,
    this.onTapAction,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ===== Title + badges =====
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              mission.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (mission.completed)
              _Badge(
                text: 'Completed',
                bg: primary.withOpacity(0.2),
                fg: primary,
              ),
            if (!mission.completed && mission.required)
              _Badge(
                text: 'Required',
                bg: Colors.red.withOpacity(0.2),
                fg: Colors.red,
              ),
          ],
        ),

        const SizedBox(height: 8),

        // ===== Description =====
        Text(
          mission.description,
          style: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),

        // ===== Location =====
        if (mission.location != null) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.location_pin, size: 16, color: primary),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  mission.location!.name,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
        ],

        if (mission.location?.name != null) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(LucideIcons.mapPin, size: 16, color: primary),
              Text(
                mission.location!.name,
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ],

        const SizedBox(height: 12),

        // ===== Action Button =====
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: mission.completed ? null : onTapAction,
            icon: Icon(
              mission.completed
                  ? LucideIcons.check
                  : mission.type == MissionType.qr
                      ? LucideIcons.camera
                      : LucideIcons.messageCircleQuestionMark,
              size: 18,
            ),
            label: Text(
              mission.completed
                  ? 'Mission Completed'
                  : mission.type == MissionType.qr
                      ? 'Scan QR Code'
                      : 'Answer Question',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: mission.completed
                  ? (isDark ? Colors.grey[700] : Colors.grey[300])
                  : mission.type == MissionType.qr
                      ? Colors.blue
                      : Colors.purple,
              foregroundColor: mission.completed ? Colors.grey : Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;

  const _Badge({
    required this.text,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: fg,
        ),
      ),
    );
  }
}
