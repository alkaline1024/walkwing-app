import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/controllers/campaigns/campaign_tickets_controller.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/ui/widgets/app_header.dart';
import 'package:walkwing/app/utils/date_utils.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';
import 'package:walkwing/app/utils/number_utis.dart';

class CampaignTicketsPage extends GetView<CampaignTicketsController> {
  const CampaignTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userCoins = {
      'ww': 12450,
      'carbon': 8320,
    };

    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 160),
              child: Obx(() {
                if (controller.isLoadingTickets.value) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 100),
                      child: CupertinoActivityIndicator(
                        color: primary,
                      ),
                    ),
                  );
                }
                return Column(
                  children: [
                    AppHeader(
                        title: 'Select Tickets',
                        description: controller.campaign.name),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        spacing: 16,
                        children: [
                          ...controller.tickets.value.map(
                            (ticket) => TicketCard(
                              ticket: ticket,
                              isSelected: controller.selectedTicket.value?.id ==
                                  ticket.id,
                              onTap: () {
                                controller.toggleTicket(ticket);
                              },
                            ),
                          ),
                          if (controller
                                  .selectedTicket.value?.isDiscountAvailable ??
                              false)
                            CoinDiscountSection(
                              campaignTicket: controller.selectedTicket.value!,
                              userCoins: userCoins,
                              useWWCoins:
                                  controller.selectedPointDiscount.value !=
                                      null,
                              useCarbonCoins: controller
                                      .selectedCarbonPointDiscount.value !=
                                  null,
                              onToggleWW: (v) => controller.togglePointDiscount(
                                  controller
                                      .selectedTicket.value!.pointDiscount),
                              onToggleCarbon: (v) => controller
                                  .toggleCarbonPointDiscount(controller
                                      .selectedTicket
                                      .value!
                                      .carbonPointDiscount),
                              totalDiscount: controller.totalDiscount,
                            ),
                          if (controller.selectedTicket.value != null)
                            OrderSummary(
                              campaign: controller.campaign,
                              selectedTicket: controller.selectedTicket.value!,
                              subtotal:
                                  controller.selectedTicket.value!.salePrice,
                              discount: controller.totalDiscount,
                              total: controller.finalAmount,
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
            Obx(
              () => TicketBottomBar(
                totalTickets: controller.selectedTicket.value != null ? 1 : 0,
                total: controller.finalAmount,
                discount: controller.totalDiscount,
                onProceed: controller.proceedToPayment,
                isLoading: controller.isLoadingProceedToPayment.value,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TicketCard extends StatelessWidget {
  const TicketCard({
    required this.ticket,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final CampaignTicketModel ticket;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    final now = DateTime.now();
    final isAvailable =
        ticket.status == CampaignTicketPublicViewStatus.publish &&
            (now.isAfter(ticket.saleStartedDate)) &&
            (now.isBefore(ticket.saleEndedDate));

    return Stack(
      children: [
        InkWell(
          onTap: isAvailable ? onTap : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? primary : theme.dividerColor,
              ),
              color: isSelected ? primary.withOpacity(0.05) : theme.cardColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket.name,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  ticket.description,
                  style: TextStyle(
                      fontSize: 13, color: theme.textTheme.bodySmall!.color),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '฿${formatStangToBaht(ticket.salePrice)}',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primary),
                    ),
                    const SizedBox(width: 6),
                    const Text('per person', style: TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 12),
                Divider(color: theme.dividerColor),
                Text(
                  'Sales Period',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                Text(
                  '${DateFormatter.formatDateWithTime(ticket.saleStartedDate)} - ${DateFormatter.formatDateWithTime(ticket.saleEndedDate)}',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
        if (!isAvailable)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.50),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.info,
                      color: Colors.orange,
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Sales Closed',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _qtyButton(
    BuildContext context,
    IconData icon,
    VoidCallback onTap, {
    bool filled = false,
    bool enabled = true,
  }) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? primary : theme.dividerColor,
        ),
        child:
            Icon(icon, size: 16, color: filled ? Colors.black : Colors.black54),
      ),
    );
  }
}

class CoinDiscountSection extends StatelessWidget {
  const CoinDiscountSection({
    required this.campaignTicket,
    required this.userCoins,
    required this.useWWCoins,
    required this.useCarbonCoins,
    required this.onToggleWW,
    required this.onToggleCarbon,
    required this.totalDiscount,
    super.key,
  });

  final CampaignTicketModel campaignTicket;
  final Map<String, int> userCoins;
  final bool useWWCoins;
  final bool useCarbonCoins;
  final ValueChanged<bool> onToggleWW;
  final ValueChanged<bool> onToggleCarbon;
  final int totalDiscount;

  bool _canUseWW() {
    final discount = campaignTicket.pointDiscount;
    if (discount == null || discount.enabled != true) return false;
    return userCoins['ww']! >= (discount.requiredPoint ?? 0);
  }

  bool _canUseCarbon() {
    final discount = campaignTicket.carbonPointDiscount;
    if (discount == null || discount.enabled != true) return false;
    return userCoins['carbon']! >= (discount.requiredCarbonPoint ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Use Coins for Discount',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          /// WW Coins
          if (campaignTicket.pointDiscount != null &&
              campaignTicket.pointDiscount!.enabled!)
            _coinTile(
              context,
              icon: LucideIcons.coins,
              title: 'WW Coins',
              accent: primary,
              enabled: _canUseWW(),
              checked: useWWCoins,
              onChanged: onToggleWW,
              description:
                  'ใช้ ${campaignTicket.pointDiscount!.requiredPoint} Coins → ลด ฿${formatStangToBaht(campaignTicket.pointDiscount!.discountAmount)}',
              balance: 'คุณมี ${userCoins['ww']!} Coins',
            ),

          /// Carbon Coins
          if (campaignTicket.pointDiscount != null &&
              campaignTicket.pointDiscount!.enabled!)
            _coinTile(
              context,
              icon: LucideIcons.trendingUp,
              title: 'Carbon Coins',
              accent: primary,
              enabled: _canUseCarbon(),
              checked: useCarbonCoins,
              onChanged: onToggleCarbon,
              description:
                  'ใช้ ${campaignTicket.carbonPointDiscount!.requiredCarbonPoint} Coins → ลด ฿${formatStangToBaht(campaignTicket.carbonPointDiscount!.discountAmount)}',
              balance: 'คุณมี ${userCoins['carbon']!} Coins',
            ),

          if (totalDiscount > 0) ...[
            const SizedBox(height: 16),
            Divider(color: theme.dividerColor),
            const SizedBox(height: 8),
            Center(
              child: Column(
                children: [
                  Text(
                    'ส่วนลดรวม',
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.textTheme.bodySmall!.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '-฿${formatStangToBaht(totalDiscount)}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: primary,
                    ),
                  ),
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _coinTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color accent,
    required bool enabled,
    required bool checked,
    required ValueChanged<bool> onChanged,
    required String description,
    required String balance,
  }) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: checked ? accent : theme.dividerColor,
          width: 2,
        ),
        color: checked ? accent.withOpacity(0.1) : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              spacing: 2,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 18, color: accent),
                    const SizedBox(width: 8),
                    Text(title,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(description, style: const TextStyle(fontSize: 14)),
                Text(balance,
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          SizedBox(
              width: 64,
              height: 64,
              child: FittedBox(
                  fit: BoxFit.contain,
                  child: Checkbox(
                    value: checked,
                    onChanged: enabled ? (v) => onChanged(v!) : null,
                    activeColor: accent,
                  ))),
        ],
      ),
    );
  }
}

class OrderSummary extends StatelessWidget {
  final CampaignModel campaign;
  final CampaignTicketModel selectedTicket;
  final int subtotal;
  final int discount;
  final int total;

  const OrderSummary({
    super.key,
    required this.campaign,
    required this.selectedTicket,
    required this.subtotal,
    required this.discount,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Summary',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _row(
            '${selectedTicket.name}',
            '฿${formatStangToBaht(selectedTicket.salePrice!)}',
            labelStyle: const TextStyle(color: Colors.grey),
            valueStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Divider(color: theme.dividerColor),
          _row(
            'Subtotal',
            '฿${formatStangToBaht(subtotal)}',
            labelStyle: const TextStyle(color: Colors.grey),
            valueStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (discount > 0)
            _row('Discount (Coins)', '-฿${formatStangToBaht(discount)}',
                labelStyle: TextStyle(color: primary),
                valueStyle:
                    TextStyle(color: primary, fontWeight: FontWeight.bold)),
          Divider(color: theme.dividerColor),
          _row('Total', '฿${formatStangToBaht(total)}',
              labelStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              valueStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primary,
              )),
        ],
      ),
    );
  }

  Widget _row(
    String label,
    String value, {
    TextStyle? labelStyle,
    TextStyle? valueStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: labelStyle),
          Text(
            value,
            style: valueStyle,
          )
        ],
      ),
    );
  }
}

