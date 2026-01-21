import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaign_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaigns/campaign_type_label.dart';
import 'package:walkwing/app/ui/widgets/carousel.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/l10n/l10n.dart';

enum ActivityType { mission, trip, city }

class CampaignPage extends GetView<CampaignController> {
  const CampaignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Campaigns',
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: _RenderCampaignPage(),
            ),
            BottomNavBar(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}

class _RenderCampaignPage extends GetView<CampaignController> {
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provinces =
        controller.activities.map((e) => e.province).toSet().toList();
    final highlights = controller.activities.take(5).toList();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Campaign Highlights
          _RenderCampaignHighlights(
            highlights: highlights,
          ),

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
          _RenderCampaignGrid(),
        ],
      ),
    );
  }
}

class _RenderCampaignHighlights extends GetView<CampaignController> {
  final List<Activity> highlights;
  const _RenderCampaignHighlights({required this.highlights});

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            spacing: 4,
            children: [
              Icon(
                Icons.star_rounded,
                color: theme.colorScheme.primary,
                size: 32,
              ),
              Text('Highlights',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  )),
            ],
          ),
        ),
        AutoCarousel(
          items: highlights
              .map((activity) => _HighlightCard(activity: activity))
              .toList(),
        )
      ],
    );
  }
}


class _HighlightCard extends StatelessWidget {
  final Function? onTap;
  final Activity activity;
  const _HighlightCard({super.key, this.onTap, required this.activity});

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap?.call(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(activity.coverImage, fit: BoxFit.cover),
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
                  CampaignTypeLabel(type: activity.type),
                  const SizedBox(height: 8),
                  Text(
                    activity.name,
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
                        activity.location,
                        style: const TextStyle(
                          color: Color.fromARGB(225, 255, 255, 255),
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
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Wrap(
        spacing: 8,
        children: [
          _tab(context, 'All', null),
          _tab(context, 'Mission', ActivityType.mission),
          _tab(context, 'Trip', ActivityType.trip),
          _tab(context, 'City', ActivityType.city),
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
    final theme = Theme.of(context);
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: provinces.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final province = index == 0 ? 'All Provinces' : provinces[index - 1];
          final isSelected = province == selectedProvince ||
              (index == 0 && selectedProvince.isEmpty);
          return GestureDetector(
            onTap: () =>
                onSelectProvince(index == 0 ? '' : provinces[index - 1]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.surfaceBright,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                province,
                style: TextStyle(
                  color: isSelected
                      ? theme.colorScheme.onPrimary
                      : theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


class _RenderCampaignGrid extends GetView<CampaignController> {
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
          childAspectRatio: 0.7,
        ),
        itemCount: controller.activities.length,
        itemBuilder: (context, index) {
          final activity = controller.activities[index];
          return _CampaignCard(activity: activity);
        },
      ),
    );
  }
}

class _CampaignCard extends GetView<CampaignController> {
  const _CampaignCard({super.key, required this.activity});
  final Activity activity;

  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => controller.navigateToCampaignDetail(activity),
      child: Stack(
        children: [
          Card(
            elevation: isDark ? 0 : 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: Image.network(activity.coverImage, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity.name,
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
                                  activity.startDate),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 4,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(LucideIcons.mapPin,
                                color: Colors.grey, size: 14),
                          ),
                          Expanded(
                            child: Text(
                              activity.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        activity.price != null ? '฿${activity.price}' : 'FREE',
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
            child: CampaignTypeLabel(type: activity.type),
          ),
        ],
      ),
    );
  }
}
