import 'package:get/get.dart';

class CounterViewModel extends GetxController {
  final count = 0.obs;

  void increment() => count.value++;
  void decrement() => count.value--;
}
