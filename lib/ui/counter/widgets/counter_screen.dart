import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/l10n/l10n.dart';
import 'package:walkwing/ui/counter/view_model/counter_view_model.dart';
import 'package:walkwing/ui/counter/widgets/counter_view.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Get.put(CounterViewModel());
    return CounterView(viewModel: viewModel);
  }
}
