import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/counter_controller.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/l10n/l10n.dart';

class CampaignPage extends GetView<CounterController> {
  const CampaignPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return const MainLayout(
      title: 'Campaigns',
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Coming Soon!"),
              ],
            )),
            // Use the new global BottomNavBar
            BottomNavBar(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}
