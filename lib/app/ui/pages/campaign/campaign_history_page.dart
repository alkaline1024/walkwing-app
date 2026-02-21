import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_time_label.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_type_label.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/l10n/l10n.dart';

class CampaignHistoryPage extends GetView<CampaignController> {
  const CampaignHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: "My Activities",
      child: Column(
        children: [
          Expanded(
            child: _RenderCampaignPage(),
          ),
          BottomNavBar(currentIndex: 1),
        ],
      ),
    );
  }
}

class _RenderCampaignPage extends GetView<CampaignController> {
  final selectedFilter = _CampaignHistoryFilter.activeUpcoming.obs;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Obx(
      () {
        final now = DateTime.now();
        final activeUpcomingCampaigns = controller.campaigns.where(
          (campaign) =>
              _getCampaignTimingStatus(campaign, now) !=
              _CampaignTimingStatus.expired,
        );
        final historyCampaigns = controller.campaigns.where(
          (campaign) =>
              _getCampaignTimingStatus(campaign, now) ==
              _CampaignTimingStatus.expired,
        );

        final filteredCampaigns =
            selectedFilter.value == _CampaignHistoryFilter.activeUpcoming
                ? activeUpcomingCampaigns.toList()
                : historyCampaigns.toList();

        return RefreshIndicator(
          onRefresh: () async {
            await controller.fetchCampaigns(
              province: controller.selectedProvince.value,
              type: controller.selectedCampaignType.value?.value,
            );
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
                          label:
                              'Active/Upcoming (${activeUpcomingCampaigns.length})',
                          isSelected: selectedFilter.value ==
                              _CampaignHistoryFilter.activeUpcoming,
                          onTap: () {
                            selectedFilter.value =
                                _CampaignHistoryFilter.activeUpcoming;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _HistoryFilterButton(
                          label: 'History (${historyCampaigns.length})',
                          isSelected: selectedFilter.value ==
                              _CampaignHistoryFilter.history,
                          onTap: () {
                            selectedFilter.value =
                                _CampaignHistoryFilter.history;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Campaign Grid: Loading
              if (controller.isLoadingCampaigns.value &&
                  controller.campaigns.isEmpty)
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
              // Campaign Grid: Error Message
              else if (controller.campaignsError.value != null)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        controller.campaignsError.value!,
                        style: TextStyle(
                          color: theme.colorScheme.error,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                )
              // Campaign Grid: No Campaigns Available
              else if (controller.campaigns.isEmpty)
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
              else if (filteredCampaigns.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        selectedFilter.value ==
                                _CampaignHistoryFilter.activeUpcoming
                            ? 'No active/upcoming campaigns'
                            : 'No campaign history',
                        style: TextStyle(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                )
              // Campaign Grid: Campaigns Loaded
              else
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final campaign = filteredCampaigns[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: _CampaignHistoryCard(campaign: campaign),
                        );
                      },
                      childCount: filteredCampaigns.length,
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

class _CampaignHistoryCard extends StatelessWidget {
  const _CampaignHistoryCard({
    required this.campaign,
  });

  final CampaignModel campaign;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timingStatus = _getCampaignTimingStatus(campaign, DateTime.now());
    final mock = _MockCampaignCardData.fromCampaign(campaign);
    final campaignDate =
        DateFormatter.formatShortDate(campaign.campaignStartedDate);
    final location = campaign.location.address ?? mock.locationFallback;
    final startButtonText = switch (timingStatus) {
      _CampaignTimingStatus.upcoming => 'Upcoming',
      _CampaignTimingStatus.expired => 'Expired',
      _CampaignTimingStatus.active => 'Start',
    };
    final isStartEnabled = timingStatus == _CampaignTimingStatus.active;

    return Material(
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Get.toNamed(
          AppRoutes.CAMPAIGN_DETAIL,
          arguments: campaign.id,
        ),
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
                    if (campaign.imageUrl.isNotEmpty)
                      Image.network(
                        campaign.imageUrl,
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
                    Positioned(
                      top: 12,
                      left: 12,
                      child: CampaignTypeLabel(type: campaign.campaignType),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: CampaignTimeLabel(
                        startedDate: campaign.campaignStartedDate,
                        endedDate: campaign.campaignEndedDate,
                      ),
                    ),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Text(
                        campaign.name,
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
                                  campaignDate,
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
                                  location,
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
                    ),
                    const SizedBox(height: 8),
                    // TODO: Add real ticket type when available from API
                    // Container(
                    //   height: 36,
                    //   padding: const EdgeInsets.symmetric(horizontal: 12),
                    //   decoration: BoxDecoration(
                    //     color: theme.colorScheme.surfaceBright,
                    //     borderRadius: BorderRadius.circular(10),
                    //   ),
                    //   child: Row(
                    //     children: [
                    //       Text(
                    //         'Ticket Type',
                    //         style: TextStyle(
                    //           color: theme.colorScheme.onSurfaceVariant,
                    //           fontSize: 14,
                    //         ),
                    //       ),
                    //       const Spacer(),
                    //       Text(
                    //         mock.ticketType,
                    //         style: TextStyle(
                    //           color: theme.colorScheme.onSurface,
                    //           fontSize: 16,
                    //           fontWeight: FontWeight.w700,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    if (mock.showProgress) ...[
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
                            '${mock.completedMissions}/${mock.totalMissions} Missions',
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
                          value: mock.progress,
                          backgroundColor: theme.colorScheme.surfaceBright,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: ElevatedButton.icon(
                              onPressed: isStartEnabled
                                  ? () => Get.toNamed(
                                        AppRoutes.CAMPAIGN_MISSIONS,
                                        arguments: campaign,
                                      )
                                  : null,
                              icon: Icon(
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
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 42,
                            child: FilledButton.icon(
                              onPressed: () => Get.toNamed(
                                AppRoutes.CAMPAIGN_HISTORY_TICKET,
                                arguments: {
                                  'campaign': campaign,
                                  'userCampaignTicketId':
                                      mock.userCampaignTicketId,
                                  'purchaseDate': campaign.campaignStartedDate,
                                },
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

enum _CampaignHistoryFilter {
  activeUpcoming,
  history,
}

enum _CampaignTimingStatus {
  upcoming,
  active,
  expired,
}

_CampaignTimingStatus _getCampaignTimingStatus(
  CampaignModel campaign,
  DateTime now,
) {
  final startedDate = campaign.campaignStartedDate;
  final endedDate = campaign.campaignEndedDate;

  if (now.isBefore(startedDate)) {
    return _CampaignTimingStatus.upcoming;
  }

  if (now.isAfter(endedDate)) {
    return _CampaignTimingStatus.expired;
  }

  return _CampaignTimingStatus.active;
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