class TicketBottomBar extends StatelessWidget {
  // ignore: prefer_const_constructors_in_immutables
  TicketBottomBar({
    required this.totalTickets,
    required this.total,
    required this.discount,
    required this.onProceed,
    this.isLoading = false,
    super.key,
  });

  final int totalTickets;
  final int total;
  final int discount;
  final VoidCallback onProceed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.black : Colors.white,
          boxShadow: const [BoxShadow(blurRadius: 8)],
        ),
        child: SafeArea(
          top: false,
          child: totalTickets > 0
              ? Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total ($totalTickets ${totalTickets > 1 ? 'tickets' : 'ticket'})',
                            style: TextStyle(
                                fontSize: 12,
                                color: theme.textTheme.bodySmall!.color),
                          ),
                          Text(
                            '฿${formatStangToBaht(total)}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: primary,
                            ),
                          ),
                          if (discount > 0)
                            Text(
                              'You saved ฿${formatStangToBaht(discount)}',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => isLoading ? null : onProceed(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: isLoading
                            ? Container(
                                width: 20,
                                height: 20,
                                child: const CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.black,
                                  ),
                                ),
                              )
                            : Text(
                                'Proceed to Payment',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Text(
                    'Select at least one ticket to continue',
                    style: TextStyle(color: theme.textTheme.bodySmall!.color),
                  ),
                ),
        ),
      ),
    );
  }
}
