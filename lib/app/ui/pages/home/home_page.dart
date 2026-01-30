import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/theme/new_theme.dart';
import 'package:walkwing/app/ui/widgets/banner_carousel.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/button.dart';
import 'package:walkwing/app/ui/widgets/carousel.dart';
import 'package:walkwing/app/ui/widgets/hover_border_card.dart';
import 'package:walkwing/app/ui/widgets/hover_zoom_card.dart';
import 'package:walkwing/app/ui/widgets/users/user_avatar.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

const _dummyCampaigns = [
  (
    id: '1',
    title: 'Bangkok Temple Explorer',
    location: 'Bangkok Metropolitan',
    imageUrl:
        'https://images.unsplash.com/photo-1508009603885-50cf7c579365?auto=format&fit=crop&w=1000&q=80',
    type: 'Mission',
    price: 0,
  ),
  (
    id: '2',
    title: 'Chiang Mai Night Adventure',
    location: 'Chiang Mai Old City',
    imageUrl:
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?auto=format&fit=crop&w=1000&q=80',
    type: 'Trip',
    price: 599,
  ),
  (
    id: '3',
    title: 'Phuket Coastal Walk',
    location: 'Phuket Beach Areas',
    imageUrl:
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1000&q=80',
    type: 'City',
    price: 299,
  ),
];

