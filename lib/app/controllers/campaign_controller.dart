import 'package:get/get.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';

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

final mockActivities = <Activity>[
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

class CampaignController extends GetxController {
  final count = 0.obs;
  final activities = mockActivities.obs;
  final selectedProvince = ''.obs;
  final selectedCampaignType = Rxn<ActivityType>();

  void increment() => count.value++;
  void decrement() => count.value--;

  void navigateToCampaignDetail(Activity activity) {
    Get.toNamed(AppRoutes.CAMPAIGN_DETAIL, arguments: activity.id);
  }

  void onSelectProvince(String province) {
    selectedProvince.value = province;
  }

  void onSelectCampaignType(ActivityType? type) {
    selectedCampaignType.value = type;
  }
}
