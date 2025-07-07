import 'package:get/get.dart';

class HistoryItem {
  const HistoryItem({required this.title, required this.coin});
  final String title;
  final int coin;
}

class HistoryController extends GetxController {
  final List<String> categories = const [
    'Carbon coins',
    'WW coins',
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
    'Carbon coins': List.generate(
      10,
      (i) => HistoryItem(
        title: 'Carbon Coin Item 2${i + 1}',
        coin: 1000 + i * 10,
      ),
    ),
    'WW coins': List.generate(
      8,
      (i) => HistoryItem(title: 'WW Coin Item 2${i + 1}', coin: 2000 + i * 20),
    ),
    'Carbon Reduction': List.generate(
      5,
      (i) => HistoryItem(
        title: 'Carbon Reduction Item 2${i + 1}',
        coin: 3000 + i * 30,
      ),
    ),
    'Calories Burning': List.generate(
      3,
      (i) => HistoryItem(
        title: 'Calories Burning Item 2${i + 1}',
        coin: 4000 + i * 40,
      ),
    ),
  };

  set selectedCategory(int index) => selectedCategoryIndex.value = index;

  set selectDate(DateTime? date) => selectedDate.value = date;

  List<HistoryItem> get currentItems =>
      data[categories[selectedCategoryIndex.value]] ?? [];
}
