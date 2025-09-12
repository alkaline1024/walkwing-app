import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/banner_carousel.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/button.dart';
import 'package:walkwing/app/ui/widgets/user_avatar.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  Future<void> _claimPoints(BuildContext context) async {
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
        title: 'Points Claimed!',
        barrierDismissible: false,
        backgroundColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.all(16),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Congratulations!!',
              style: TextStyle(fontSize: 16),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "You've received ",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  '$points WW Points',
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
          title: 'Back to Homepage',
          onPressed: () => Get.back(closeOverlays: true),
        ),
      );
    } else if (result is Error<int>) {
      Get.snackbar(
        'Claim Failed',
        result.error.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Theme.of(context).colorScheme.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return MainLayout(
      title: 'Home',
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
                                          Icons.account_circle,
                                          size: 32,
                                          color: Colors.grey[800],
                                        ),
                                      );
                                    }
                                  }),
                                  const SizedBox(width: 12),
                                  Obx(
                                    () => Text(
                                      'Welcome, ${controller.username}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => Get.toNamed(AppRoutes.OTP),
                                    child: const Text('OTP'),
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
                                        const Text(
                                          "Today's Steps",
                                          style: TextStyle(
                                            fontSize: 24,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Obx(
                                          () => Text(
                                            controller.totalSteps.value
                                                .toString(),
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
                                            const Text(
                                              'Can be converted into ',
                                            ),
                                            Obx(
                                              () => Text(
                                                '${controller.claimablePointsToday}'
                                                'WW Points (\u0024WW)',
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
                                    Icons.directions_walk,
                                    size: 72,
                                    color: Color(0xFF01DF71),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Did you received your points today?',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Obx(
                                    () => SubmitButton(
                                      icon: const Icon(Icons.waving_hand_sharp),
                                      title: 'Claim your points',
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
                                      const Expanded(
                                        child: Text(
                                          'Missed a day? Claim past points',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                      Obx(() {
                                        return SubmitButton(
                                          title: 'Claim Missed Points',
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
                                      title: r'WW Points ($WW)',
                                      value:
                                          controller.wwPoints.value.toString(),
                                      icon: Icons.monetization_on,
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
                                      title: 'Daily Carbon Reduction (g)',
                                      value: controller.carbonReduction.value
                                          .toStringAsFixed(1),
                                      icon: Icons.eco,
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
                                      title: 'Carbon Points (\u0024CC)',
                                      value: controller.carbonPoints.value
                                          .toStringAsFixed(1),
                                      icon: Icons.monetization_on,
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
                                      title: 'Calories Burned Today (Cal)',
                                      value: controller.calories.value
                                          .toStringAsFixed(1),
                                      icon: Icons.local_fire_department,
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
                              //               Icons.monetization_on,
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
                                  const Text(
                                    'Highlight Challenges',
                                    style: TextStyle(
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
                                    child: const Center(
                                      child: Text(
                                        'Challenge Name',
                                        style: TextStyle(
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
                const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Center(
                    child: Text(
                      "Don't miss out! Claim your points,\nfor the last 3 days.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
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
                            child: _MissedDayStatus(day: day),
                          ),
                          if (day.claimed)
                            Center(
                              child: Icon(
                                Icons.check_circle,
                                color: Theme.of(context).colorScheme.primary,
                                size: 32,
                              ),
                            )
                          else
                            SubmitButton(
                              title: 'Claim',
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
                  title: 'Back to Homepage',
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

class _MissedDayStatus extends StatelessWidget {
  const _MissedDayStatus({required this.day});
  final StepTransactions day;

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
          'Step Walked: ${day.steps}',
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
            const TextSpan(text: 'Claimed '),
            TextSpan(
              text: '+${day.points}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(text: ' WW Points '),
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
            const TextSpan(text: 'Will received '),
            TextSpan(
              text: '+${day.points}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const TextSpan(text: ' WW Point'),
          ],
        ),
      );
    } else {
      return const Text(
        'Cannot convert to WW Point',
        style: TextStyle(color: Colors.red, fontSize: 12),
      );
    }
  }
}
