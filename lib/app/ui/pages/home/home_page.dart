import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/data/repositories/health_repository.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/banner_carousel.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/button.dart';
import 'package:walkwing/app/ui/widgets/users/user_avatar.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  Future<void> _claimPoints(BuildContext context) async {
    final l10n = context.l10n;
    unawaited(
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      ),
    );
    final result = await controller.claimTodayPoints();
    logger.t(result);
    if (!context.mounted) return;
    Get.back(); // Remove loading dialog
    if (result is Ok<int>) {
      final points = result.value;
      await Get.defaultDialog(
        title: l10n.pointsClaimed,
        barrierDismissible: false,
        backgroundColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.all(16),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              l10n.congratulations,
              style: const TextStyle(fontSize: 16),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.youveReceived,
                  style: const TextStyle(fontSize: 16),
                ),
                const Text(' '),
                Text(
                  '${formatWalkWingPoint(points)} ${l10n.wwPoints}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
        confirm: SubmitButton(
          title: l10n.backToHomepage,
          onPressed: () => Get.back(closeOverlays: true),
        ),
      );
    } else if (result is Error<int>) {
      Get.snackbar(
        l10n.claimFailed,
        result.error.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.home,
      child: ColoredBox(
        color: Colors.white, // Set screen background to white
        child: RefreshIndicator(
          onRefresh: controller.fetchAll,
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Make the rest scrollable
                Expanded(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      children: [
                        // User Info & Stats
                        Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(24),
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          child: Column(
                            spacing: 16,
                            children: [
                              Row(
                                children: [
                                  // User Avatar - reactive to user changes
                                  Obx(() {
                                    final userId =
                                        controller.currentUserId.value;
                                    if (userId != null) {
                                      return UserAvatar(
                                        userId: userId,
                                        onTap: () =>
                                            Get.toNamed(AppRoutes.PROFILE),
                                      );
                                    } else {
                                      return CircleAvatar(
                                        radius: 24,
                                        backgroundColor: Colors.white,
                                        child: Icon(
                                          LucideIcons.circleUser,
                                          size: 32,
                                          color: Colors.grey[800],
                                        ),
                                      );
                                    }
                                  }),
                                  const SizedBox(width: 12),
                                  Obx(
                                    () => Text(
                                      l10n.welcomeUser(
                                        controller.username.value,
                                      ),
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          l10n.todaysSteps,
                                          style: const TextStyle(
                                            fontSize: 24,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Obx(
                                          () => Text(
                                            formatInt(
                                                controller.totalSteps.value),
                                            style: const TextStyle(
                                              fontSize: 35,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Text(
                                              l10n.canBeConvertedInto,
                                            ),
                                            const Text(' '),
                                            Obx(
                                              () => Text(
                                                '${formatWalkWingPoint(controller.claimablePointsToday.value)} '
                                                '${l10n.wwPoints}',
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Color(0xFF01DF71),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    LucideIcons.footprints200,
                                    size: 84,
                                    color: Color(0xFF01DF71),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    l10n.didYouReceivedYourPointsToday,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Obx(
                                    () => SubmitButton(
                                      icon: const Icon(LucideIcons.handCoins),
                                      title: l10n.claimYourPoints,
                                      enabled:
                                          controller.claimablePointsToday > 0,
                                      onPressed: () => _claimPoints(context),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        _RenderHealthPermissionRequest(
                          controller: controller,
                        ),
                        // Claim missed points
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            spacing: 16,
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: const BoxDecoration(
                                  color: Colors.black,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(16)),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 16,
                                  ),
                                  child: Row(
                                    spacing: 16,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          l10n.missedADayClaimPastPoints,
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),
                                      Obx(() {
                                        return SubmitButton(
                                          title: l10n.claimMissedPoints,
                                          fontSize: 14,
                                          enabled: controller
                                              .missedPointsController
                                              .hasClaimablePoints,
                                          onPressed: () =>
                                              _showMissedPointsDialog(
                                            context,
                                            controller.missedPointsController,
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              ),
                              // Stats Cards
                              GridView.count(
                                padding: EdgeInsets.zero,
                                crossAxisCount: 2,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 12,
                                childAspectRatio: 1.3,
                                children: [
                                  Obx(
                                    () => _StatCard(
                                      title: l10n.wwPoints,
                                      value: formatWalkWingPoint(
                                          controller.wwPoints.value),
                                      icon: LucideIcons.coins,
                                      color: const Color(0xFFDEDEDE),
                                      onTap: () {
                                        Get.toNamed(
                                          AppRoutes.HISTORY,
                                          arguments: 1, // WW points index
                                        );
                                      },
                                    ),
                                  ),
                                  Obx(
                                    () => _StatCard(
                                      title: l10n.dailyCarbonReduction,
                                      value: formatCarbonPoint(
                                          controller.carbonReduction.value),
                                      icon: LucideIcons.leaf,
                                      color: const Color(0xFFA4B9BE),
                                      onTap: () {
                                        Get.toNamed(
                                          AppRoutes.HISTORY,
                                          arguments:
                                              2, // Carbon reduction index
                                        );
                                      },
                                    ),
                                  ),
                                  Obx(
                                    () => _StatCard(
                                      title: l10n.carbonPointsWithSymbol,
                                      value: formatCarbonPoint(
                                          controller.carbonPoints.value),
                                      icon: LucideIcons.coins,
                                      color: const Color(0xFFDEDEDE),
                                      onTap: () {
                                        Get.toNamed(
                                          AppRoutes.HISTORY,
                                          arguments: 0, // Carbon points index
                                        );
                                      },
                                    ),
                                  ),
                                  Obx(
                                    () => _StatCard(
                                      title: l10n.caloriesBurnedToday,
                                      value: formatNumber(
                                          controller.calories.value,
                                          maxDecimal: 1),
                                      icon: LucideIcons.flame,
                                      color: const Color(0xFFDCF34D),
                                      onTap: () {
                                        Get.toNamed(
                                          AppRoutes.HISTORY,
                                          arguments: 3, // Calories burned index
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              // Total Points Earned
                              // Obx(
                              //   () => Container(
                              //     decoration: BoxDecoration(
                              //       color: const Color(0xFF1F292B),
                              //       borderRadius: BorderRadius.circular(16),
                              //     ),
                              //     padding: const EdgeInsets.all(16),
                              //     child: Column(
                              //       crossAxisAlignment:
                              //           CrossAxisAlignment.start,
                              //       children: [
                              //         const Text(
                              //           'Total Points Earned(Carbon Points + WW Points)',
                              //           style: TextStyle(
                              //             fontSize: 16,
                              //             color: Colors.white,
                              //           ),
                              //           overflow: TextOverflow.ellipsis,
                              //         ),
                              //         Row(
                              //           children: [
                              //             Expanded(
                              //               child: Text(
                              //                 (controller.carbonPoints.value +
                              //                         controller.wwPoints.value)
                              //                     .toStringAsFixed(2),
                              //                 style: const TextStyle(
                              //                   fontSize: 30,
                              //                   color: Color(0xFF01DF71),
                              //                 ),
                              //               ),
                              //             ),
                              //             const Icon(
                              //               LucideIcons.coins,
                              //               size: 40,
                              //               color: Color(0xFF01DF71),
                              //             ),
                              //           ],
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              // Highlight Challenges
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.highlightChallenges,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      color: Color(0xFF010516),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: double.infinity,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Center(
                                      child: Text(
                                        l10n.challengeName,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Color(0xFF010516),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              // Advertisement banners
                              Obx(() {
                                if (controller.bannersLoading.value) {
                                  return Container(
                                    width: double.infinity,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  );
                                }

                                return BannerCarousel(
                                  banners: controller.banners,
                                  height: 100,
                                  borderRadius: 4,
                                );
                              }),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Use the new global BottomNavBar
                const BottomNavBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 120),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            // Header at the top
            Padding(
              padding: const EdgeInsets.only(top: 12, left: 16, right: 16),
              child: Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Value and icon centered, but with top padding to avoid header
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 32, left: 16, right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      value,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Icon(icon, size: 44, color: Colors.black),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showMissedPointsDialog(
  BuildContext context,
  MissedPointsController controller,
) {
  controller.fetchMissedDays();
  showDialog(
    context: context,
    builder: (context) => MissedPointsDialog(controller: controller),
  );
}

class MissedPointsDialog extends StatelessWidget {
  const MissedPointsDialog({required this.controller, super.key});
  final MissedPointsController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Dialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Center(
                    child: Text(
                      l10n.dontMissOutClaimYourPoints,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                ...controller.missedDays.map((day) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Expanded(
                            child: _MissedDayStatus(day: day, l10n: l10n),
                          ),
                          if (day.claimed)
                            Center(
                              child: Icon(
                                LucideIcons.circleCheck,
                                color: Theme.of(context).colorScheme.primary,
                                size: 32,
                              ),
                            )
                          else
                            SubmitButton(
                              title: l10n.claim,
                              enabled: day.canClaim,
                              onPressed: () async {
                                await controller.claimDay(day);
                                await controller.fetchMissedDays();
                              },
                            ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
                SubmitButton(
                  title: l10n.backToHomepage,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _RenderHealthPermissionRequest extends StatefulWidget {
  const _RenderHealthPermissionRequest({super.key, required this.controller});
  final HomeController controller;

  @override
  State<_RenderHealthPermissionRequest> createState() =>
      _RenderHealthPermissionRequestState();
}

class _RenderHealthPermissionRequestState
    extends State<_RenderHealthPermissionRequest> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _reload();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) {
      _reload();
    }
  }

  Future<void> _reload() async {
    await widget.controller.checkHealthPermission();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = widget.controller;
    return Obx(
      () => controller.healthPermissionState.value ==
              HealthPermissionState.granted
          ? const SizedBox.shrink()
          : Padding(
              padding:
                  const EdgeInsetsGeometry.only(top: 16, left: 16, right: 16),
              child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Column(
                    spacing: 8,
                    children: [
                      Text(
                        l10n.healthPermissionRequired,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.red,
                        ),
                      ),
                      Text(l10n.healthPermissionDescription,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          )),
                      Text(l10n.enableHealthInstructions,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          )),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 48)),
                          onPressed: () => controller.requestHealthPermission(
                              controller.healthPermissionState.value),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 8,
                            children: [
                              if (controller.healthPermissionState.value ==
                                  HealthPermissionState.canRequest) ...[
                                const Icon(LucideIcons.lockOpen),
                                Text(l10n.enableHealthPermission),
                              ] else ...[
                                const Icon(LucideIcons.settings),
                                Text(l10n.openSettings),
                              ]
                            ],
                          )),
                    ],
                  )),
            ),
    );
  }
}

class _MissedDayStatus extends StatelessWidget {
  const _MissedDayStatus({required this.day, required this.l10n});
  final StepTransactions day;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat('EEEE, MMM d').format(day.date),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          '${l10n.stepWalked}: ${day.steps}',
          style: const TextStyle(fontSize: 12),
        ),
        _buildStatusText(context),
      ],
    );
  }

  Widget _buildStatusText(BuildContext context) {
    if (day.claimed) {
      return RichText(
        text: TextSpan(
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(text: '${l10n.claimed} '),
            TextSpan(
              text: '+${day.points}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: ' ${l10n.wwPoints} '),
          ],
        ),
      );
    } else if (day.canClaim) {
      return RichText(
        text: TextSpan(
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(text: '${l10n.willReceived} '),
            TextSpan(
              text: '+${day.points}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: ' ${l10n.wwPoint}'),
          ],
        ),
      );
    } else {
      return Text(
        l10n.cannotConvertToWwPoint,
        style: const TextStyle(color: Colors.red, fontSize: 12),
      );
    }
  }
}
