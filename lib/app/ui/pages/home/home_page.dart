import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/home_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/theme/theme.dart';
import 'package:walkwing/app/ui/widgets/banner_carousel.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/carousel.dart';
import 'package:walkwing/app/ui/widgets/hover_border_card.dart';
import 'package:walkwing/app/ui/widgets/hover_zoom_card.dart';
import 'package:walkwing/app/ui/widgets/menu_modal.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/ui/widgets/users/user_avatar.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/l10n.dart';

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
                          onPressed: () => showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.transparent,
                            isScrollControlled: true,
                            builder: (_) => const MenuModal(),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    leadingWidth: 76,
                    title: Obx(() {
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
                        ],
                      );
                    }),
                    actions: [
                      // Ticket Button
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.MY_ACTIVITIES);
                        },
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
                      // Backpack Button
                      GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.BACKPACK);
                        },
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
                          child: Icon(LucideIcons.backpack,
                              size: 22, color: colorScheme.primary),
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
            body: SafeArea(
              top: false,
              bottom: false,
              child: Column(
                children: [
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: controller.fetchAll,
                      edgeOffset: MediaQuery.of(context).padding.top + 70,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(
                            parent: ClampingScrollPhysics()),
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
                                              padding: const EdgeInsets.all(8),
                                              child: Image.asset(
                                                'assets/images/ww_coin.png',
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        Column(
                                          children: [
                                            Obx(
                                              () => Visibility(
                                                visible: controller
                                                        .claimablePointsToday
                                                        .value >
                                                    0,
                                                child: Column(
                                                  children: [
                                                    SizedBox(
                                                      height: 45,
                                                      width: double.infinity,
                                                      child: SubmitButton(
                                                        title: l10n.claim,
                                                        onPressed: () =>
                                                            _claimPoints(
                                                                context, l10n),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 12),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 40,
                                              width: double.infinity,
                                              child: OutlineButton(
                                                title: l10n.claimMissed,
                                                fontSize: 12,
                                                onPressed: () => Get.toNamed(
                                                    AppRoutes.COIN_HISTORY),
                                                icon: const Icon(
                                                    LucideIcons.history,
                                                    size: 18),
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
                                    () => Column(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: _StatItem(
                                                label: l10n.totalWalkWingCoins,
                                                value: formatNumberCompact(
                                                    controller.wwPoints.value),
                                                unit: 'ww',
                                                onTap: () => Get.toNamed(
                                                  AppRoutes.HISTORY,
                                                  arguments: 1, // WW points index
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: _StatItem(
                                                label: l10n.totalCarbonCoins,
                                                value: formatNumberCompact(
                                                    controller.carbonPoints.value),
                                                unit: 'cc',
                                                onTap: () => Get.toNamed(
                                                  AppRoutes.HISTORY,
                                                  arguments: 0, // Carbon points index
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 24),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: _StatItem(
                                                label: l10n.todayCaloriesBurned,
                                                value: formatNumberCompact(
                                                    controller.calories.value),
                                                unit: 'kcal',
                                                onTap: () => Get.toNamed(
                                                  AppRoutes.HISTORY,
                                                  arguments: 3, // Calories index
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: _StatItem(
                                                label: l10n.todayCarbonReduction,
                                                value: formatNumberCompact(
                                                    controller.carbonReduction.value),
                                                unit: 'g (est.)',
                                                onTap: () => Get.toNamed(
                                                  AppRoutes.HISTORY,
                                                  arguments:
                                                      2, // Carbon reduction index
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Campaigns Section
                            Obx(() {
                              if (controller.highlightsLoading.value) {
                                return const SizedBox(
                                  height: 200,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                );
                              }

                              if (controller.campaignHighlights.isEmpty) {
                                return const SizedBox.shrink();
                              }

                              return Column(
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
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: AutoCarousel(
                                      height: 160,
                                      itemPadding: EdgeInsets.zero,
                                      items: controller.campaignHighlights
                                          .map((h) {
                                        final campaign =
                                            CampaignPublicViewWithMeta.fromJson(
                                          Map<String, dynamic>.from(
                                              h.campaign as Map),
                                        );

                                        // Localize Name & Address
                                        final locale =
                                            Localizations.localeOf(context)
                                                .languageCode;
                                        final nameMap = campaign.name as Map;
                                        final campaignName =
                                            nameMap[locale]?.toString() ??
                                                nameMap['en']?.toString() ??
                                                h.name;

                                        final addrMap =
                                            campaign.location.address as Map;
                                        final campaignAddress =
                                            addrMap[locale]?.toString() ??
                                                addrMap['en']?.toString();

                                        return HoverZoomCard(
                                          onTap: () =>
                                              _navigateToCampaignHighlight(h),
                                          imageUrl:
                                              ApiUrlHelper.getHighlightImageUrl(
                                                  h.id),
                                          child: Stack(
                                            fit: StackFit.expand,
                                            children: [
                                              Container(
                                                decoration: const BoxDecoration(
                                                  gradient: LinearGradient(
                                                    begin:
                                                        Alignment.bottomCenter,
                                                    end: Alignment.topCenter,
                                                    colors: [
                                                      Colors.black87,
                                                      Colors.transparent,
                                                    ],
                                                    stops: [0.0, 0.6],
                                                  ),
                                                ),
                                              ),

                                              // Type Badge
                                              Positioned(
                                                top: 12,
                                                right: 12,
                                                child: Builder(
                                                  builder: (context) {
                                                    Color badgeColor;
                                                    switch (
                                                        campaign.campaignType) {
                                                      case CampaignPublicViewWithMetaCampaignType
                                                            .tripWalk:
                                                        badgeColor =
                                                            const Color(
                                                                0xFFA855F7);
                                                        break;
                                                      case CampaignPublicViewWithMetaCampaignType
                                                            .cityWalk:
                                                        badgeColor = colorScheme
                                                            .surfaceTint;
                                                        break;
                                                      case CampaignPublicViewWithMetaCampaignType
                                                            .missionWalk:
                                                      default:
                                                        badgeColor =
                                                            colorScheme.primary;
                                                        break;
                                                    }

                                                    return Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                        horizontal: 12,
                                                        vertical: 4,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: badgeColor,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16),
                                                      ),
                                                      child: Text(
                                                        campaign.campaignType
                                                                .value
                                                                ?.split('_')
                                                                .first
                                                                .capitalizeFirst ??
                                                            'Trip',
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),

                                              // Price Badge
                                              Positioned(
                                                bottom: 12,
                                                right: 12,
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 4,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: colorScheme.primary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: Text(
                                                    campaign.startingPrice ==
                                                                null ||
                                                            campaign.startingPrice ==
                                                                0
                                                        ? 'Free'
                                                        : '฿${formatInt(campaign.startingPrice!)}',
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              Positioned(
                                                left: 12,
                                                bottom: 12,
                                                right:
                                                    88, // Avoid overlapping with price
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      campaignName,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    if (campaignAddress != null)
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                            LucideIcons.mapPin,
                                                            color: Colors.white,
                                                            size: 14,
                                                          ),
                                                          const SizedBox(
                                                              width: 4),
                                                          Expanded(
                                                            child: Text(
                                                              campaignAddress,
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style:
                                                                  const TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    else
                                                      Text(
                                                        DateFormatter
                                                            .formatDateRange(
                                                                h.startedDate,
                                                                h.endedDate),
                                                        style: const TextStyle(
                                                          color: Colors.white70,
                                                          fontSize: 10,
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
                                  ),
                                ],
                              );
                            }),
                            const SizedBox(height: 34),

                            // Banner Carousel
                            Obx(() {
                              if (controller.bannersLoading.value) {
                                return const SizedBox(
                                  height: 130,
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
                                  height: 130,
                                  borderRadius: 20,
                                ),
                              );
                            }),
                            const SizedBox(height: 34),

                            // Challenges Section
                            Obx(() {
                              if (controller.highlightsLoading.value) {
                                return const SizedBox(
                                  height: 200,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                );
                              }

                              if (controller.challengeHighlights.isEmpty) {
                                return const SizedBox.shrink();
                              }

                              return Column(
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
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.75,
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 12,
                                    ),
                                    itemCount:
                                        controller.challengeHighlights.length,
                                    itemBuilder: (context, index) {
                                      final h =
                                          controller.challengeHighlights[index];
                                      return HoverBorderCard(
                                        onTap: () =>
                                            _navigateToChallengeHighlight(h),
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
                                                  borderRadius:
                                                      const BorderRadius
                                                          .vertical(
                                                          top: Radius.circular(
                                                              16)),
                                                  child: Image.network(
                                                    ApiUrlHelper
                                                        .getHighlightImageUrl(
                                                            h.id),
                                                    width: double.infinity,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Container(
                                                        color:
                                                            colorScheme.surface,
                                                        child: Icon(
                                                          LucideIcons.image,
                                                          color: Colors.white24,
                                                          size: 48,
                                                        ),
                                                      );
                                                    },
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
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          h.name,
                                                          style:
                                                              const TextStyle(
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
                                                              color:
                                                                  Colors.grey),
                                                          const SizedBox(
                                                              width: 4),
                                                          Text(
                                                            DateFormatter
                                                                .formatDateRange(
                                                                    h.startedDate,
                                                                    h.endedDate),
                                                            style:
                                                                const TextStyle(
                                                                    color: Colors
                                                                        .grey,
                                                                    fontSize:
                                                                        10),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                              LucideIcons
                                                                  .userPlus,
                                                              size: 12,
                                                              color:
                                                                  Colors.grey),
                                                          const SizedBox(
                                                              width: 4),
                                                          Text(
                                                            l10n.joinNow,
                                                            style:
                                                                const TextStyle(
                                                                    color: Colors
                                                                        .grey,
                                                                    fontSize:
                                                                        10),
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
                              );
                            }),
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const BottomNavBar(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // Claim Points
  Future<void> _claimPoints(BuildContext context, AppLocalizations l10n) async {
    // Show full screen loading
    unawaited(
      Get.dialog(
        const PopScope(
          canPop: false,
          child: Center(child: CircularProgressIndicator()),
        ),
        barrierDismissible: false,
      ),
    );

    Result<int> result;
    try {
      result = await controller.claimTodayPoints();
      logger.t(result);
    } catch (e) {
      logger.e('Error claiming points: $e');
      result = Result.error(Exception(e.toString()));
    } finally {
      if (Get.isDialogOpen == true) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }

    if (!context.mounted) return;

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
                  '${formatWalkWingPoint(result.value)} ${l10n.wwCoins}',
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
          title: l10n.close,
          onPressed: () => Get.back(),
        ),
      );
    } else if (result is Error<int>) {
      await Get.defaultDialog(
        title: l10n.error,
        barrierDismissible: false,
        backgroundColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.all(16),
        content: Text(
          result.error.toString().replaceFirst('Exception: ', ''),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16),
        ),
        confirm: SubmitButton(
          title: l10n.close,
          onPressed: () => Get.back(),
        ),
      );
    }
  }

  void _navigateToChallengeHighlight(HighlightPublicView highlight) {
    if (highlight.challenge == null) {
      Get.toNamed(AppRoutes.CHALLENGE);
      return;
    }

    try {
      final challengeData = highlight.challenge as Map<String, dynamic>;
      final challengeId = challengeData['id'] as String?;
      if (challengeId != null) {
        Get.toNamed(
          AppRoutes.CHALLENGE_DETAIL,
          arguments: {
            'challengeId': challengeId,
            'isNavigatedFromChallengeListPage': false,
            'isClaimRewardsAndViewResultsClicked': false,
          },
        );
      } else {
        Get.toNamed(AppRoutes.CHALLENGE);
      }
    } catch (e) {
      logger.e('Error navigating to challenge from highlight', error: e);
      Get.toNamed(AppRoutes.CHALLENGE);
    }
  }

  void _navigateToCampaignHighlight(HighlightPublicView highlight) {
    if (highlight.campaign == null) {
      Get.toNamed(AppRoutes.CAMPAIGN);
      return;
    }
    Get.toNamed(AppRoutes.CAMPAIGN_DETAIL, arguments: highlight.campaign['id']);
  }
}

/// Clickable stat item widget for the stats grid
class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    this.unit,
    required this.onTap,
  });

  final String label;
  final String value;
  final String? unit;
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
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 4),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    unit!,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
