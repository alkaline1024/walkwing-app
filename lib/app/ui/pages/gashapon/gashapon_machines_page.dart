import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/gashapon_machine_controller.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/widgets/bottom_nav_bar.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';

class GashaponMachinesPage extends GetView<GashaponMachineController> {
  const GashaponMachinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainLayout(
      title: 'Gashapons',
      child: Column(
        spacing: 10,
        children: [
          SizedBox(height: 10),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
            child: _BalanceDisplay(),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: _GashaponMachineGrid(),
            ),
          ),
          BottomNavBar(currentIndex: 3),
        ],
      ),
    );
  }
}

class _BalanceDisplay extends GetView<GashaponMachineController> {
  const _BalanceDisplay();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          LucideIcons.wallet,
          color: context.theme.colorScheme.onSurface,
          size: 24,
        ),
        const SizedBox(width: 8),
        Obx(
          () => RichText(
            text: TextSpan(
              style: context.theme.textTheme.titleLarge,
              children: [
                const TextSpan(text: 'Balance '),
                TextSpan(
                  text: formatWalkWingPoint(controller.userBalance.value),
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: context.theme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const TextSpan(text: r' $WW Points'),
              ],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _GashaponMachineGrid extends GetView<GashaponMachineController> {
  const _GashaponMachineGrid();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.error.value != null) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Error: ${controller.error}',
                style: TextStyle(color: context.theme.colorScheme.error),
              ),
              ElevatedButton(
                onPressed: () => controller.loadGashaponMachines(),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          childAspectRatio: 0.59,
        ),
        itemCount: controller.gashaponMachines.length,
        itemBuilder: (context, index) {
          final machine = controller.gashaponMachines[index];
          return _GashaponMachineCard(gashaponMachine: machine);
        },
      );
    });
  }
}

class _GashaponMachineCard extends StatelessWidget {
  const _GashaponMachineCard({required this.gashaponMachine});
  final GashaponMachineModel gashaponMachine;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.find<GashaponMachineController>()
            .navigateToGashaponMachineDetail(gashaponMachine);
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.theme.colorScheme.surfaceContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: _buildImageWidget(),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                gashaponMachine.name,
                style: context.theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                gashaponMachine.displayStatus,
                style: context.theme.textTheme.bodyMedium?.copyWith(
                  color: gashaponMachine.isOngoing
                      ? context.theme.colorScheme.primary
                      : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageWidget() {
    return Image.network(
      gashaponMachine.imageUrl,
      width: double.infinity,
      height: 160,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          width: double.infinity,
          height: 160,
          color: Theme.of(context).colorScheme.surface,
          child: Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: double.infinity,
          height: 160,
          color: Theme.of(context).colorScheme.surface,
          child: Icon(
            LucideIcons.archive,
            color: Theme.of(context).colorScheme.onSurface,
            size: 30,
          ),
        );
      },
    );
  }
}
