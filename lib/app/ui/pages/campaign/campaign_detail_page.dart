import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/ui/widgets/campaign_type_label.dart';
import 'package:walkwing/app/utils/date_utils.dart';

enum MissionType { qr, qa }

class Location {
  final String name;

  Location({required this.name});
}

class Mission {
  final String id;
  final String title;
  final String description;
  final bool required;
  final MissionType type;
  final bool completed;
  final Location? location;

  Mission({
    required this.id,
    required this.title,
    required this.description,
    required this.required,
    required this.type,
    this.completed = false,
    this.location,
  });
}

class Reward {
  final String id;
  final String name;
  final int rollAmount;

  Reward({
    required this.id,
    required this.name,
    required this.rollAmount,
  });
}

class ActivityDetail extends Activity {
  final String description;
  final List<Mission> missions;
  final List<Reward> rewards;

  ActivityDetail({
    required String id,
    required String name,
    required ActivityType type,
    required String location,
    required DateTime startDate,
    required int? currentParticipants,
    required int maxParticipants,
    required int price,
    required String coverImage,
    required String province,
    required this.description,
    required this.missions,
    required this.rewards,
  }) : super(
          id: id,
          name: name,
          coverImage: coverImage,
          type: type,
          province: province,
          location: location,
          startDate: startDate,
          currentParticipants: currentParticipants,
          maxParticipants: maxParticipants,
          price: price,
        );
}

final ActivityDetail activity = ActivityDetail(
  id: 'activity_001',
  name: 'Explore Bangkok City Walk',
  type: ActivityType.city,
  location: 'Bangkok, Thailand',
  province: 'Bangkok',
  startDate: DateTime(2024, 7, 15),
  currentParticipants: 45,
  maxParticipants: 100,
  price: 150,
  coverImage:
      'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1350&q=80',
  description:
      'Join us for an exciting city walk through the vibrant streets of Bangkok. Discover hidden gems, local culture, and complete fun missions along the way to earn rewards!',
  missions: [
    Mission(
      id: 'mission_001',
      title: 'Find the Hidden Mural',
      description:
          'Locate the famous mural in the Old Town area and scan the QR code.',
      required: true,
      type: MissionType.qr,
    ),
    Mission(
      id: 'mission_002',
      title: 'Local Cuisine Quiz',
      description:
          'Answer questions about traditional Thai dishes at the food market.',
      required: false,
      type: MissionType.qa,
    ),
    Mission(
      id: 'mission_003',
      title: 'Temple Treasure Hunt',
      description: 'Explore the temple grounds and find the hidden artifact.',
      required: true,
      type: MissionType.qr,
      completed: true,
    ),
    Mission(
      id: 'mission_001',
      title: 'Find the Hidden Mural',
      description:
          'Locate the famous mural in the Old Town area and scan the QR code.',
      required: true,
      type: MissionType.qr,
    ),
    Mission(
      id: 'mission_002',
      title: 'Local Cuisine Quiz',
      description:
          'Answer questions about traditional Thai dishes at the food market.',
      required: false,
      type: MissionType.qa,
    ),
    Mission(
      id: 'mission_003',
      title: 'Temple Treasure Hunt',
      description: 'Explore the temple grounds and find the hidden artifact.',
      required: true,
      type: MissionType.qr,
      completed: true,
    ),
    Mission(
      id: 'mission_001',
      title: 'Find the Hidden Mural',
      description:
          'Locate the famous mural in the Old Town area and scan the QR code.',
      required: true,
      type: MissionType.qr,
    ),
    Mission(
      id: 'mission_002',
      title: 'Local Cuisine Quiz',
      description:
          'Answer questions about traditional Thai dishes at the food market.',
      required: false,
      type: MissionType.qa,
    ),
    Mission(
      id: 'mission_003',
      title: 'Temple Treasure Hunt',
      description: 'Explore the temple grounds and find the hidden artifact.',
      required: true,
      type: MissionType.qr,
      completed: true,
    ),
  ],
  rewards: [
    Reward(
      id: 'reward_001',
      name: '10 Rolls Voucher',
      rollAmount: 10,
    ),
    Reward(
      id: 'reward_002',
      name: 'Exclusive Badge',
      rollAmount: 5,
    ),
  ],
);

