import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/counter_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/l10n/l10n.dart';

class CounterPage extends GetView<CounterController> {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final counterController = Get.find<CounterController>();
    final l10n = context.l10n;
    return MainLayout(
      child: Scaffold(
        // appBar: AppBar(title: Text('logged_in'.trParams({'name': 'john'}))),
        appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
        body: Center(child: CounterText(counterController: counterController)),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: counterController.increment,
              child: const Icon(Icons.add),
            ),
            const SizedBox(height: 8),
            FloatingActionButton(
              onPressed: counterController.decrement,
              child: const Icon(Icons.remove),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterText extends StatelessWidget {
  const CounterText({required this.counterController, super.key});

  final CounterController counterController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.greeting(l10n.annoymousName),
          style: const TextStyle(fontSize: 30),
        ),
        Obx(
          () => Text(
            '${counterController.count}',
            style: theme.textTheme.displayLarge,
          ),
        ),
      ],
    );
  }
}
