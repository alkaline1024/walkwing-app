import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/stats_history_controller.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/widgets/button.dart';
import 'package:walkwing/app/utils/number_utis.dart';
import 'package:walkwing/l10n/generated/app_localizations.dart';

class StatsHistoryPage extends GetView<StatsHistoryController> {
  const StatsHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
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
              // Main Tab Single Row
              Row(
                children: [
                  Expanded(
                    child: TabButton(
                      icon: LucideIcons.coins,
                      label: l10n.coinHistory,
                      isSelected: false,
                      onTap: () => Get.offNamed(AppRoutes.COIN_HISTORY),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TabButton(
                      icon: LucideIcons.chartLine,
                      label: l10n.statsHistory,
                      isSelected: true,
                      onTap: () {}, // Already here
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 24),
                  children: [
                    // Stat Type Toggle (Carbon / Calories)
                    Obx(() => Row(
                      children: [
                        Expanded(
                          child: TabButton(
                            label: l10n.reduceCarbon,
                            icon: LucideIcons.leaf,
                            isSelected: controller.selectedStatType.value == 0,
                            onTap: () => controller.switchStatType(0),
                            isOutlined: true,
                            direction: Axis.horizontal,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TabButton(
                            label: l10n.burnCalories,
                            icon: LucideIcons.flame,
                            isSelected: controller.selectedStatType.value == 1,
                            onTap: () => controller.switchStatType(1),
                            isOutlined: true,
                            direction: Axis.horizontal,
                          ),
                        ),
                      ],
                    )),
                    const SizedBox(height: 12),

                    // Period Toggle (Week / Month)
                    Obx(() => Row(
                      children: [
                        Expanded(
                          child: TabButton(
                            label: l10n.week,
                            isSelected: controller.selectedPeriod.value == 0,
                            onTap: () => controller.switchPeriod(0),
                            direction: Axis.horizontal,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TabButton(
                            label: l10n.month,
                            isSelected: controller.selectedPeriod.value == 1,
                            onTap: () => controller.switchPeriod(1),
                            direction: Axis.horizontal,
                          ),
                        ),
                      ],
                    )),
                    const SizedBox(height: 24),

                    // Summary Card
                    Obx(() {
                      final isCarbon = controller.selectedStatType.value == 0;
                      return Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF16181D),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isCarbon ? const Color(0xFF1E3A2F) : const Color(0xFF3A1E1E),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Icon(
                                isCarbon ? LucideIcons.leaf : LucideIcons.flame,
                                color: isCarbon ? const Color(0xFF00FF94) : const Color(0xFFFF4D4D),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  controller.statTitle,
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${NumberFormat('#,###').format(controller.totalValue)} ${controller.totalUnit}',
                                  style: TextStyle(
                                    color: isCarbon ? const Color(0xFF00FF94) : const Color(0xFFFF4D4D),
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 24),

                    // Chart
                    Container(
                      height: 200,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF16181D),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.05),
                        ),
                      ),
                      child: Obx(() {
                        if (controller.chartStats.isEmpty) return const SizedBox();
                        
                        // Prepare spots
                        final spots = controller.chartStats.asMap().entries.map((e) {
                          return FlSpot(e.key.toDouble(), e.value.value);
                        }).toList();

                        final maxY = controller.chartStats.map((e) => e.value).reduce((a, b) => a > b ? a : b);
                        final isCarbon = controller.selectedStatType.value == 0;
                        final color = isCarbon ? const Color(0xFF00FF94) : const Color(0xFFFF4D4D);

                        return LineChart(
                          LineChartData(
                            gridData: FlGridData(
                              show: true,
                              drawVerticalLine: true,
                              getDrawingHorizontalLine: (value) => FlLine(
                                color: Colors.white.withOpacity(0.1),
                                strokeWidth: 1,
                                dashArray: [5, 5],
                              ),
                              getDrawingVerticalLine: (value) => FlLine(
                                color: Colors.white.withOpacity(0.1),
                                strokeWidth: 1,
                                dashArray: [5, 5],
                              ),
                            ),
                            titlesData: FlTitlesData(
                              show: true,
                              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 22,
                                  interval: (spots.length / 5).ceilToDouble(), 
                                  getTitlesWidget: (value, meta) {
                                    final index = value.toInt();
                                    if (index >= 0 && index < controller.chartStats.length) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          DateFormat('MMM d').format(controller.chartStats[index].date),
                                          style: TextStyle(
                                            color: Colors.grey[500],
                                            fontSize: 10,
                                          ),
                                        ),
                                      );
                                    }
                                    return const Text('');
                                  },
                                ),
                              ),
                                leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 40,
                                  interval: maxY / 4,
                                  getTitlesWidget: (value, meta) {
                                    return Text(
                                      formatInt(value),
                                      style: TextStyle(
                                        color: Colors.grey[500],
                                        fontSize: 10,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            borderData: FlBorderData(show: false),
                            minX: 0,
                            maxX: (controller.chartStats.length - 1).toDouble(),
                            minY: 0,
                            maxY: maxY * 1.2,
                            lineBarsData: [
                              LineChartBarData(
                                spots: spots,
                                isCurved: true,
                                color: color,
                                barWidth: 2,
                                isStrokeCapRound: true,
                                dotData: FlDotData(show: true),
                                belowBarData: BarAreaData(show: false),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),

                    // Stats List
                    Obx(() {
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: controller.stats.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final stat = controller.stats[index];
                          final isCarbon = controller.selectedStatType.value == 0;
                          final color = isCarbon ? const Color(0xFF00FF94) : const Color(0xFFFF4D4D);
                          
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF16181D),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_outlined,
                                  size: 16,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  DateFormat('MMM d').format(stat.date),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${NumberFormat('#,###').format(stat.value)} ${stat.unit}',
                                  style: TextStyle(
                                    color: color,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


