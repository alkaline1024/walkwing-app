import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

// Repository to handle content-related data fetching (Introductions, Terms and Conditions)
class CampaignRepository {
  CampaignRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  Future<Result<List<CampaignPublicViewWithMeta>>> getCampaigns({
    String? campaignType,
    String? province,
  }) async {
    final response = await _api.apiV1CampaignsGet(
      campaignType: campaignType,
      province: province,
    );
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      if (response.statusCode == 404) {
        logger.t(
          'No campaigns (404) - returning empty list',
        );
        return const Result.ok([]);
      }
      return Result.error(Exception(response.error ?? 'Failed to fetch campaigns'));
    }
  }

  Future<Result<CampaignPublicViewWithMeta>> getCampaignById(
    String campaignId,
  ) async {
    final response =
        await _api.apiV1CampaignsCampaignIdGet(campaignId: campaignId);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      return Result.error(Exception('Failed to fetch campaign details'));
    }
  }

  Future<Result<List<CampaignMissionPublicViewWithProgress>>>
      getCampaignMissions(
    String campaignId,
  ) async {
    final response = await _api.apiV1CampaignsCampaignIdCampaignMissionsGet(
        campaignId: campaignId);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      if (response.statusCode == 404) {
        logger.t(
          'No missions for campaign $campaignId (404) - returning empty list',
        );
        return const Result.ok([]);
      }
      return Result.error(Exception('Failed to fetch campaign missions'));
    }
  }

  Future<Result<CampaignMissionPublicViewWithProgress>> getCampaignMissionById(
    String campaignId,
    String missionId,
  ) async {
    final response =
        await _api.apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdGet(
      campaignId: campaignId,
      campaignMissionId: missionId,
    );
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      return Result.error(
          Exception('Failed to fetch campaign mission details'));
    }
  }

  Future<Result<List<CampaignTicketPublicView>>> getCampaignTickets(
    String campaignId,
  ) async {
    final response = await _api.apiV1CampaignsCampaignIdCampaignTicketsGet(
        campaignId: campaignId);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      if (response.statusCode == 404) {
        logger.t(
          'No campaign tickets for campaign $campaignId (404) - returning empty list',
        );
        return const Result.ok([]);
      }
      return Result.error(Exception('Failed to fetch campaign tickets'));
    }
  }

  Future<Result<UserCampaignProgressPublicView>> joinFreeCampaign(
    String campaignId,
  ) async {
    final response =
        await _api.apiV1CampaignsCampaignIdJoinFreePost(campaignId: campaignId);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      return Result.error(
          Exception(response.error ?? 'Failed to join free campaign'));
    }
  }

  // Get user campaign progress
  Future<Result<UserCampaignProgressPublicView>> getUserCampaignProgress(
    String campaignId,
  ) async {
    final response = await _api.apiV1CampaignsCampaignIdUserCampaignProgressGet(
        campaignId: campaignId);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      if (response.statusCode == 404) {
        return Result.error(Exception('User has not joined this campaign'));
      }
      return Result.error(
          Exception(response.error ?? 'Failed to join free campaign'));
    }
  }

  // ! Mission: QR Scan

  Future<Result<void>> submitScanQrMission({
    required String campaignId,
    required String missionId,
    required String qrCode,
    required double latitude,
    required double longitude,
  }) async {
    final response = await _api
        .apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdScanPost(
      campaignId: campaignId,
      campaignMissionId: missionId,
      body: ScanQrCampaignMissionBody(
        latitude: latitude,
        longitude: longitude,
        qrLocationId: qrCode,
      ),
    );
    if (response.isSuccessful) {
      return const Result.ok(null);
    } else {
      return Result.error(
          Exception(response.error ?? 'Failed to submit QR scan'));
    }
  }

  // ! Mission: Question

  Future<Result<void>> submitAnswerMission({
    required String campaignId,
    required String missionId,
    required String answer,
  }) async {
    final response = await _api
        .apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdSubmitAnswerPost(
      campaignId: campaignId,
      campaignMissionId: missionId,
      body: SubmitAnswerCampaignMissionBody(
        answer: answer,
      ),
    );
    if (response.isSuccessful) {
      return const Result.ok(null);
    } else {
      return Result.error(Exception('Failed to submit question answer'));
    }
  }

  // ! Reward: Claim campaign reward

  Future<Result<List<ClaimedCampaignReward>>> claimCampaignReward({
    required String campaignId,
  }) async {
    final response = await _api.apiV1CampaignsCampaignIdClaimRewardsPost(
        campaignId: campaignId);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      return Result.error(
          Exception(response.error ?? 'Failed to claim campaign reward'));
    }
  }

  // ! Campaign Highlight: Get campaign highlights

  Future<Result<List<HighlightPublicView>>> getCampaignHighlights() async {
    final response = await _api.apiV1HighlightsGet(
        highlightType: ApiV1HighlightsGetHighlightType.campaign);
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      if (response.statusCode == 404) {
        logger.t(
          'No campaign highlights (404) - returning empty list',
        );
        return const Result.ok([]);
      }
      return Result.error(Exception('Failed to fetch campaign highlights'));
    }
  }
}
