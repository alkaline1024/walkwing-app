import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/routes/app_routes.dart';

enum ActivityType { mission, trip, city }

class Activity {
  final String id;
  final String name;
  final ActivityType type;
  final String province;
  final String location;
  final String coverImage;
  final DateTime startDate;
  final int? price;
  final int? currentParticipants;
  final int? maxParticipants;
  final ticketTypes = <TicketType>[
    TicketType(
      id: 'ticket_001',
      name: 'General Admission',
      description: 'Access to the event and all activities.',
      price: 500,
      remaining: 150,
      status: TicketStatus.open,
      salesStart: DateTime(2024, 6, 1),
      salesEnd: DateTime(2024, 12, 31),
    ),
    TicketType(
      id: 'ticket_002',
      name: 'VIP Pass',
      description: 'Includes VIP lounge access and complimentary goodies.',
      price: 1500,
      remaining: 50,
      status: TicketStatus.open,
      salesStart: DateTime(2024, 6, 1),
      salesEnd: DateTime(2024, 12, 31),
    ),
  ];
  final CoinDiscount? coinDiscount = CoinDiscount(
    wwCoins: CoinDiscountRule(required: 1000, discount: 100),
    carbonCoins: CoinDiscountRule(required: 500, discount: 50),
  );

  Activity({
    required this.id,
    required this.name,
    required this.type,
    required this.province,
    required this.location,
    required this.coverImage,
    required this.startDate,
    this.price,
    this.currentParticipants,
    this.maxParticipants,
  });
}

final activity = Activity(
  id: 'act_003',
  name: 'Hiking & Nature Trail',
  type: ActivityType.trip,
  province: 'นครราชสีมา',
  location: 'อุทยานแห่งชาติเขาใหญ่',
  coverImage:
      'https://images.unsplash.com/photo-1501555088652-021faa106b9b?auto=format&fit=crop&w=1200&q=80',
  startDate: DateTime(2026, 3, 2, 5, 45),
  price: 1290,
  currentParticipants: 18,
  maxParticipants: 30,
);

enum TicketStatus { open, closed }

class TicketType {
  final String id;
  final String name;
  final String description;
  final int price;
  final int remaining;
  final TicketStatus status;
  final DateTime salesStart;
  final DateTime salesEnd;

  TicketType({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.remaining,
    required this.status,
    required this.salesStart,
    required this.salesEnd,
  });
}

class CoinDiscountRule {
  final int required;
  final int discount;

  CoinDiscountRule({required this.required, required this.discount});
}

class CoinDiscount {
  final CoinDiscountRule? wwCoins;
  final CoinDiscountRule? carbonCoins;

  CoinDiscount({this.wwCoins, this.carbonCoins});
}

class CampaignTicketsPage extends StatefulWidget {
  const CampaignTicketsPage({super.key});

  @override
  State<CampaignTicketsPage> createState() => _CampaignTicketsPageState();
}

class _CampaignTicketsPageState extends State<CampaignTicketsPage> {
  final Map<String, int> selectedTickets = {};
  bool useWWCoins = false;
  bool useCarbonCoins = false;

  final userCoins = {
    'ww': 12450,
    'carbon': 8320,
  };

  int get subtotal {
    return selectedTickets.entries.fold(0, (sum, e) {
      final ticket = activity.ticketTypes.firstWhere((t) => t.id == e.key);
      return sum + ticket.price * e.value;
    });
  }

  int get wwDiscount => useWWCoins && activity.coinDiscount?.wwCoins != null
      ? activity.coinDiscount!.wwCoins!.discount
      : 0;

  int get carbonDiscount =>
      useCarbonCoins && activity.coinDiscount?.carbonCoins != null
          ? activity.coinDiscount!.carbonCoins!.discount
          : 0;

  int get totalDiscount => wwDiscount + carbonDiscount;
  int get finalAmount => (subtotal - totalDiscount).clamp(0, 999999999);
  int get totalTickets => selectedTickets.values.fold(0, (a, b) => a + b);

  void changeQty(String ticketId, int delta) {
    setState(() {
      final current = selectedTickets[ticketId] ?? 0;
      final next = (current + delta).clamp(0, 999);
      if (next == 0) {
        selectedTickets.remove(ticketId);
      } else {
        selectedTickets[ticketId] = next;
      }
    });
  }

  void proceed() {
    if (totalTickets == 0) {
      Get.snackbar('Error', 'Please select at least one ticket');
      return;
    }

    Get.toNamed(
      AppRoutes.PAYMENT,
      arguments: {
        'activity': activity,
        'tickets': selectedTickets,
        'subtotal': subtotal,
        'discount': totalDiscount,
        'total': finalAmount,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 160),
            child: Column(
              children: [
                TicketHeader(activity: activity),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      ...activity.ticketTypes.map(
                        (t) => TicketCard(
                          ticket: t,
                          quantity: selectedTickets[t.id] ?? 0,
                          onAdd: () => changeQty(t.id, 1),
                          onRemove: () => changeQty(t.id, -1),
                        ),
                      ),
                      if (totalTickets > 0 && activity.coinDiscount != null)
                        CoinDiscountSection(
                          activity: activity,
                          userCoins: userCoins,
                          useWWCoins: useWWCoins,
                          useCarbonCoins: useCarbonCoins,
                          onToggleWW: (v) => setState(() => useWWCoins = v),
                          onToggleCarbon: (v) =>
                              setState(() => useCarbonCoins = v),
                          totalDiscount: totalDiscount,
                        ),
                      if (totalTickets > 0)
                        OrderSummary(
                          activity: activity,
                          selectedTickets: selectedTickets,
                          subtotal: subtotal,
                          discount: totalDiscount,
                          total: finalAmount,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          TicketBottomBar(
            totalTickets: totalTickets,
            total: finalAmount,
            discount: totalDiscount,
            onProceed: proceed,
          ),
        ],
      ),
    );
  }
}

class TicketHeader extends StatelessWidget {
  final Activity activity;