class CampaignDetailPage extends StatelessWidget {
  const CampaignDetailPage({super.key});

  void handleJoinActivity() {
    Get.toNamed(AppRoutes.CAMPAIGN_MISSIONS, arguments: activity);
  }

  void handleBuyTicket() {
    Get.toNamed(AppRoutes.CAMPAIGN_TICKETS);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 140),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(context),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _infoGrid(isDark),
                      const SizedBox(height: 24),
                      _description(isDark),
                      if (activity.type == ActivityType.city)
                        _walkingRoute(isDark),
                      _missionsPreview(isDark),
                      _rewards(context, isDark),
                      _organizer(isDark),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _bottomCTA(context, isDark),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          activity.coverImage,
          width: double.infinity,
          height: 260,
          fit: BoxFit.cover,
        ),
        Container(
          height: 260,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black87, Colors.transparent],
            ),
          ),
        ),
        Positioned(
          top: 40,
          left: 16,
          child: GestureDetector(
            onTap: Get.back,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chevron_left, color: Colors.white),
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CampaignTypeLabel(type: activity.type),
              const SizedBox(height: 8),
              Text(
                activity.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _infoGrid(bool isDark) {
    Widget card(IconData icon, String label, String value) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey.shade900 : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(label, style: const TextStyle(fontSize: 12)),
              ],
            ),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      );
    }

    return Column(
      spacing: 8,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: card(Icons.calendar_today, 'Date',
                  DateFormatter.formatLocalizedDate(activity.startDate)),
            ),
            Expanded(child: card(Icons.place, 'Location', activity.location)),
          ],
        ),
        Row(
          spacing: 8,
          children: [
            if (activity.currentParticipants != null)
              Expanded(
                child: card(Icons.people, 'Participants',
                    '${activity.currentParticipants}/${activity.maxParticipants}'),
              ),
            Expanded(
              child: card(Icons.card_giftcard, 'Rewards',
                  '${activity.rewards.fold<int>(0, (s, r) => s + r.rollAmount)} Rolls'),
            ),
          ],
        )
      ],
    );
  }

  Widget _description(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About This Activity',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          activity.description,
          style: TextStyle(
            fontSize: 14,
            height: 1.6,
            color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  Widget _walkingRoute(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const Text(
          'Walking Route',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.blue.withOpacity(0.08) : Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  isDark ? Colors.blue.withOpacity(0.3) : Colors.blue.shade200,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.navigation,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Follow this path for the best experience',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Complete missions along the route to unlock rewards',
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1652543539411-7b3330d155b7?auto=format&fit=crop&w=1200&q=80',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${activity.missions.length} Stops',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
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
    );
  }

  Widget _missionsPreview(bool isDark) {
    final preview = activity.missions.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Text(
          'Missions (${activity.missions.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...preview.asMap().entries.map((e) {
          final m = e.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey.shade900 : Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  child: Text('${e.key + 1}'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        m.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: m.type == MissionType.qr
                        ? Colors.blue.withOpacity(0.2)
                        : Colors.purple.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    m.type == MissionType.qr ? 'QR' : 'Q&A',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _rewards(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24),
        Text(
          'Rewards',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...activity.rewards.map((reward) {
          return Container(
            margin: EdgeInsets.only(bottom: 8),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00FF9D),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.card_giftcard,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reward.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${reward.rollAmount} ${reward.rollAmount > 1 ? 'Rolls' : 'Roll'}',
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? Colors.grey.shade400
                              : Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFF00FF9D),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _organizer(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Organized by',
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'WalkWing Team',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _bottomCTA(BuildContext context, bool isDark) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.black : Colors.white,
          boxShadow: const [BoxShadow(blurRadius: 8)],
        ),
        child: SafeArea(
          top: false,
          child: activity.price != null
              ? Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Starting from', style: TextStyle(fontSize: 12)),
                          Text(
                            '฿${activity.price}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ElevatedButton(
                          onPressed: handleJoinActivity,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            'Join Now (Test)',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimary),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: handleBuyTicket,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          'Buy Ticket',
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary),
                        ),
                      ),
                    ),
                  ],
                )
              : ElevatedButton(
                  onPressed: handleJoinActivity,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Join Now - FREE'),
                ),
        ),
      ),
    );
  }
}
