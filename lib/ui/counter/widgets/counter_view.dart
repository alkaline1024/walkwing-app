import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/l10n/l10n.dart';
import 'package:walkwing/ui/counter/view_model/counter_view_model.dart';

class CounterView extends StatelessWidget {
  const CounterView({required this.viewModel, super.key});

  final CounterViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
      body: Center(child: CounterText(viewModel: viewModel)),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: viewModel.increment,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            onPressed: viewModel.decrement,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}

class CounterText extends StatelessWidget {
  const CounterText({required this.viewModel, super.key});

  final CounterViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Obx(
      () => Text(
        '${viewModel.count}',
        style: theme.textTheme.displayLarge,
      ),
    );
  }
}
