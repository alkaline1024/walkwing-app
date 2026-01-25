import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';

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

final ActivityDetail mockActivityDetail = ActivityDetail(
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

class CampaignDetailController extends GetxController {
  final Rx<ActivityDetail> activity = mockActivityDetail.obs;

  void handleJoinActivity() {
    Get.toNamed(AppRoutes.CAMPAIGN_MISSIONS, arguments: activity.value);
  }

  void handleBuyTicket() {
    Get.toNamed(AppRoutes.CAMPAIGN_TICKETS);
  }
}
