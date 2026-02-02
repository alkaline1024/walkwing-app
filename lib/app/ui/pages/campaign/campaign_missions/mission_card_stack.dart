import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_detail_controller.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_missions_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/data/models/qr_location_model.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_detail_page.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

class MissionCardStack extends StatefulWidget {
  const MissionCardStack({super.key, required this.controller});

  final CampaignMissionsController controller;

  @override
  State<MissionCardStack> createState() => _MissionCardStackState();
}

class _MissionCardStackState extends State<MissionCardStack>
    with SingleTickerProviderStateMixin {
  _MissionCardStackState();

  Offset offset = Offset.zero;
  String dragDirection = "right";

  static const swipeThreshold = 120.0;

  late final AnimationController _anim;
  Animation<Offset>? _offsetAnim;

  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..addListener(() {
        if (_offsetAnim != null) {
          setState(() => offset = _offsetAnim!.value);
        }
      });
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails d) {
    if (_isAnimating) return;

    setState(() {
      offset += d.delta;

      if (offset.dx > 0) {
        dragDirection = "right";
      } else if (offset.dx < 0) {
        dragDirection = "left";
      }
    });
  }

  Future<void> _animateTo(Offset target,
      {Curve curve = Curves.easeOutCubic}) async {
    _offsetAnim = Tween<Offset>(
      begin: offset,
      end: target,
    ).animate(CurvedAnimation(parent: _anim, curve: curve));

    _isAnimating = true;
    _anim
      ..stop()
      ..reset();

    await _anim.forward();
    _isAnimating = false;
  }

  Future<void> _onPanEnd(DragEndDetails d) async {
    if (_isAnimating) return;

    // เพิ่มความสมจริง: ใช้ velocity ช่วยตัดสิน
    final vx = d.velocity.pixelsPerSecond.dx;

    final shouldSwipeRight = offset.dx > swipeThreshold || vx > 900;
    final shouldSwipeLeft = offset.dx < -swipeThreshold || vx < -900;

    if (shouldSwipeRight) {
      // animate ออกไปทางขวา
      await _animateTo(const Offset(520, 0), curve: Curves.easeIn);

      widget.controller.prev();

      // reset กลับมาเริ่มใหม่แบบไม่มีสะดุด
      setState(() => offset = Offset.zero);
      return;
    }

    if (shouldSwipeLeft) {
      await _animateTo(const Offset(-520, 0), curve: Curves.easeIn);

      widget.controller.next();
      setState(() => offset = Offset.zero);
      return;
    }

    // ไม่ถึง threshold → เด้งกลับ
    await _animateTo(Offset.zero, curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // ทำ motion ให้ smooth
    final dx = offset.dx;
    final progress = (dx.abs() / 260).clamp(0.0, 1.0);

    final activeScale = lerpDouble(1.0, 0.98, progress)!;
    final bgScale = lerpDouble(0.8, 0.97, progress)!;
    final bgOpacity = lerpDouble(0.5, 1.0, progress)!;

    final angle = dx / 360; // rotate

    return SafeArea(
      child: Obx(
        () {
          final missions = widget.controller.missions.value;
          final currentIndex = widget.controller.currentIndex.value;

          if (widget.controller.isLoadingMissions.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (missions.isEmpty) {
            return Center(
              child: Text(
                'No missions available.',
                style: theme.textTheme.bodyMedium,
              ),
            );
          }

          final prevMission =
              missions[(currentIndex - 1 + missions.length) % missions.length];
          final nextMission = missions[(currentIndex + 1) % missions.length];

          final shadowMission =
              dragDirection == 'right' ? prevMission : nextMission;

          return Column(
            spacing: 32,
            children: [
              _MissionProgressBar(context),
              Expanded(
                child: Stack(
                  children: [
                    // Shadow background card
                    if (shadowMission != null)
                      Positioned.fill(
                        child: Opacity(
                          opacity: bgOpacity,
                          child: Transform.scale(
                            scale: bgScale,
                            child: _MissionCard(
                              mission: shadowMission,
                              footerText:
                                  "Mission ${_shadowIndexText(currentIndex, missions.length, dragDirection)} of ${missions.length}",
                            ),
                          ),
                        ),
                      ),

                    // Active card
                    Positioned.fill(
                      child: GestureDetector(
                        onPanUpdate: _onPanUpdate,
                        onPanEnd: _onPanEnd,
                        child: Transform.translate(
                          offset: offset,
                          child: Transform.rotate(
                            angle: angle,
                            child: Transform.scale(
                              scale: activeScale,
                              child: _MissionCard(
                                mission: widget.controller.currentMission,
                                footerText:
                                    "Mission ${currentIndex + 1} of ${missions.length}",
                                onSubmit: () {
                                  if (widget.controller.currentMission
                                          .missionType ==
                                      CampaignMissionType.scanQrCode) {
                                    widget.controller.handleScanQrCode();
                                  } else if (widget.controller.currentMission
                                          .missionType ==
                                      CampaignMissionType.question) {
                                    widget.controller
                                        .handleSubmitAnswerQuestion();
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                spacing: 16,
                children: [
                  Text(
                    '👆 Swipe to browse missions',
                    style: theme.textTheme.bodyMedium,
                  ),
                  SwipeBrowseIndicator(
                    index: currentIndex,
                    total: missions.length,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  int _shadowIndexText(int currentIndex, int length, String direction) {
    final idx = direction == "right"
        ? (currentIndex - 1 + length) % length
        : (currentIndex + 1) % length;
    return idx + 1;
  }

  Widget _MissionProgressBar(BuildContext context) {
    // TODO: get missions from controller
    final List<CampaignMissionModel> missions = [];
    final total = missions.length;
    final completed = widget.controller.completedCount;
    final progress = total == 0 ? 0.0 : completed / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progress,
          minHeight: 8,
          backgroundColor: Colors.grey.shade900,
          valueColor: AlwaysStoppedAnimation(
              Theme.of(context).colorScheme.primary), // Primary color
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}

class _MissionCard extends StatelessWidget {
  final CampaignMissionModel mission;

  /// example: "Mission 1 of 3"
  final String footerText;

  /// optional if you want editable answer
  final TextEditingController? answerController;

  /// optional callback
  final VoidCallback? onSubmit;

  const _MissionCard({
    super.key,
    required this.mission,
    required this.footerText,
    this.answerController,
    this.onSubmit,
  });

  bool get _isQr => mission.missionType == CampaignMissionType.scanQrCode;
  bool get _isQuestion => mission.missionType == CampaignMissionType.question;
  bool get _isCompleted => mission.isCompleted;

  @override
  Widget build(BuildContext context) {
    final bg = _buildBackground();
    final radius = BorderRadius.circular(28);
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: bg,
        border: _isCompleted
            ? Border.all(
                color: primary,
                width: 2,
              )
            : Border.all(
                color: Colors.grey.shade500.withAlpha(75),
                width: 1,
              ),
        boxShadow: [
          BoxShadow(
            blurRadius: 40,
            offset: Offset(0, 24),
            color: _isCompleted ? primary.withAlpha(75) : Color(0xCC000000),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            // soft vignette
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withOpacity(0.04),
                      Colors.black.withOpacity(0.25),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // top chips row
                  Row(
                    children: [
                      _TopChip(
                        icon: _isQr
                            ? LucideIcons.qrCode
                            : LucideIcons.messageCircleQuestionMark,
                        text: _isQr ? "QR Scan" : "Question",
                        tone: _isQr ? _ChipTone.blue : _ChipTone.purple,
                      ),
                      const Spacer(),
                      if (_isCompleted)
                        _TopChip(
                          icon: Icons.check_rounded,
                          text: "COMPLETED",
                          tone: _ChipTone.green,
                        ),
                    ],
                  ),

                  const SizedBox(height: 86),

                  // title
                  Text(
                    mission.name.getLocalizedName(),
                    style: const TextStyle(
                      height: 1.07,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.6,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // description
                  Text(
                    mission.description.getLocalizedName(),
                    style: TextStyle(
                      height: 1.5,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withOpacity(0.64),
                    ),
                  ),

                  const Spacer(),
                  // // bottom panel (location for qr)
                  if (_isQr && mission.qrLocation != null) ...[
                    _LocationPanel(location: mission.qrLocation!.location),
                    const SizedBox(height: 14),
                  ],

                  // input + button (for question)
                  if (_isQuestion) ...[
                    _AnswerInput(controller: answerController),
                    const SizedBox(height: 14),
                  ],

                  // action button
                  _PrimaryButton(
                    label: _isCompleted
                        ? "Mission Completed"
                        : (_isQr ? "Scan QR Code" : "Submit Answer"),
                    icon: _isCompleted
                        ? LucideIcons.check
                        : (_isQr
                            ? LucideIcons.qrCode
                            : LucideIcons.messageCircleQuestionMark),
                    onTap: onSubmit,
                    disabled: _isCompleted,
                  ),

                  const SizedBox(height: 12),

                  // footer
                  Center(
                    child: Text(
                      footerText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.28),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  LinearGradient _buildBackground() {
    if (_isQr) {
      // left card (teal-green)
      return const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF0A3B39),
          Color(0xFF072A2A),
          Color(0xFF061E22),
          Color(0xFF04131A),
        ],
        stops: [0.0, 0.32, 0.68, 1.0],
      );
    }

    // right card (navy)
    return const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF151B2A),
        Color(0xFF0C1020),
        Color(0xFF070B16),
        Color(0xFF050711),
      ],
      stops: [0.0, 0.34, 0.7, 1.0],
    );
  }
}

class _LocationPanel extends StatelessWidget {
  const _LocationPanel({required this.location});
  final LocationModel location;

  @override
  Widget build(BuildContext context) {
    final address = location.address;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF0A0F1C).withOpacity(0.32),
        border: Border.all(
          color: Colors.white.withOpacity(0.06),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.10),
            ),
            child: Icon(
              Icons.location_on_rounded,
              size: 18,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (address != null && address.isNotEmpty)
                  Text(
                    address,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _AnswerInput extends StatelessWidget {
  final TextEditingController? controller;
  const _AnswerInput({this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: TextField(
        controller: controller,
        enabled: false, // screenshot shows disabled
        style: const TextStyle(
          fontSize: 15,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        decoration: InputDecoration(
          hintText: "Type your answer...",
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.24),
            fontWeight: FontWeight.w600,
          ),
          filled: true,
          fillColor: const Color(0xFF0B0F1B).withOpacity(0.55),
          contentPadding: const EdgeInsets.symmetric(horizontal: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: const Color(0xFF8B5CF6).withOpacity(0.45),
              width: 1.2,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: const Color(0xFF8B5CF6).withOpacity(0.45),
              width: 1.2,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: const Color(0xFF8B5CF6).withOpacity(0.45),
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool disabled;

  const _PrimaryButton({
    required this.label,
    this.icon,
    this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor =
        disabled ? Colors.white.withOpacity(0.24) : theme.colorScheme.onPrimary;
    final buttonColor = disabled
        ? Color(0xFFB6BDC9).withOpacity(0.22)
        : theme.colorScheme.primary;
    return Container(
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: buttonColor,
        boxShadow: !disabled
            ? [
                BoxShadow(
                  blurRadius: 34,
                  offset: const Offset(0, 12),
                  color: const Color(0xFF00FF9D).withOpacity(0.08),
                )
              ]
            : null,
        border: Border.all(
          width: 1,
          color: Colors.white.withOpacity(0.06),
        ),
      ),
      child: InkWell(
        onTap: disabled ? null : onTap,
        borderRadius: BorderRadius.circular(18),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 18,
                  color: textColor,
                ),
                const SizedBox(width: 10),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _ChipTone { blue, purple, green }

class _TopChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final _ChipTone tone;

  const _TopChip({
    required this.icon,
    required this.text,
    required this.tone,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      _ChipTone.blue => (
          const Color(0xFF2D77FF).withOpacity(0.18),
          const Color(0xFF8BB4FF),
        ),
      _ChipTone.purple => (
          const Color(0xFF8B5CF6).withOpacity(0.18),
          const Color(0xFFC4A7FF),
        ),
      _ChipTone.green => (
          const Color(0xFF00FF9D).withOpacity(0.16),
          const Color(0xFF00FF9D),
        ),
    };

    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              width: 1,
              color: Colors.white.withOpacity(0.06),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: fg),
              const SizedBox(width: 8),
              Text(
                text,
                style: TextStyle(
                  color: fg,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SwipeBrowseIndicator extends StatelessWidget {
  /// current mission index (0-based)
  final int index;

  /// total missions
  final int total;

  const SwipeBrowseIndicator({
    super.key,
    required this.index,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _MissionPagerDots(
      index: index,
      total: total,
    );
  }
}

class _MissionPagerDots extends StatelessWidget {
  final int index;
  final int total;

  const _MissionPagerDots({
    required this.index,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = Theme.of(context).colorScheme.primary;
    final inactiveColor = Colors.white.withOpacity(0.22);

    return SizedBox(
      height: 14,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(total, (i) {
          final active = i == index;

          if (active) {
            // active = pill
            return Container(
              width: 34,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: activeColor,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                    color: activeColor.withOpacity(0.20),
                  ),
                ],
              ),
            );
          }

          // inactive = dot
          return Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: inactiveColor,
            ),
          );
        }),
      ),
    );
  }
}
