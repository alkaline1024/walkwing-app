import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_type_label.dart';
import 'package:walkwing/app/ui/widgets/carousel.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/l10n.dart';

enum ActivityType { mission, trip, city }

class CampaignPage extends GetView<CampaignController> {
  const CampaignPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.campaigns,
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await controller.fetchCampaigns();
                },
                child: _RenderCampaignPage(),
              ),
            ),
            BottomNavBar(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}

class _RenderCampaignPage extends GetView<CampaignController> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    // TODO: Get provinces from JSON
    final provinces = <String>[
      'กรุงเทพมหานคร',
      'เชียงใหม่',
    ];
    return SingleChildScrollView(
      child: Obx(
        () {
          final isLoading = controller.isLoadingCampaigns.value;
          if (isLoading) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: CircularProgressIndicator(
                  color: isDark
                      ? theme.colorScheme.onSurface
                      : theme.colorScheme.primary,
                ),
              ),
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (controller.highlights.isNotEmpty) ...[
                /// Campaign Highlights
                _RenderCampaignHighlights(highlights: controller.highlights),
              ],

              /// Tabs
              _RenderCampaignTypeSelector(),

              // Province Selector
              _RenderProvinceSelector(
                provinces: provinces,
                selectedProvince: controller.selectedProvince.value,
                onSelectProvince: (province) =>
                    controller.onSelectProvince(province),
              ),

              // Campaign Grid
              _RenderCampaignGrid(campaigns: controller.campaigns),
            ],
          );
        },
      ),
    );
  }
}

class _RenderCampaignHighlights extends StatelessWidget {
  const _RenderCampaignHighlights({required this.highlights});

  final List<HighlightPublicView> highlights;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            spacing: 4,
            children: [
              Icon(
                Icons.star_rounded,
                color: theme.colorScheme.primary,
                size: 32,
              ),
              Text(l10n.highlights,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  )),
            ],
          ),
        ),
        AutoCarousel(
          items: highlights
              .map((highlight) => _HighlightCard(highlight: highlight))
              .toList(),
        )
      ],
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({super.key, this.onTap, required this.highlight});

  final Function? onTap;
  final HighlightPublicView highlight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              ApiUrlHelper.getHighlightImageUrl(highlight.id),
              fit: BoxFit.cover,
            ),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black87, Colors.transparent],
                ),
              ),
            ),
            Positioned(
              left: 12,
              bottom: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CampaignTypeLabel(
                    type:
                        CampaignType.cityWalk, // TODO: highlight campaign type
                  ),
                  const SizedBox(height: 8),
                  Text(
                    highlight.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(LucideIcons.mapPin,
                            color: Colors.white, size: 14),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        highlight.name, // TODO: highlight campaign location
                        style: const TextStyle(
                          color: Color.fromARGB(224, 31, 28, 28),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _RenderCampaignTypeSelector extends GetView<CampaignController> {
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 8,
        children: [
          _tab(context, l10n.all, null),
          _tab(context, l10n.missionWalk, ActivityType.mission),
          _tab(context, l10n.tripWalk, ActivityType.trip),
          _tab(context, l10n.cityWalk, ActivityType.city),
        ],
      ),
    );
  }

  Widget _tab(BuildContext context, String label, ActivityType? type) {
    final selected = controller.selectedCampaignType.value == type;
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => controller.onSelectCampaignType(type),
      child: Container(
        child: Text(label,
            style: TextStyle(
                color: selected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 14)),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceBright,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}

class _RenderProvinceSelector extends StatelessWidget {
  final List<String> provinces;
  final String selectedProvince;
  final Function(String) onSelectProvince;

  const _RenderProvinceSelector({
    super.key,
    required this.provinces,
    required this.selectedProvince,
    required this.onSelectProvince,
  });

  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final border = selectedProvince.isNotEmpty
        ? OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide(color: theme.colorScheme.primary),
          )
        : OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: const BorderSide(color: Colors.transparent),
          );
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DropdownButtonFormField<String>(
          value: selectedProvince.isEmpty ? null : selectedProvince,
          hint: Text(l10n.selectLocation),
          items: provinces
              .map((p) => DropdownMenuItem(value: p, child: Text(p)))
              .toList(),
          onChanged: (v) => onSelectProvince(v ?? ''),
          decoration: InputDecoration(
            prefixIcon: Icon(
              LucideIcons.mapPin,
              color: theme.colorScheme.primary,
            ),
            suffixIcon: selectedProvince.isNotEmpty
                ? GestureDetector(
                    onTap: () => onSelectProvince(''),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.primary.withAlpha(50),
                      ),
                      child: Icon(
                        LucideIcons.x,
                        color: theme.colorScheme.primary,
                        size: 18,
                      ),
                    ),
                  )
                : null,
            filled: true,
            fillColor: theme.colorScheme.surfaceBright,
            border: border,
            enabledBorder: border,
            focusedBorder: border,
          ),
        ));
  }
}

class _RenderCampaignGrid extends StatelessWidget {
  const _RenderCampaignGrid({super.key, required this.campaigns});

  final List<CampaignModel> campaigns;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: 300,
        ),
        itemCount: campaigns.length,
        itemBuilder: (context, index) {
          final campaign = campaigns[index];
          return _CampaignCard(campaign: campaign);
        },
      ),
    );
  }
}

class _CampaignCard extends GetView<CampaignController> {
  const _CampaignCard({super.key, required this.campaign});
  final CampaignModel campaign;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => controller.navigateToCampaignDetail(campaign),
      child: Stack(
        children: [
          Card(
            elevation: isDark ? 0 : 4,
            clipBehavior: Clip.hardEdge,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: Image.network(campaign.imageUrl, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        campaign.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        spacing: 4,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(LucideIcons.calendar,
                                color: Colors.grey, size: 14),
                          ),
                          Expanded(
                            child: Text(
                              DateFormatter.formatLocalizedDate(
                                campaign.campaignStartedDate,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        spacing: 4,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(
                              LucideIcons.mapPin,
                              color: Colors.grey,
                              size: 14,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              campaign.location.address ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      if (campaign.maximumParticipants! > 0) ...[
                        const SizedBox(height: 2),
                        Row(
                          spacing: 4,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Icon(LucideIcons.users,
                                  color: Colors.grey, size: 14),
                            ),
                            Expanded(
                              child: Text(
                                (campaign.maximumParticipants! <= 0)
                                    ? '${campaign.participantsCount}'
                                    : '${campaign.participantsCount}/${campaign.maximumParticipants}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        campaign.startingPrice != null
                            ? '฿${campaign.startingPrice}'
                            : context.l10n.free,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: CampaignTypeLabel(type: campaign.campaignType),
          ),
        ],
      ),
    );
  }
}
