import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

class CampaignPurchaseRepository {
  CampaignPurchaseRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  Future<Result<CreatePurchaseResponse?>> createPurchase({
    required String campaignId,
    required String campaignTicketId,
    required String idempotencyKey,
  }) async {
    final res =
        await _api.apiV1CampaignsCampaignIdTicketsCampaignTicketIdPurchasePost(
            campaignId: campaignId,
            campaignTicketId: campaignTicketId,
            xIdempotencyKey: idempotencyKey,
            body: CreatePurchaseBody(
              // TODO: Add souvenir note input in the UI and pass it here
              souvenirNote: '',
            ));
    if (res.isSuccessful && res.body != null) {
      return Result.ok(res.body!);
    } else {
      return Result.error(Exception('Failed to create purchase: ${res.error}'));
    }
  }

  Future<Result<CreateStripePaymentIntentResponse>> createStripeIntent({
    required String txId,
  }) async {
    final res =
        await _api.apiV1CampaignsPaymentTransactionsTxIdStripePaymentIntentPost(
      txId: txId,
    );
    if (res.isSuccessful && res.body != null) {
      return Result.ok(res.body!);
    } else {
      return Result.error(
          Exception('Failed to create stripe intent: ${res.error}'));
    }
  }

  Future<Result<PurchaseStatusResponse>> getPurchaseStatus({
    required String uctId,
  }) async {
    final res = await _api.apiV1CampaignsPurchasesUserCampaignTicketIdGet(
      userCampaignTicketId: uctId,
    );
    if (res.isSuccessful && res.body != null) {
      return Result.ok(res.body!);
    } else {
      return Result.error(
          Exception('Failed to get purchase status: ${res.error}'));
    }
  }

  Future<Result<bool>> cancelPurchase({
    required String uctId,
  }) async {
    final res =
        await _api.apiV1CampaignsPurchasesUserCampaignTicketIdCancelPost(
            userCampaignTicketId: uctId);
    if (res.isSuccessful) {
      return Result.ok(true);
    } else {
      return Result.error(Exception('Failed to cancel purchase: ${res.error}'));
    }
  }
}
