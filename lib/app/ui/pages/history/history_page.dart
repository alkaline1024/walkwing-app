import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/history_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/form.dart';

class HistoryPage extends GetView<HistoryController> {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'History',
      child: Column(
        children: [
          // Slidable buttons
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: controller.categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return Obx(() {
                  final isSelected =
                      index == controller.selectedCategoryIndex.value;
                  return ChoiceChip(
                    label: Text(controller.categories[index]),
                    selected: isSelected,
                    onSelected: (_) => controller.selectedCategory = index,
                    selectedColor: Theme.of(context).colorScheme.primary,
                    backgroundColor: Colors.grey[200],
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                });
              },
            ),
          ),
          // Date filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Obx(
              () => AppDateTimePickerFormField(
                label: 'Filter by date',
                onChanged: (v) => controller.selectDate = v,
                inputType: InputType.date,
                hintText: 'dd/mm/yyyy',
                initialDate: controller.selectedDate.value,
              ),
            ),
          ),
          // ListView
          Expanded(
            child: Obx(() {
              final items = controller.currentItems;
              final selectedDate = controller.selectedDate.value;
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(items[index]),
                      subtitle: selectedDate != null
                          ? Text('Filtered by:  ${selectedDate.toLocal()}')
                          : null,
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
