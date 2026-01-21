import 'package:get/get.dart';
import 'package:walkwing/app/controllers/campaign_detail_controller.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/congratulation_popup.dart'
    as congrats;

class CampaignMissionsController extends GetxController {
  final ActivityDetail activity;

  CampaignMissionsController(this.activity);

  final currentIndex = 0.obs;
  final viewMode = MissionViewMode.card.obs;
  final Rx<congrats.Reward?> reward = Rx<congrats.Reward?>(null);

  Mission get currentMission => activity.missions[currentIndex.value];

  int get completedCount => activity.missions.where((m) => m.completed).length;

  double get progress => completedCount / activity.missions.length;

  void next() {
    currentIndex.value = (currentIndex.value + 1) % activity.missions.length;
  }

  void prev() {
    currentIndex.value = (currentIndex.value - 1 + activity.missions.length) %
        activity.missions.length;
  }

  void toggleView() {
    viewMode.value = viewMode.value == MissionViewMode.card
        ? MissionViewMode.list
        : MissionViewMode.card;
  }

  void claimCampaignReward() {
    // Simulate claiming reward
    reward.value = congrats.Reward(
        wwCoins: 100,
        carbonCoins: 50,
        badgeTitle: 'Champion',
        badgeSubtitle: 'Completed all missions');
  }
}

enum MissionViewMode { card, list }