  const TicketHeader({super.key, required this.activity});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor.withOpacity(0.95),
        border: Border(
          bottom: BorderSide(color: theme.dividerColor),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.chevron_left, color: theme.colorScheme.primary),
            onPressed: Get.back,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Select Tickets',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(activity.name,
                    style: TextStyle(
                        fontSize: 13, color: theme.textTheme.bodySmall!.color)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TicketCard extends StatelessWidget {
  final TicketType ticket;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const TicketCard({
    super.key,
    required this.ticket,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isAvailable =
        ticket.status == TicketStatus.open && ticket.remaining > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: quantity > 0 ? primary : theme.dividerColor,
        ),
        color: quantity > 0 ? primary.withOpacity(0.05) : theme.cardColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(ticket.name,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(ticket.description,
              style: TextStyle(
                  fontSize: 13, color: theme.textTheme.bodySmall!.color)),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('฿${ticket.price}',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: primary)),
              const SizedBox(width: 6),
              const Text('per person', style: TextStyle(fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isAvailable
                    ? '${ticket.remaining} tickets remaining'
                    : 'Sold out',
                style: TextStyle(color: isAvailable ? Colors.grey : Colors.red),
              ),
              if (isAvailable)
                Row(
                  children: [
                    _qtyButton(context, Icons.remove, onRemove,
                        enabled: quantity > 0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('$quantity',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    _qtyButton(context, Icons.add, onAdd,
                        filled: true, enabled: quantity < ticket.remaining),
                  ],
                ),
            ],
          ),
          Divider(color: theme.dividerColor),
          Text(
            'Sales Period: 01/01/2026 - 29/06/2026',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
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
  final Activity activity;
  final Map<String, int> userCoins;
  final bool useWWCoins;
  final bool useCarbonCoins;
  final ValueChanged<bool> onToggleWW;
  final ValueChanged<bool> onToggleCarbon;
  final int totalDiscount;

  const CoinDiscountSection({
    super.key,
    required this.activity,
    required this.userCoins,
    required this.useWWCoins,
    required this.useCarbonCoins,
    required this.onToggleWW,
    required this.onToggleCarbon,
    required this.totalDiscount,
  });

  bool _canUseWW() {
    final rule = activity.coinDiscount?.wwCoins;
    if (rule == null) return false;
    return userCoins['ww']! >= rule.required;
  }

  bool _canUseCarbon() {
    final rule = activity.coinDiscount?.carbonCoins;
    if (rule == null) return false;
    return userCoins['carbon']! >= rule.required;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(top: 16),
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
          if (activity.coinDiscount?.wwCoins != null)
            _coinTile(
              context,
              icon: LucideIcons.coins,
              title: 'WW Coins',
              accent: primary,
              enabled: _canUseWW(),
              checked: useWWCoins,
              onChanged: onToggleWW,
              description:
                  'ใช้ ${activity.coinDiscount!.wwCoins!.required} Coins → ลด ฿${activity.coinDiscount!.wwCoins!.discount}',
              balance: 'คุณมี ${userCoins['ww']!} Coins',
            ),

          /// Carbon Coins
          if (activity.coinDiscount?.carbonCoins != null)
            _coinTile(
              context,
              icon: LucideIcons.trendingUp,
              title: 'Carbon Coins',
              accent: primary,
              enabled: _canUseCarbon(),
              checked: useCarbonCoins,
              onChanged: onToggleCarbon,
              description:
                  'ใช้ ${activity.coinDiscount!.carbonCoins!.required} Coins → ลด ฿${activity.coinDiscount!.carbonCoins!.discount}',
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
                    '-฿$totalDiscount',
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
  final Activity activity;
  final Map<String, int> selectedTickets;
  final int subtotal;
  final int discount;
  final int total;

  const OrderSummary({
    super.key,
    required this.activity,
    required this.selectedTickets,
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
      margin: const EdgeInsets.only(top: 16),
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
          ...selectedTickets.entries.map((e) {
            final ticket =
                activity.ticketTypes.firstWhere((t) => t.id == e.key);
            return _row(
              '${ticket.name} × ${e.value}',
              '฿${(ticket.price * e.value)}',
              labelStyle: const TextStyle(color: Colors.grey),
              valueStyle: const TextStyle(fontWeight: FontWeight.bold),
            );
          }),
          Divider(color: theme.dividerColor),
          _row(
            'Subtotal',
            '฿${subtotal}',
            labelStyle: const TextStyle(color: Colors.grey),
            valueStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (discount > 0)
            _row('Discount (Coins)', '-฿${discount}',
                labelStyle: TextStyle(color: primary),
                valueStyle:
                    TextStyle(color: primary, fontWeight: FontWeight.bold)),
          Divider(color: theme.dividerColor),
          _row('Total', '฿${total}',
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
  final int totalTickets;
  final int total;
  final int discount;
  final VoidCallback onProceed;

  const TicketBottomBar({
    super.key,
    required this.totalTickets,
    required this.total,
    required this.discount,
    required this.onProceed,
  });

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
                            '฿${total}',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: primary,
                            ),
                          ),
                          if (discount > 0)
                            Text(
                              'You saved ฿$discount',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onProceed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          'Proceed to Payment',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.black),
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
