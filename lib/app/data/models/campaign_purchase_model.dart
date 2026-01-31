enum PurchaseState {
  idle,
  creatingPurchase,
  creatingStripeIntent,
  initializingSheet,
  presentingSheet,
  confirming, // polling backend
  success,
  failed,
}

class PurchaseAttempt {
  PurchaseAttempt({
    required this.idempotencyKey,
    required this.campaignId,
    required this.ticketId,
    required this.uctId,
    required this.txId,
    required this.createdAt,
  });

  final String idempotencyKey;
  final String campaignId;
  final String ticketId;
  final String uctId;
  final String txId;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'idempotencyKey': idempotencyKey,
        'campaignId': campaignId,
        'ticketId': ticketId,
        'uctId': uctId,
        'txId': txId,
        'createdAt': createdAt.toIso8601String(),
      };
}
