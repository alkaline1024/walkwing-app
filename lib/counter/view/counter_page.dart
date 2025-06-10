import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/counter/counter.dart';
import 'package:walkwing/l10n/l10n.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController());
    return CounterView(controller: controller);
  }
}

class CounterView extends StatelessWidget {
  const CounterView({required this.controller, super.key});

  final CounterController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
      body: Center(child: CounterText(controller: controller)),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: controller.increment,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            onPressed: controller.decrement,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}

class CounterText extends StatelessWidget {
  const CounterText({required this.controller, super.key});

  final CounterController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Obx(
      () => Text(
        '${controller.count}',
        style: theme.textTheme.displayLarge,
      ),
    );
  }
}
