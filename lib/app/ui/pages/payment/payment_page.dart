import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/controllers/payment_controller.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class PaymentPage extends GetView<PaymentController> {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Obx(() {
        if (controller.status.value == PaymentStatus.completed) {
          return _successView(primary);
        }

        return Stack(children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 32),
            child: Column(
              children: [
                PaymentHeader(),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      PaymentTimer(
                        time: controller.formattedTime,
                      ),
                      const SizedBox(height: 16),
                      _orderSummary(context),
                      const SizedBox(height: 16),
                      PaymentMethodSelector(
                        selected: controller.method.value,
                        onSelect: (m) => controller.method.value = m,
                      ),
                      const SizedBox(height: 16),
                      if (controller.method.value == PaymentMethod.card)
                        CardPaymentForm(controller: controller)
                      else
                        const QrPaymentSection(),
                      const SizedBox(height: 16),
                      PaymentInstruction(
                        method: controller.method.value,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: controller.status.value ==
                                          PaymentStatus.checking ||
                                      (controller.method.value ==
                                              PaymentMethod.card &&
                                          !controller.isCardValid)
                                  ? null
                                  : controller.submitPayment,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(999)),
                              ),
                              child: Text(
                                controller.status.value ==
                                        PaymentStatus.checking
                                    ? 'Processing...'
                                    : controller.method.value ==
                                            PaymentMethod.card
                                        ? 'Pay Now'
                                        : 'Check Payment Status',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () => Get.back(),
                        child: const Text('Cancel Payment'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ]);
      }),
    );
  }

  Widget _orderSummary(BuildContext context) {
    final data = controller.paymentData;
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.brightness == Brightness.dark
            ? Colors.grey.shade900
            : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Summary',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          Text("Item Name Here"),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Amount'),
              Text(
                '฿${data['totalAmount']}',
                style: TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold, color: primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _successView(Color primary) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(color: primary, shape: BoxShape.circle),
            child: const Icon(Icons.check, size: 48, color: Colors.black),
          ),
          const SizedBox(height: 16),
          const Text(
            'Payment Successful!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Text(
            ' Redirecting to confirmation...',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class PaymentHeader extends StatelessWidget {
  const PaymentHeader({super.key});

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
                const Text('Payment',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("Complete your booking",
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

class PaymentTimer extends StatelessWidget {
  final String time;

  const PaymentTimer({super.key, required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.redAccent),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.clock, color: Colors.redAccent),
          const SizedBox(width: 12),
          Text(
            time,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.redAccent),
          ),
        ],
      ),
    );
  }
}

class PaymentMethodSelector extends StatelessWidget {
  final PaymentMethod selected;
  final ValueChanged<PaymentMethod> onSelect;

  const PaymentMethodSelector({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    Widget button(
      PaymentMethod method,
      IconData icon,
      String label,
    ) {
      final active = selected == method;

      return GestureDetector(
        onTap: () => onSelect(method),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: active
                ? primary
                : isDark
                    ? Colors.grey.shade800
                    : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 20,
                  color: active
                      ? Colors.black
                      : theme.textTheme.bodyMedium!.color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.black : null,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.brightness == Brightness.dark
            ? Colors.grey.shade900
            : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Select Payment Method',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          Row(
            children: [
              button(PaymentMethod.card, LucideIcons.creditCard, 'Credit Card'),
              const SizedBox(width: 12),
              button(PaymentMethod.qr, LucideIcons.qrCode, 'QR Code'),
            ],
          ),
        ],
      ),
    );
  }
}

class CardPaymentForm extends StatelessWidget {
  final PaymentController controller;

  const CardPaymentForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isDark = theme.brightness == Brightness.dark;

    InputDecoration deco(String label, {String? hint}) => InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: isDark ? Colors.grey.shade800 : Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primary),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Card Payment',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 16),
          TextField(
            onChanged: (v) => controller.cardNumber.value = v,
            keyboardType: TextInputType.number,
            decoration: deco('Card Number', hint: '1234 5678 9012 3456'),
          ),
          const SizedBox(height: 12),
          TextField(
            onChanged: (v) => controller.cardHolder.value = v.toUpperCase(),
            decoration: deco('Cardholder Name', hint: 'JOHN DOE'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (v) => controller.expiryDate.value = v,
                  keyboardType: TextInputType.number,
                  decoration: deco('Expiry Date', hint: 'MM/YY'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  onChanged: (v) => controller.cvv.value = v,
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  decoration: deco('CVV', hint: '123'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: primary.withOpacity(0.1),
            ),
            child: const Text(
              '🔒 Payment secured by 2C2P. Card data is encrypted and never stored.',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class QrPaymentSection extends StatelessWidget {
  const QrPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.brightness == Brightness.dark
            ? Colors.grey.shade900
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text(
            'Scan QR Code to Pay',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Image.asset(
              'assets/images/mock_qr.png', // 🔁 เปลี่ยนเป็น QR จาก backend
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Scan this QR code with your mobile banking app',
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
              onPressed: () {
                //
              },
              style: TextButton.styleFrom(
                textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                foregroundColor: theme.colorScheme.primary,
              ),
              icon: const Icon(LucideIcons.download),
              label: const Text('Save QR Code')),
        ],
      ),
    );
  }
}

class PaymentInstruction extends StatelessWidget {
  final PaymentMethod method;

  const PaymentInstruction({super.key, required this.method});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    List<String> steps = method == PaymentMethod.card
        ? [
            'Enter your card details in the form above',
            'Verify the payment amount',
            'Click "Pay Now" to process your payment',
            'Your card will be charged through 2C2P secure gateway',
            'Wait for payment confirmation',
          ]
        : [
            'Open your mobile banking app',
            'Select "QR Payment" or "Scan to Pay"',
            'Scan the QR code above',
            'Verify the amount and confirm payment',
            'Payment will be auto-verified by 2C2P system',
          ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey.shade900
            : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Payment Instructions',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          ...steps.asMap().entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${e.key + 1}.',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: primary),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(e.value)),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
