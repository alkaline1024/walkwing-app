import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/my_activity_controller.dart';
import 'package:walkwing/app/data/models/activity_model.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_time_label.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_type_label.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/l10n.dart';

class MyActivityPage extends GetView<MyActivityController> {
  const MyActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: "My Activities",
      child: Column(
        children: [
          Expanded(
            child: _RenderMyActiviyPage(),
          ),
          BottomNavBar(currentIndex: 1),
        ],
      ),
    );
  }
}

class _RenderMyActiviyPage extends GetView<MyActivityController> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Obx(
      () {
        final now = DateTime.now();
        final activities = controller.activities;

        final filteredActivities = controller.activeTab.value ==
                ActivityTab.activeUpcoming
            ? activities
                .where((activity) => activity.status != ActivityStatus.ended)
                .toList()
            : activities
                .where((activity) => activity.status == ActivityStatus.ended)
                .toList();

        final totalActiveUpcoming = activities
            .where((activity) => activity.status != ActivityStatus.ended)
            .length;

        final totalHistory = activities
            .where((activity) => activity.status == ActivityStatus.ended)
            .length;

        return RefreshIndicator(
          onRefresh: () async {
            await controller.fetchMyActivities();
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: _HistoryFilterButton(
                          label: 'Active/Upcoming (${totalActiveUpcoming})',
                          isSelected: controller.activeTab.value ==
                              ActivityTab.activeUpcoming,
                          onTap: () {
                            controller.activeTab.value =
                                ActivityTab.activeUpcoming;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _HistoryFilterButton(
                          label: 'History (${totalHistory})',
                          isSelected:
                              controller.activeTab.value == ActivityTab.history,
                          onTap: () {
                            controller.activeTab.value = ActivityTab.history;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Campaign Grid: Loading
              if (controller.isLoadingActivities.value &&
                  controller.activities.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(64),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          color: isDark
                              ? theme.colorScheme.onSurface
                              : theme.colorScheme.primary,
                        ),
                      ],
                    ),
                  ),
                )
              // Activity Grid: Error Message
              else if (controller.activitiesError.value != null)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        controller.activitiesError.value!,
                        style: TextStyle(
                          color: theme.colorScheme.error,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                )
              // Activity Grid: No Activities Available
              else if (controller.activities.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        l10n.noCampaignsAvailable,
                        style: TextStyle(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                )
              else if (filteredActivities.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        controller.activeTab.value == ActivityTab.activeUpcoming
                            ? 'No active/upcoming activities'
                            : 'No activity history',
                        style: TextStyle(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                )
              // Activity Grid: Activities Loaded
              else
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final activity = filteredActivities[index];
                        return Obx(
                          () => Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            child: _ActivityHistoryCard(
                              activity: activity,
                              onCardTap: () =>
                                  controller.goToActivityDetails(activity),
                              onStart: () => controller.handleStart(activity),
                              loadingStart:
                                  controller.loadingStartActivityId.value ==
                                      activity.id,
                            ),
                          ),
                        );
                      },
                      childCount: filteredActivities.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ActivityHistoryCard extends StatelessWidget {
  const _ActivityHistoryCard({
    required this.activity,
    this.onStart,
    this.onCardTap,
    this.loadingStart = false,
  });

  final ActivityModel activity;
  final VoidCallback? onStart;
  final VoidCallback? onCardTap;
  final bool loadingStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final activityDate = DateFormatter.formatShortDate(activity.startedDate);
    final location = activity.location.address;

    final startButtonText = switch (activity.status) {
      ActivityStatus.upcoming => 'Upcoming',
      ActivityStatus.ended => 'Expired',
      ActivityStatus.ongoing => 'Start',
      _ => 'View',
    };

    final isStartEnabled = activity.status == ActivityStatus.ongoing;

    final imageUrl = switch (activity.type) {
      ActivityType.campaign => ApiUrlHelper.getCampaignImageUrl(activity.id),
      ActivityType.challenge => ApiUrlHelper.getChallengeImageUrl(activity.id),
      _ => null,
    };

    return Material(
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onCardTap,
        child: Ink(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 170,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (imageUrl != null)
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _CardImageFallback(),
                      )
                    else
                      _CardImageFallback(),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.75),
                          ],
                        ),
                      ),
                    ),
                    if (activity.campaignType != null)
                      Positioned(
                        top: 12,
                        left: 12,
                        child: CampaignTypeLabel(type: activity.campaignType!),
                      ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: CampaignTimeLabel(
                        startedDate: activity.startedDate,
                        endedDate: activity.endedDate,
                      ),
                    ),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Text(
                        activity.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                LucideIcons.calendar,
                                size: 16,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  DateFormatter.formatDateWithTime(
                                      activity.startedDate),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (activity.location.address != null &&
                            activity.location.address!.isNotEmpty) ...[
                          const SizedBox(width: 8),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Icon(
                                  LucideIcons.mapPin,
                                  size: 16,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    activity.location.address!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                      color: theme.colorScheme.onSurfaceVariant,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (activity.campaignTicketTag != null)
                      Container(
                        height: 36,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceBright,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Text(
                              'Ticket Type',
                              style: TextStyle(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 14,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              activity.campaignTicketTag.toString()!,
                              style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (activity.progress != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            'Progress',
                            style: TextStyle(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${activity.progress!.completedSteps}/${activity.progress!.totalSteps} Missions',
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          minHeight: 8,
                          value: activity.progress!.progressPercentage / 100,
                          backgroundColor: theme.colorScheme.surfaceBright,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      spacing: 8,
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: ElevatedButton.icon(
                              onPressed: isStartEnabled &&
                                      onStart != null &&
                                      !loadingStart
                                  ? () => onStart!()
                                  : null,
                              icon: loadingStart
                                  ? Container(
                                      width: 16,
                                      height: 16,
                                      child: const CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ))
                                  : Icon(
                                      isStartEnabled
                                          ? LucideIcons.play
                                          : LucideIcons.clock3,
                                      size: 16,
                                    ),
                              label: Text(
                                startButtonText,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.colorScheme.primary,
                                foregroundColor: theme.colorScheme.onPrimary,
                                disabledBackgroundColor:
                                    theme.colorScheme.surfaceContainerHighest,
                                disabledForegroundColor:
                                    theme.colorScheme.onSurfaceVariant,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (activity.campaignMeta != null &&
                            activity.campaignMeta!.userCampaignTicketId != null)
                          Expanded(
                            child: SizedBox(
                              height: 42,
                              child: FilledButton.icon(
                                onPressed: () => Get.toNamed(
                                  AppRoutes.USER_CAMPAIGN_TICKET,
                                  arguments: activity
                                      .campaignMeta!.userCampaignTicketId,
                                ),
                                icon: const Icon(LucideIcons.ticket, size: 16),
                                label: const Text(
                                  'View Ticket',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor:
                                      theme.colorScheme.surfaceBright,
                                  foregroundColor: theme.colorScheme.onSurface,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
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
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryFilterButton extends StatelessWidget {
  const _HistoryFilterButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Ink(
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: isSelected
                ? theme.colorScheme.primary
                : theme.colorScheme.surfaceContainerHighest,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CardImageFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        LucideIcons.image,
        color: theme.colorScheme.onSurfaceVariant,
        size: 32,
      ),
    );
  }
}

class _MockCampaignCardData {
  const _MockCampaignCardData({
    required this.showProgress,
    required this.completedMissions,
    required this.totalMissions,
    required this.ticketType,
    required this.userCampaignTicketId,
    required this.statusLabel,
    required this.statusColor,
    required this.locationFallback,
  });

  final bool showProgress;
  final int completedMissions;
  final int totalMissions;
  final String ticketType;
  final String userCampaignTicketId;
  final String statusLabel;
  final Color statusColor;
  final String locationFallback;

  double get progress => completedMissions / totalMissions;

  factory _MockCampaignCardData.fromCampaign(CampaignModel campaign) {
    final seed = campaign.id.hashCode.abs();
    final isProgressCard = seed % 2 == 0;

    return _MockCampaignCardData(
      showProgress: isProgressCard,
      completedMissions: (seed % 3) + 1,
      totalMissions: 3,
      ticketType: (seed % 3 == 0) ? 'Premium' : 'Regular',
      userCampaignTicketId: 'mock-uct-${campaign.id}',
      statusLabel: isProgressCard ? 'In Progress' : 'Paid',
      statusColor:
          isProgressCard ? const Color(0xFF60A5FA) : const Color(0xFF22C55E),
      locationFallback: 'Bangkok Metropolitan',
    );
  }
}
