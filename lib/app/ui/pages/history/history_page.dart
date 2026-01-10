import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/history_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/ui/widgets/form.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/l10n/l10n.dart';

class HistoryPage extends GetView<HistoryController> {
  const HistoryPage({super.key});

  String _formatValue(String category, double value) {
    switch (category) {
      case 'Carbon points':
        return formatCarbonPoint(value);
      case 'Steps':
        return formatInt(value.toInt());
      case 'WW points':
        return formatWalkWingPoint(value.toInt());
      case 'Carbon Reduction':
        return '${formatCarbonPoint(value)}g';
      case 'Calories Burning':
        return '${formatNumber(value, maxDecimal: 1)} cal';
      default:
        return formatNumber(value, maxDecimal: 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MainLayout(
      title: l10n.history,
      child: Column(
        children: [
          Expanded(
            child: SafeArea(
              minimum: const EdgeInsets.symmetric(horizontal: 16),
              bottom: false,
              child: Column(
                children: [
                  // Slidable buttons
                  Container(
                    constraints: const BoxConstraints(maxHeight: 50),
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      clipBehavior: Clip.none,
                      itemCount: controller.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        return Obx(() {
                          final isSelected =
                              index == controller.selectedCategoryIndex.value;
                          return InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => controller.selectedCategory = index,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF01DF71) // Figma green
                                    : Theme.of(context)
                                        .colorScheme
                                        .surface, // dark background
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  controller.categories[index],
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.black
                                        : Colors.white,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                ),
                              ),
                            ),
                          );
                        });
                      },
                    ),
                  ),
                  // Date filter
                  Obx(
                    () => AppDateTimePickerFormField(
                      label: l10n.filterByDate,
                      onChanged: (v) => controller.selectDate = v,
                      inputType: InputType.date,
                      hintText: 'dd/mm/yyyy',
                      initialDate: controller.selectedDate.value,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.black,
                        hintText: 'dd/mm/yyyy',
                        helperStyle: const TextStyle(color: Colors.white),
                        hintStyle:
                            const TextStyle(fontSize: 14, color: Colors.white),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        suffixIcon: const Icon(
                          LucideIcons.calendar,
                          color: Colors.white,
                          size: 32,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                      // optional: with the new widget you can omit this, but you can keep it to be explicit
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  // ListView
                  Expanded(
                    child: Obx(() {
                      final selectedCategoryIndex =
                          controller.selectedCategoryIndex.value;
                      final categories = controller.categories;
                      return ListView.builder(
                        itemCount: controller.currentItems.length,
                        itemBuilder: (context, index) {
                          final item = controller.currentItems[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: ListTile(
                              title: Text(
                                '${categories[selectedCategoryIndex]} ${l10n.received}',
                                style: const TextStyle(
                                  fontSize: 18,
                                ),
                              ),
                              subtitle: Text(
                                DateFormat('dd MMMM yyyy').format(item.date),
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                              trailing: Text(
                                _formatValue(
                                  categories[selectedCategoryIndex],
                                  item.point,
                                ),
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
          const BottomNavBar(),
        ],
      ),
    );
  }
}