const _dummyChallenges = [
  (
    id: '1',
    title: 'Bangkok Night Walk Challenge',
    dateRange: '10/01 - 24/01',
    imageUrl:
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?auto=format&fit=crop&w=1000&q=80',
  ),
  (
    id: '2',
    title: 'Chiang Mai Mountain Trek',
    dateRange: '01/02 - 14/02',
    imageUrl:
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1000&q=80',
  ),
  (
    id: '3',
    title: 'Phuket Beach Walk Marathon',
    dateRange: '01/03 - 10/03',
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1000&q=80',
  ),
  (
    id: '4',
    title: 'Ayutthaya Heritage Challenge',
    dateRange: '15/01 - 29/01',
    imageUrl:
        'https://images.unsplash.com/photo-1552465011-b4e21bf6e79a?auto=format&fit=crop&w=1000&q=80',
  ),
];

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const stepsGoal = 10000;

    return Theme(
      data: WalkWingTheme.darkTheme,
      child: Builder(
        builder: (context) {
          final colorScheme = Theme.of(context).colorScheme;
          return Scaffold(
            extendBodyBehindAppBar: true,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(70),
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                  child: AppBar(
                    backgroundColor: Colors.black.withOpacity(0.4),
                    scrolledUnderElevation: 0,
                    surfaceTintColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    titleSpacing: 0,
                    elevation: 0,
                    toolbarHeight: 70,
                    leading: Center(
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: IconButton(
                          icon: Icon(LucideIcons.menu,
                              size: 24, color: colorScheme.primary),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    leadingWidth: 76,
                    title: Obx(() {
                      final name = controller.username.value;
                      final userId = controller.currentUserId.value;
                      return Row(
                        children: [
                          if (userId != null)
                            UserAvatar(
                              userId: userId,
                              size: 44,
                              onTap: () => Get.toNamed(AppRoutes.PROFILE),
                            )
                          else
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: colorScheme.surfaceContainer,
                              child: Icon(
                                LucideIcons.circleUser,
                                size: 28,
                                color: colorScheme.primary,
                              ),
                            ),
                          const SizedBox(width: 12),
                          Text(
                            name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      );
                    }),
                    actions: [
                      // Ticket Button
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.CAMPAIGN_TICKETS),
                        child: Container(
                          width: 44,
                          height: 44,
                          margin: const EdgeInsets.only(right: 12),
                          clipBehavior: Clip.none,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.center,
                            children: [
                              Icon(LucideIcons.ticket,
                                  size: 22, color: colorScheme.primary),
                              Positioned(
                                top: -4,
                                right: -4,
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '3',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Notification Button
                      GestureDetector(
                        onTap: () =>
                            Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS),
                        child: Container(
                          width: 44,
                          height: 44,
                          margin: const EdgeInsets.only(right: 16),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(LucideIcons.bell,
                                  size: 22, color: colorScheme.primary),
                              Positioned(
                                top: 8,
                                right: 10,
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            backgroundColor: Colors.black,
            body: SafeArea(
              top: false,
              bottom: false,
              child: RefreshIndicator(
                onRefresh: controller.fetchAll,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: Column(
                          children: [
                            SizedBox(
                                height:
                                    MediaQuery.of(context).padding.top + 70),
                            // Today's Steps Card
                            Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainer,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                    color: colorScheme.surfaceContainer),
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Header
                                  Text(
                                    l10n.todaysSteps,
                                    style: const TextStyle(
                                        color: Colors.white54, fontSize: 14),
                                  ),
                                  const SizedBox(height: 8),

                                  // Steps Display
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Obx(
                                        () => Text(
                                          formatInt(
                                              controller.totalSteps.value),
                                          style: const TextStyle(
                                            fontSize: 36,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                            height: 1,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 6),
                                        child: Text(
                                          '/ ${formatInt(stepsGoal)}',
                                          style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white54),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),

                                  // Progress Bar
                                  Obx(() {
                                    final progress =
                                        (controller.totalSteps.value /
                                                stepsGoal)
                                            .clamp(0.0, 1.0);
                                    return ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: LinearProgressIndicator(
                                        value: progress,
                                        minHeight: 8,
                                        backgroundColor: Colors.white12,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                colorScheme.primary),
                                      ),
                                    );
                                  }),
                                  const SizedBox(height: 8),

                                  // Steps to Goal
                                  Obx(() {
                                    final remaining = (stepsGoal -
                                            controller.totalSteps.value)
                                        .clamp(0, stepsGoal);
                                    return Text(
                                      '${formatInt(remaining)} ${l10n.stepsToGoal}',
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.white54),
                                    );
                                  }),
                                  const SizedBox(height: 24),

                                  // Claim Section
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: colorScheme.secondary,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  l10n.availableToClaim,
                                                  style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.white54),
                                                ),
                                                const SizedBox(height: 4),
                                                Obx(
                                                  () => RichText(
                                                    text: TextSpan(
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              '${formatWalkWingPoint(controller.claimablePointsToday.value)} ',
                                                          style: TextStyle(
                                                            fontSize: 24,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: colorScheme
                                                                .primary,
                                                          ),
                                                        ),
                                                        TextSpan(
                                                          text: l10n.coins,
                                                          style: TextStyle(
                                                            fontSize: 24,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: colorScheme
                                                                .primary,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Container(
                                              height: 48,
                                              width: 48,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                    color: colorScheme.primary),
                                              ),
                                              padding: const EdgeInsets.all(8),
                                              child: Image.asset(
                                                'assets/images/walkwing_logo.png',
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        Row(
                                          children: [
                                            Expanded(
                                              flex: 3,
                                              child: SizedBox(
                                                height: 48,
                                                child: ElevatedButton(
                                                  onPressed: () => _claimPoints(
                                                      context, l10n),
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        colorScheme.primary,
                                                    foregroundColor:
                                                        Colors.black,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                  ),
                                                  child: Text(
                                                    l10n.claim,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              flex: 2,
                                              child: SizedBox(
                                                height: 48,
                                                child: OutlinedButton.icon(
                                                  onPressed: () =>
                                                      _showMissedPointsDialog(
                                                    context,
                                                    controller
                                                        .missedPointsController,
                                                  ),
                                                  icon: const Icon(
                                                      LucideIcons.history,
                                                      size: 18),
                                                  label: Text(
                                                      l10n.claimMissedPoints),
                                                  style:
                                                      OutlinedButton.styleFrom(
                                                    foregroundColor:
                                                        Colors.white,
                                                    side: const BorderSide(
                                                        color: Colors.white24),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 24),

                                  // Stats Grid
                                  Obx(
                                    () => Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        _StatItem(
                                          label: l10n.wwCoins,
                                          value: formatWalkWingPoint(
                                              controller.wwPoints.value),
                                          onTap: () => Get.toNamed(
                                            AppRoutes.HISTORY,
                                            arguments: 1, // WW points index
                                          ),
                                        ),
                                        _StatItem(
                                          label: l10n.ccCoins,
                                          value: formatCarbonPoint(
                                              controller.carbonPoints.value),
                                          onTap: () => Get.toNamed(
                                            AppRoutes.HISTORY,
                                            arguments: 0, // Carbon points index
                                          ),
                                        ),
                                        _StatItem(
                                          label: l10n.caloriesLabel,
                                          value: formatNumber(
                                              controller.calories.value,
                                              maxDecimal: 0),
                                          onTap: () => Get.toNamed(
                                            AppRoutes.HISTORY,
                                            arguments: 3, // Calories index
                                          ),
                                        ),
                                        _StatItem(
                                          label: l10n.co2eLabel,
                                          value: formatCarbonPoint(
                                              controller.carbonReduction.value),
                                          onTap: () => Get.toNamed(
                                            AppRoutes.HISTORY,
                                            arguments: 2, // Carbon reduction index
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Campaigns Section
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(LucideIcons.compass,
                                              color: colorScheme.primary,
                                              size: 24),
                                          const SizedBox(width: 8),
                                          Text(
                                            l10n.campaignsHighlights,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        onTap: () =>
                                            Get.toNamed(AppRoutes.CAMPAIGN),
                                        child: Row(
                                          children: [
                                            Text(
                                              l10n.seeAll,
                                              style: TextStyle(
                                                color: colorScheme.primary,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Icon(LucideIcons.chevronRight,
                                                size: 16,
                                                color: colorScheme.primary),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                AutoCarousel(
                                  height: 160,
                                  items: _dummyCampaigns.map((c) {
                                    final badgeColor = switch (c.type) {
                                      'Mission' => colorScheme.primary,
                                      'Trip' => const Color(0xFFA855F7),
                                      'City' => const Color(0xFF3B82F6),
                                      _ => colorScheme.primary,
                                    };
                                    return HoverZoomCard(
                                      onTap: () {},
                                      imageUrl: c.imageUrl,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Container(
                                            decoration: const BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.bottomCenter,
                                                end: Alignment.topCenter,
                                                colors: [
                                                  Colors.black87,
                                                  Colors.transparent,
                                                ],
                                                stops: [0.0, 0.6],
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 12,
                                            right: 12,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 6,
                                              ),
                                              decoration: BoxDecoration(
                                                color: badgeColor,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                c.type,
                                                style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: 12,
                                            bottom: 12,
                                            right: 12,
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        c.title,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 10,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                            LucideIcons.mapPin,
                                                            color:
                                                                Colors.white70,
                                                            size: 14,
                                                          ),
                                                          const SizedBox(
                                                              width: 4),
                                                          Text(
                                                            c.location,
                                                            style:
                                                                const TextStyle(
                                                              color: Colors
                                                                  .white70,
                                                              fontSize: 10,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 6,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: colorScheme.primary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                  ),
                                                  child: Text(
                                                    c.price == 0
                                                        ? 'FREE'
                                                        : '฿${c.price}',
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                  showIndicator: true,
                                  infiniteScroll: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 48),

                            // Banner Carousel
                            Obx(() {
                              if (controller.bannersLoading.value) {
                                return const SizedBox(
                                  height: 140,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                );
                              }

                              if (controller.banners.isEmpty) {
                                return const SizedBox.shrink();
                              }

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: BannerCarousel(
                                  banners: controller.banners,
                                  height: 140,
                                  borderRadius: 20,
                                ),
                              );
                            }),
                            const SizedBox(height: 24),

                            // Challenges Section
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(LucideIcons.trophy,
                                              color: colorScheme.primary,
                                              size: 24),
                                          const SizedBox(width: 8),
                                          Text(
                                            l10n.challengesHighlights,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        onTap: () =>
                                            Get.toNamed(AppRoutes.CHALLENGE),
                                        child: Row(
                                          children: [
                                            Text(
                                              l10n.seeAll,
                                              style: TextStyle(
                                                color: colorScheme.primary,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Icon(LucideIcons.chevronRight,
                                                size: 16,
                                                color: colorScheme.primary),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                GridView.builder(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 0.75,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                  ),
                                  itemCount: _dummyChallenges.length,
                                  itemBuilder: (context, index) {
                                    final c = _dummyChallenges[index];
                                    return HoverBorderCard(
                                      onTap: () {
                                        // Get.toNamed(AppRoutes.CHALLENGE_DETAIL, arguments: c.id);
                                      },
                                      borderColor: colorScheme.primary,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: colorScheme.surfaceContainer,
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              flex: 3,
                                              child: ClipRRect(
                                                borderRadius: const BorderRadius
                                                    .vertical(
                                                    top: Radius.circular(16)),
                                                child: Image.network(
                                                  c.imageUrl,
                                                  width: double.infinity,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        c.title,
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 14,
                                                        ),
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                            LucideIcons
                                                                .calendar,
                                                            size: 12,
                                                            color: Colors.grey),
                                                        const SizedBox(
                                                            width: 4),
                                                        Text(
                                                          c.dateRange,
                                                          style:
                                                              const TextStyle(
                                                                  color: Colors
                                                                      .grey,
                                                                  fontSize: 10),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                            LucideIcons
                                                                .userPlus,
                                                            size: 12,
                                                            color: Colors.grey),
                                                        const SizedBox(
                                                            width: 4),
                                                        Text(
                                                          l10n.joinNow,
                                                          style:
                                                              const TextStyle(
                                                                  color: Colors
                                                                      .grey,
                                                                  fontSize: 10),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                    const BottomNavBar(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Claim Points
  Future<void> _claimPoints(BuildContext context, AppLocalizations l10n) async {
    unawaited(
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      ),
    );

    final result = await controller.claimTodayPoints();
    logger.t(result);

    if (!context.mounted) return;
    Get.back();

    if (result is Ok<int>) {
      await Get.defaultDialog(
        title: l10n.pointsClaimed,
        barrierDismissible: false,
        backgroundColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.all(16),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.congratulations, style: const TextStyle(fontSize: 16)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.youveReceived, style: const TextStyle(fontSize: 16)),
                const Text(' '),
                Text(
                  '${formatWalkWingPoint(result.value)} ${l10n.wwPoints}',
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.error.toString()),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}

/// Clickable stat item widget for the stats grid
class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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
