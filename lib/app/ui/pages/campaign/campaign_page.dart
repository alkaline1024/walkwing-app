import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaign_controller.dart';
import 'package:walkwing/app/controllers/counter_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/campaign_type_label.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/l10n/l10n.dart';
import 'package:walkwing/app/ui/widgets/carousel.dart';

enum ActivityType { mission, trip, city }

class Activity {
  final String id;
  final String name;
  final ActivityType type;
  final String province;
  final String location;
  final String coverImage;
  final DateTime startDate;
  final int? price;
  final int? currentParticipants;
  final int? maxParticipants;

  Activity({
    required this.id,
    required this.name,
    required this.type,
    required this.province,
    required this.location,
    required this.coverImage,
    required this.startDate,
    this.price,
    this.currentParticipants,
    this.maxParticipants,
  });
}

final activities = <Activity>[
  Activity(
    id: 'act_001',
    name: 'Walk & Run Charity 5K',
    type: ActivityType.city,
    province: 'กรุงเทพมหานคร',
    location: 'สวนลุมพินี',
    coverImage:
        'https://img.freepik.com/free-photo/healthy-lifestyle-running-outdoors_23-2151847245.jpg?semt=ais_hybrid&w=740&q=80',
    startDate: DateTime(2026, 2, 9, 6, 0),
    price: 399,
    currentParticipants: 120,
    maxParticipants: 300,
  ),
  Activity(
    id: 'act_002',
    name: 'Cycling Sunday Fun Ride',
    type: ActivityType.mission,
    province: 'เชียงใหม่',
    location: 'อ่างเก็บน้ำห้วยตึงเฒ่า',
    coverImage:
        'https://img.freepik.com/free-photo/side-view-fit-friends-outdoors_23-2150828918.jpg?semt=ais_hybrid&w=740&q=80',
    startDate: DateTime(2026, 2, 16, 7, 30),
    price: null,
    currentParticipants: 54,
    maxParticipants: 150,
  ),
  Activity(
    id: 'act_003',
    name: 'Hiking & Nature Trail',
    type: ActivityType.trip,
    province: 'นครราชสีมา',
    location: 'อุทยานแห่งชาติเขาใหญ่',
    coverImage:
        'https://images.unsplash.com/photo-1501555088652-021faa106b9b?auto=format&fit=crop&w=1200&q=80',
    startDate: DateTime(2026, 3, 2, 5, 45),
    price: 1290,
    currentParticipants: 18,
    maxParticipants: 30,
  ),
];

class CampaignPage extends GetView<CampaignController> {
  const CampaignPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: 'Campaigns',
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: RenderCampaignPage(activities: activities),
            ),
            BottomNavBar(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}

class RenderCampaignPage extends StatefulWidget {
  final List<Activity> activities;

  const RenderCampaignPage({super.key, required this.activities});

  @override
  State<RenderCampaignPage> createState() => _CampaignPageState();
}

class _CampaignPageState extends State<RenderCampaignPage> {
  ActivityType? activeTab;
  String selectedProvince = '';

  List<Activity> get filtered {
    return widget.activities.where((a) {
      if (activeTab != null && a.type != activeTab) return false;
      if (selectedProvince.isNotEmpty && a.province != selectedProvince)
        return false;
      return true;
    }).toList();
  }

  void navigateToCampaignDetail(Activity activity) {
    Get.toNamed(AppRoutes.CAMPAIGN_DETAIL, arguments: activity.id);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provinces = widget.activities.map((e) => e.province).toSet().toList();
    final highlights = widget.activities.take(5).toList();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Highlights
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              spacing: 4,
              children: [
                Icon(Icons.star_rounded,
                    color: theme.colorScheme.primary, size: 32),
                Text('Highlights',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          AutoCarousel(
            items: highlights.map(_highlightCard).toList(),
          ),

          /// Tabs
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 8,
              children: [
                _tab('All', null),
                _tab('Mission', ActivityType.mission),
                _tab('Trip', ActivityType.trip),
                _tab('City', ActivityType.city),
              ],
            ),
          ),

          /// Province filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonFormField<String>(
              value: selectedProvince.isEmpty ? null : selectedProvince,
              hint: const Text('Select Location'),
              items: provinces
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() => selectedProvince = v ?? ''),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  LucideIcons.mapPin,
                  color: theme.colorScheme.primary,
                ),
                suffixIcon: selectedProvince.isNotEmpty
                    ? GestureDetector(
                        onTap: () => setState(() => selectedProvince = ''),
                        child: Icon(
                          LucideIcons.circleX,
                          color: theme.colorScheme.primary,
                        ),
                      )
                    : null,
                filled: true,
                fillColor: theme.colorScheme.surfaceBright,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide:
                      BorderSide(color: theme.colorScheme.surfaceBright),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide:
                      BorderSide(color: theme.colorScheme.surfaceBright),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('All Activities',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),

                /// Activity Grid
                filtered.isEmpty
                    ? Center(
                        child: Text('No activities found',
                            style: TextStyle(color: Colors.grey)))
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filtered.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.62,
                        ),
                        itemBuilder: (_, i) =>
                            _activityCard(filtered[i], isDark),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(String label, ActivityType? type) {
    final selected = activeTab == type;
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => setState(() => activeTab = type),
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

  Widget _highlightCard(Activity a) {
    return GestureDetector(
      onTap: () => navigateToCampaignDetail(a),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(a.coverImage, fit: BoxFit.cover),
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
                  CampaignTypeLabel(type: a.type),
                  const SizedBox(height: 8),
                  Text(
                    a.name,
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
                        a.location,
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

  Widget _activityCard(Activity a, bool isDark) {
    return GestureDetector(
      onTap: () => navigateToCampaignDetail(a),
      child: Stack(
        children: [
          Card(
            elevation: isDark ? 0 : 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: Image.network(a.coverImage, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a.name,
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
                              DateFormatter.formatLocalizedDate(a.startDate),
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
                              a.location,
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
                        a.price != null ? '฿${a.price}' : 'FREE',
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
            child: CampaignTypeLabel(type: a.type),
          ),
        ],
      ),
    );
  }
}
