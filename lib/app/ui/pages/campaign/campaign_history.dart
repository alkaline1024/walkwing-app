import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/highlight_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/data/services/thailand_address_service.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_type_label.dart';
import 'package:walkwing/app/ui/widgets/carousel.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/l10n/l10n.dart';

class CampaignHistoryPage extends GetView<CampaignController> {
  const CampaignHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.campaigns,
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
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Obx(
      () {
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
              // Province Selector
              SliverToBoxAdapter(
                child: Row(
                  children: [],
                ),
              ),

              // Campaign Grid: Loading
              if (controller.isLoadingCampaigns.value)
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
              // Campaign Grid: Campaigns Loaded
              else
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final campaign = controller.campaigns[index];
                        return _CampaignHistoryCard(campaign: campaign);
                      },
                      childCount: controller.campaigns.length,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: 300,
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
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Campaign Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              campaign.imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Campaign Info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  campaign.name.getLocalizedName(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                // Text(
                //   l10n.campaignPeriod(
                //     DateUtils.formatDate(campaign.startDate),
                //     DateUtils.formatDate(campaign.endDate),
                //   ),
                //   style: TextStyle(
                //     fontSize: 13,
                //     color:
                //         Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
                //   ),
                // ),
                const SizedBox(height: 8),
                CampaignTypeLabel(type: campaign.campaignType),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
