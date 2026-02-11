import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/ui/widgets/popup/animate_popup.dart';
import 'package:walkwing/l10n/l10n.dart';

class Reward {
  const Reward({
    this.gashapons,
  });

  final List<GashaponRollReward>? gashapons;
}

class GashaponRollReward {
  final String machineName;
  final int numberOfRolls;
  final int? remainingRolls;

  const GashaponRollReward({
    required this.machineName,
    required this.numberOfRolls,
    this.remainingRolls,
  });
}

class CongratulationsRewardPopup extends StatelessWidget {
  final Reward? reward;

  final bool isOpen;
  final VoidCallback onClose;

  /// CTA: Go to gashapons
  final VoidCallback? onGoToGashapons;

  const CongratulationsRewardPopup({
    required this.reward,
    required this.isOpen,
    required this.onClose,
    this.onGoToGashapons,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final r = reward!;
    return AnimatedPopup(
      isOpen: isOpen,
      onClosed: onClose,
      child: _PopupCard(
        reward: r,
        onClose: onClose,
        onGoToGashapons: onGoToGashapons,
      ),
    );
  }
}

class _PopupCard extends StatelessWidget {
  final Reward reward;
  final VoidCallback onClose;
  final VoidCallback? onGoToGashapons;

  const _PopupCard({
    required this.reward,
    required this.onClose,
    required this.onGoToGashapons,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final radius = BorderRadius.circular(26);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      width: MediaQuery.of(context).size.width * 0.92,
      constraints: const BoxConstraints(maxWidth: 420),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF141A2A),
            Color(0xFF0C1020),
            Color(0xFF070B16),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            blurRadius: 50,
            offset: Offset(0, 26),
            color: Color(0xCC000000),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            // green border glow
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _PopupGlowBorderPainter(
                    radius: 26,
                    glowColor: const Color(0xFF00FF9D),
                  ),
                ),
              ),
            ),

            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
                child: Column(
                  spacing: 12,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // top row: icon + close
                    Row(
                      children: [
                        const Spacer(),
                        Container(
                          width: 74,
                          height: 74,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF00FF9D),
                          ),
                          child: const Icon(
                            LucideIcons.gift,
                            size: 34,
                            color: Colors.black,
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),

                     Text(
                      l10n.congratulations,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.4,
                      ),
                    ),

                    Text(
                      l10n.completedAllMissions,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.55),
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    if (reward.gashapons != null &&
                        reward.gashapons!.isNotEmpty)
                      for (final (index, reward) in reward.gashapons!.indexed)
                        _RewardTile(
                          tone: _RewardTone.purple,
                          title:
                              "+${reward.numberOfRolls} ${l10n.rolls} ${reward.machineName}",
                          subtitle: reward.remainingRolls != null
                              ? l10n.remainingRolls(
                                  reward.remainingRolls!,
                                )
                              : l10n.gashaponMachineTickets,
                          iconBg: const Color(0xFF9B5CFF),
                          icon: LucideIcons.ticket,
                        ).animate().fadeIn(
                              duration: 400.ms,
                              delay: (index * 200).ms,
                            ),

                    // // reward cards
                    // if (reward.wwCoins != null)
                    //   _RewardTile(
                    //     tone: _RewardTone.gold,
                    //     title: "+${reward.wwCoins} WW Coins",
                    //     subtitle: "WalkWing Loyalty Points",
                    //     trailing:
                    //         const Text("🌕", style: TextStyle(fontSize: 18)),
                    //     iconBg: const Color(0xFFB88700),
                    //     icon: LucideIcons.coins,
                    //   ),
                    // if (reward.carbonCoins != null)
                    //   _RewardTile(
                    //     tone: _RewardTone.green,
                    //     title: "+${reward.carbonCoins} Carbon Coins",
                    //     subtitle: "Environmental Impact Points",
                    //     trailing:
                    //         const Text("🌱", style: TextStyle(fontSize: 18)),
                    //     iconBg: const Color(0xFF00FF9D),
                    //     icon: LucideIcons.leaf,
                    //   ),
                    // if (reward.badge != null)
                    //   _RewardTile(
                    //     tone: _RewardTone.purple,
                    //     title: reward.badge!.title,
                    //     subtitle: reward.badge!.subtitle,
                    //     trailing:
                    //         const Text("🏆", style: TextStyle(fontSize: 18)),
                    //     iconBg: const Color(0xFF9B5CFF),
                    //     icon: LucideIcons.award,
                    //   ),

                    const SizedBox(height: 8),

                    // primary CTA
                    Column(
                      children: [
                        _PopupPrimaryButton(
                          label: l10n.goToGashapons,
                          onTap: onGoToGashapons,
                        ),
                        const SizedBox(height: 12),
                        // close
                        TextButton(
                          onPressed: onClose,
                          child: Text(
                            l10n.close,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.78),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        )
                      ],
                    ).animate().fadeIn(
                          duration: 500.ms,
                          delay: ((reward.gashapons?.length ?? 0) * 200).ms,
                        ),
                  ],
                ),
              ),
            ),

            Positioned(
              top: 12,
              right: 12,
              child: IconButton(
                onPressed: onClose,
                icon: const Icon(LucideIcons.x),
                color: Colors.white.withOpacity(0.70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _RewardTone { gold, green, purple }

class _RewardTile extends StatelessWidget {
  final _RewardTone tone;
  final String title;
  final String subtitle;
  final Color iconBg;
  final IconData icon;
  final Widget? trailing;

  const _RewardTile({
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.iconBg,
    required this.icon,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final bg = switch (tone) {
      _RewardTone.gold => const Color(0xFF3A341C),
      _RewardTone.green => const Color(0xFF123826),
      _RewardTone.purple => const Color(0xFF2A2148),
    };

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: bg.withOpacity(0.72),
        border: Border.all(
          width: 1,
          color: Colors.white.withOpacity(0.06),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconBg.withOpacity(0.22),
            ),
            child: Icon(icon, color: iconBg, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.55),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _PopupPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _PopupPrimaryButton({
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF00FF9D),
            Color(0xFF00E08B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 26,
            offset: const Offset(0, 14),
            color: const Color(0xFF00FF9D).withOpacity(0.22),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.ticket, size: 18, color: Colors.black),
              SizedBox(width: 10),
              Text(
                context.l10n.goToGashapons,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 15.2,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PopupGlowBorderPainter extends CustomPainter {
  final double radius;
  final Color glowColor;

  _PopupGlowBorderPainter({
    required this.radius,
    required this.glowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(2, 2, size.width - 4, size.height - 4),
      Radius.circular(radius),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..color = glowColor.withOpacity(0.95);

    canvas.drawRRect(rrect, paint);

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..color = glowColor.withOpacity(0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);

    canvas.drawRRect(rrect, glowPaint);
  }

  @override
  bool shouldRepaint(covariant _PopupGlowBorderPainter oldDelegate) {
    return oldDelegate.glowColor != glowColor || oldDelegate.radius != radius;
  }
}
