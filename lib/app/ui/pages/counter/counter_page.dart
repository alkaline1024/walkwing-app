import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/counter_controller.dart';
import 'package:walkwing/app/ui/layouts/noauth/noauth_layout.dart';
import 'package:walkwing/l10n/l10n.dart';

class CounterPage extends GetView<CounterController> {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return NoauthLayout(
      title: 'counter',
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
        body: Center(child: CounterText(count: controller.count)),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: 'incrementFab',
              onPressed: controller.increment,
              child: const Icon(LucideIcons.plus),
            ),
            const SizedBox(height: 8),
            FloatingActionButton(
              heroTag: 'decrementFab',
              onPressed: controller.decrement,
              child: const Icon(LucideIcons.minus),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterText extends StatelessWidget {
  const CounterText({required this.count, super.key});

  final RxInt count;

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
            '$count',
            style: theme.textTheme.displayLarge,
          ),
        ),
      ],
    );
  }
}
