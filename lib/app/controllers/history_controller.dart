import 'package:get/get.dart';

class HistoryItem {
  const HistoryItem({required this.title, required this.point});
  final String title;
  final int point;
}

class HistoryController extends GetxController {
  final List<String> categories = const [
    'Carbon points',
    'WW points',
    'Carbon Reduction',
    'Calories Burning',
  ];

  @override
  void onInit() {
    super.onInit();
    final arg = Get.arguments;
    if (arg is int && arg >= 0 && arg < categories.length) {
      selectedCategoryIndex.value = arg;
    }
  }

  final RxInt selectedCategoryIndex = 0.obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(DateTime.now());

  // Dummy data for demonstration
  final Map<String, List<HistoryItem>> data = {
    'Carbon points': List.generate(
      10,
      (i) => HistoryItem(
        title: 'Carbon Point Item 2${i + 1}',
        point: 1000 + i * 10,
      ),
    ),
    'WW points': List.generate(
      8,
      (i) =>
          HistoryItem(title: 'WW Point Item 2${i + 1}', point: 2000 + i * 20),
    ),
    'Carbon Reduction': List.generate(
      5,
      (i) => HistoryItem(
        title: 'Carbon Reduction Item 2${i + 1}',
        point: 3000 + i * 30,
      ),
    ),
    'Calories Burning': List.generate(
      3,
      (i) => HistoryItem(
        title: 'Calories Burning Item 2${i + 1}',
        point: 4000 + i * 40,
      ),
    ),
  };

  set selectedCategory(int index) => selectedCategoryIndex.value = index;

  set selectDate(DateTime? date) => selectedDate.value = date;

  List<HistoryItem> get currentItems =>
      data[categories[selectedCategoryIndex.value]] ?? [];
}
