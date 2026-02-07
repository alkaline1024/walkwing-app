import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

import 'package:walkwing/l10n/generated/app_localizations.dart';

class WalletTransactionItem extends StatelessWidget {
  const WalletTransactionItem({
    super.key,
    required this.transaction,
    required this.isCarbon,
  });

  final WalletTransaction transaction;
  final bool isCarbon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final amount = isCarbon ? transaction.carbonPoint : transaction.point;

    final isNegative = amount < 0;
    final amountColor = isNegative ? theme.colorScheme.error : theme.colorScheme.primary;
    final iconBgColor = isNegative ? theme.colorScheme.error.withValues(alpha: 0.15) : theme.colorScheme.primary.withValues(alpha: 0.15);
    final amountPrefix = isNegative ? '' : '+';

    // icon
    final IconData icon = switch (transaction.transactionType) {
      WalletTransactionTransactionType.mintStepTransactionPoint => LucideIcons.footprints,
      WalletTransactionTransactionType.purchaseShopItem => LucideIcons.shoppingBag,
      WalletTransactionTransactionType.purchaseGashaponMachine => LucideIcons.gift,
      _ => LucideIcons.circleDollarSign,
    };

    // title
    final String title = switch (transaction.transactionType) {
      WalletTransactionTransactionType.mintStepTransactionPoint => l10n.transactionMintStep,
      WalletTransactionTransactionType.purchaseShopItem => l10n.transactionShop,
      WalletTransactionTransactionType.purchaseGashaponMachine => l10n.transactionGashapon,
      _ => l10n.transactionCoinList,
    };

    // subtitle
    final String subtitle = switch (transaction.transactionType) {
      WalletTransactionTransactionType.mintStepTransactionPoint => l10n.transactionSubtitleStep,
      _ => l10n.transactionSubtitleSuccess,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: theme.colorScheme.onSurface,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  DateFormat('dd MMM yyyy, HH:mm').format(transaction.createdDate.toLocal()),
                  style: TextStyle(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          
          Text(
            '$amountPrefix${NumberFormat('#,###.##').format(amount)}',
            style: TextStyle(
              color: amountColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
