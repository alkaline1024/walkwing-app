import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/coin_history_controller.dart';
import 'package:walkwing/app/controllers/missed_points_controller.dart';
import 'package:walkwing/app/ui/theme/colors.dart';
import 'package:walkwing/app/ui/widgets/buttons/button.dart';
import 'package:walkwing/app/ui/widgets/page_selector.dart';
import 'package:walkwing/app/ui/widgets/wallet_transaction_item.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/app/utils/result.dart';
import 'package:walkwing/l10n/generated/app_localizations.dart';
import 'package:walkwing/app/routes/app_routes.dart';

class CoinHistoryPage extends GetView<CoinHistoryController> {
  const CoinHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 64,
        leadingWidth: 64,
        leading: Center(
          child: InkWell(
            onTap: () => Get.back(),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFF1E2024),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                LucideIcons.chevronLeft,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
        title: Text(
          l10n.coinAndStatsHistory,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Main Tab Toggle (History / Stats)
              Row(
                children: [
                  Expanded(
                    child: TabButton(
                      icon: LucideIcons.coins,
                      label: l10n.coinHistory,
                      isSelected: true,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TabButton(
                      icon: LucideIcons.chartLine,
                      label: l10n.statsHistory,
                      isSelected: false,
                      onTap: () => Get.offNamed(AppRoutes.STATS_HISTORY),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Content based on selected main tab
              Expanded(
                child: Obx(() {
                  // Coin History Content
                  if (controller.transactions.isEmpty &&
                      controller.isLoading.value) {
                    return Center(
                        child: CircularProgressIndicator(
                            color: colorScheme.primary));
                  }

                  return ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: [
                      // Missed Claims Section
                      Obx(() {
                        final claimableDays = controller.claimableMissedDays;
                        final daysCount = claimableDays.length;

                        // Show message if no claimable days
                        if (daysCount == 0) {
                          return Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1F1F1F),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: const Icon(
                                    Icons.check_circle_rounded,
                                    color: Colors.green,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    l10n.allPointsClaimed,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        // Show claimable days list
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.warningSurface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.warningBorder,
                              width: 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              // Header
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppColors.warningContainer,
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Icon(
                                        Icons.warning_rounded,
                                        color: AppColors.warning,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${l10n.unclaimedItems} ($daysCount ${l10n.daysAgo})',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            l10n.claimBackRate,
                                            style: TextStyle(
                                              color: Colors.grey[500],
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxHeight: 400,
                                ),
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  physics: const ClampingScrollPhysics(),
                                  itemCount: claimableDays.length,
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(height: 4),
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 0, 12, 12),
                                  itemBuilder: (context, index) {
                                    final item = claimableDays[index];
                                    return _MissedClaimItemWidget(
                                      item: item,
                                      onClaim: () =>
                                          _claimMissedDay(context, l10n, item),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 24),

                      // Coin Type Toggle (WW Coins / Carbon Coins)
                      Container(
                        color: Colors.transparent,
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: TabButton(
                                  label: l10n.wwCoins,
                                  isSelected:
                                      controller.selectedCoinTab.value == 0,
                                  onTap: () => controller.switchCoinTab(0),
                                  isOutlined: true,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 6),
                                child: TabButton(
                                  label: l10n.ccCoins,
                                  isSelected:
                                      controller.selectedCoinTab.value == 1,
                                  onTap: () => controller.switchCoinTab(1),
                                  isOutlined: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Transaction List
                      if (controller.transactions.isEmpty &&
                          !controller.isLoading.value)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Text(
                              l10n.noTransactionHistory,
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ),
                        )
                      else
                        ...controller.transactions.map((tx) {
                          return WalletTransactionItem(
                            transaction: tx,
                            isCarbon: controller.selectedCoinTab.value == 1,
                          );
                        }),

                      // Page Selector
                      const SizedBox(height: 16),
                      Obx(() => PageSelector(
                            currentPage: controller.currentPage.value,
                            totalPages: controller.totalPages.value,
                            onPageChanged: controller.loadPage,
                          )),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Claim Missed Day Points with Dialog
  Future<void> _claimMissedDay(
    BuildContext context,
    AppLocalizations l10n,
    StepTransactions day,
  ) async {
    final theme = Theme.of(context);
    final surfaceColor = theme.colorScheme.surface;
    final primaryColor = theme.colorScheme.primary;

    // Show loading dialog
    unawaited(
      Get.dialog(
        const PopScope(
          canPop: false,
          child: Center(child: CircularProgressIndicator()),
        ),
        barrierDismissible: false,
      ),
    );

    // Save values before claim resets them
    final claimedSteps = day.unclaimedSteps;

    Result<void> result;
    try {
      // Claim the points
      result = await controller.claimMissedDay(day);
    } catch (e) {
      debugPrint('Error claiming missed day: $e');
      result = Result.error(Exception('$e'));
    } finally {
      // Always close the loading dialog
      if (Get.isDialogOpen == true) {
        Get.back();
      }
    }

    // Show error dialog if claim failed
    if (result is Error<void>) {
      await Get.defaultDialog(
        title: l10n.error,
        barrierDismissible: false,
        backgroundColor: surfaceColor,
        contentPadding: const EdgeInsets.all(16),
        content: Text(
          result.error.toString().replaceFirst('Exception: ', ''),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16),
        ),
        confirm: SubmitButton(
          title: l10n.close,
          onPressed: () => Get.back(),
        ),
      );
      return;
    }

    await Get.defaultDialog(
      title: l10n.pointsClaimed,
      barrierDismissible: false,
      backgroundColor: surfaceColor,
      contentPadding: const EdgeInsets.all(16),
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(l10n.congratulations, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 4),
          Text(
            '${l10n.claim} ${NumberFormat('#,###').format(claimedSteps)} ${l10n.steps}',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(l10n.youveReceived,
                  style: const TextStyle(fontSize: 16)),
              const Text(' '),
              Text(
                '${formatWalkWingPoint(day.points)} ${l10n.wwCoins}',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
      confirm: SubmitButton(
        title: l10n.close,
        onPressed: () => Get.back(),
      ),
    );
  }
}

class _MissedClaimItemWidget extends StatelessWidget {
  const _MissedClaimItemWidget({
    required this.item,
    required this.onClaim,
  });

  final StepTransactions item;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Extract values
    final date = item.date;
    final formattedDate = DateFormat('d MMM yyyy').format(date);

    final steps = item.steps;
    final stepsText = '${NumberFormat('#,###').format(steps)} ${l10n.steps}';

    final now = DateTime.now();
    final daysAgo = now.difference(date).inDays;
    final daysAgoText = '$daysAgo ${l10n.daysAgo}';

    final wwCoins = item.points;
    final carbonCoins = formatCarbonPoint(item.carbonPoints);
    final isClaimed = item.claimed;
    final canClaim = item.canClaim;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F1F1F),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formattedDate,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$stepsText • $daysAgoText',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.coins,
                          size: 14,
                          color: Color(0xFFFFD700),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '+$wwCoins WW',
                          style: const TextStyle(
                            color: Color(0xFFFFD700),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.leaf,
                          size: 14,
                          color: Color(0xFF00FF94),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '+$carbonCoins Carbon',
                          style: const TextStyle(
                            color: Color(0xFF00FF94),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (!isClaimed && canClaim)
            ElevatedButton(
              onPressed: onClaim,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00E689),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                elevation: 0,
                minimumSize: const Size(0, 36),
              ),
              child: Text(
                l10n.claim,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else if (isClaimed)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                l10n.claimed,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else
            const SizedBox.shrink(),
        ],
      ),
    );
  }
}
