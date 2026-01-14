import 'package:get/get.dart';

class CampaignController extends GetxController {
  final count = 0.obs;

  void increment() => count.value++;
  void decrement() => count.value--;
}
