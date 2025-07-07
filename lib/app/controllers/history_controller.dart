import 'package:get/get.dart';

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
  final Map<String, List<String>> data = {
    'Carbon coins': List.generate(10, (i) => 'Carbon Coin Item 0  ${i + 1}'),
    'WW coins': List.generate(8, (i) => 'WW Coin Item   ${i + 1}'),
    'Carbon Reduction': List.generate(5, (i) => 'Category 3 Item   ${i + 1}'),
    'Calories Burning': List.generate(3, (i) => 'Category 4 Item   ${i + 1}'),
  };

  set selectedCategory(int index) => selectedCategoryIndex.value = index;

  set selectDate(DateTime? date) => selectedDate.value = date;

  List<String> get currentItems =>
      data[categories[selectedCategoryIndex.value]] ?? [];
}
