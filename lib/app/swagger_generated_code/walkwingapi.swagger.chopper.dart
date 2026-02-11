// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'walkwingapi.swagger.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$Walkwingapi extends Walkwingapi {
  _$Walkwingapi([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = Walkwingapi;

  @override
  Future<Response<dynamic>> _get() {
    final Uri $url = Uri.parse('/');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _privacyPolicyGet() {
    final Uri $url = Uri.parse('/privacy-policy');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<TagPublicView>>> _apiV1TagsProfileGet() {
    final Uri $url = Uri.parse('/api/v1/tags/profile');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<TagPublicView>, TagPublicView>($request);
  }

  @override
  Future<Response<List<Introduction>>> _apiV1IntroductionsGet() {
    final Uri $url = Uri.parse('/api/v1/introductions');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<Introduction>, Introduction>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1IntroductionsIntroductionIdImageFileGet(
      {required String? introductionId}) {
    final Uri $url =
        Uri.parse('/api/v1/introductions/${introductionId}/image-file');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1IntroductionsIntroductionIdVideoFileGet(
      {required String? introductionId}) {
    final Uri $url =
        Uri.parse('/api/v1/introductions/${introductionId}/video-file');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<CampaignPublicViewWithMeta>>> _apiV1CampaignsGet({
    String? campaignType,
    String? province,
  }) {
    final Uri $url = Uri.parse('/api/v1/campaigns');
    final Map<String, dynamic> $params = <String, dynamic>{
      'campaign_type': campaignType,
      'province': province,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<List<CampaignPublicViewWithMeta>,
        CampaignPublicViewWithMeta>($request);
  }

  @override
  Future<Response<CampaignPublicViewWithMeta>> _apiV1CampaignsCampaignIdGet(
      {required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client
        .send<CampaignPublicViewWithMeta, CampaignPublicViewWithMeta>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1CampaignsCampaignIdCampaignImageGet(
      {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/${campaignId}/campaign-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1CampaignsCampaignIdBannerImageGet(
      {required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<UserCampaignProgressPublicView>>
      _apiV1CampaignsCampaignIdJoinFreePost({required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}/join-free');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<UserCampaignProgressPublicView,
        UserCampaignProgressPublicView>($request);
  }

  @override
  Future<Response<SignInResponse>> _apiV1AuthSignInPost(
      {required SignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<SignInResponse, SignInResponse>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthSignInGoogleGet() {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/google');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CampaignMissionPublicViewWithProgress>>
      _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdGet({
    required String? campaignId,
    required String? campaignMissionId,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/campaigns/${campaignId}/campaign-missions/${campaignMissionId}');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<CampaignMissionPublicViewWithProgress,
        CampaignMissionPublicViewWithProgress>($request);
  }

  @override
  Future<Response<UserCampaignMissionProgressPublicView>>
      _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdScanPost({
    required String? campaignId,
    required String? campaignMissionId,
    required ScanQrCampaignMissionBody? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/campaigns/${campaignId}/campaign-missions/${campaignMissionId}/scan');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserCampaignMissionProgressPublicView,
        UserCampaignMissionProgressPublicView>($request);
  }

  @override
  Future<Response<UserCampaignMissionProgressPublicView>>
      _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdSubmitAnswerPost({
    required String? campaignId,
    required String? campaignMissionId,
    required SubmitAnswerCampaignMissionBody? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/campaigns/${campaignId}/campaign-missions/${campaignMissionId}/submit-answer');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
      body: $body,
    );
    return client.send<UserCampaignMissionProgressPublicView,
        UserCampaignMissionProgressPublicView>($request);
  }

  @override
  Future<Response<UserCampaignProgressPublicView>>
      _apiV1CampaignsCampaignIdUserCampaignProgressGet(
          {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/${campaignId}/user-campaign-progress');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserCampaignProgressPublicView,
        UserCampaignProgressPublicView>($request);
  }

  @override
  Future<Response<List<ClaimedCampaignReward>>>
      _apiV1CampaignsCampaignIdClaimRewardsPost({required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}/claim-rewards');
    final Request $request = Request(
      'POST',
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client
        .send<List<ClaimedCampaignReward>, ClaimedCampaignReward>($request);
  }

  @override
  Future<Response<CustomizedPageStepTransaction>>
      _apiV1HealthsHealthTrackerIdTransactionsGet({
    required String? healthTrackerId,
    String? startedDate,
    String? endedDate,
    int? page,
    int? size,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/healths/${healthTrackerId}/transactions');
    final Map<String, dynamic> $params = <String, dynamic>{
      'started_date': startedDate,
      'ended_date': endedDate,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageStepTransaction,
        CustomizedPageStepTransaction>($request);
  }

  @override
  Future<Response<StepTransaction>>
      _apiV1HealthsHealthTrackerIdTransactionsPost({
    required String? healthTrackerId,
    required CreateStepTransaction? body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/healths/${healthTrackerId}/transactions');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
      body: $body,
    );
    return client.send<StepTransaction, StepTransaction>($request);
  }

  @override
  Future<Response<CustomizedPageDailyStepTransaction>>
      _apiV1HealthsHealthTrackerIdTransactionsDailyGet({
    required String? healthTrackerId,
    int? page,
    int? size,
    String? startedDate,
    String? endedDate,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/healths/${healthTrackerId}/transactions/daily');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
      'started_date': startedDate,
      'ended_date': endedDate,
    };
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageDailyStepTransaction,
        CustomizedPageDailyStepTransaction>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthForgotPasswordPost(
      {required RequestForgotPasswordEmail? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/forgot-password');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthVerifyResetPasswordTokenPost(
      {required VerifyResetPasswordToken? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/verify-reset-password-token');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthResetPasswordPost(
      {required ResetPassword? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/reset-password');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<ChallengePublicView>>> _apiV1ChallengesGet() {
    final Uri $url = Uri.parse('/api/v1/challenges');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<List<ChallengePublicView>, ChallengePublicView>($request);
  }

  @override
  Future<Response<ChallengeWithJoinedTeam>> _apiV1ChallengesChallengeIdGet(
      {required String? challengeId}) {
    final Uri $url = Uri.parse('/api/v1/challenges/${challengeId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<ChallengeWithJoinedTeam, ChallengeWithJoinedTeam>($request);
  }

  @override
  Future<Response<List<GashaponMachinePublicView>>> _apiV1GashaponMachinesGet({
    String? challengeId,
    String? name,
    String? status,
    String? pointType,
    String? orderBy,
  }) {
    final Uri $url = Uri.parse('/api/v1/gashapon-machines');
    final Map<String, dynamic> $params = <String, dynamic>{
      'challenge_id': challengeId,
      'name': name,
      'status': status,
      'point_type': pointType,
      'order_by': orderBy,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<GashaponMachinePublicView>,
        GashaponMachinePublicView>($request);
  }

  @override
  Future<Response<GashaponMachinePublicView>>
      _apiV1GashaponMachinesGashaponMachineIdGet(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/gashapon-machines/${gashaponMachineId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<GashaponMachinePublicView, GashaponMachinePublicView>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1GashaponMachinesGashaponMachineIdGashaponMachineImageGet(
          {required String? gashaponMachineId}) {
    final Uri $url = Uri.parse(
        '/api/v1/gashapon-machines/${gashaponMachineId}/gashapon-machine-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<ChallengeTeamProgressPublicView>,
        ChallengeTeamProgressPublicView>($request);
  }

  @override
  Future<Response<List<GashaponRewardWithChancePercentagePublicView>>>
      _apiV1GashaponMachinesGashaponMachineIdRewardsGet(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/gashapon-machines/${gashaponMachineId}/rewards');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<GashaponRewardWithChancePercentagePublicView>,
        GashaponRewardWithChancePercentagePublicView>($request);
  }

  @override
  Future<Response<UserGashaponRewardPublicView>>
      _apiV1GashaponMachinesGashaponMachineIdPurchasePost(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/gashapon-machines/${gashaponMachineId}/purchase');
    final Request $request = Request(
      'POST',
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponRewardPublicView,
        UserGashaponRewardPublicView>($request);
  }

  @override
  Future<Response<UserGashaponRewardPublicView>>
      _apiV1GashaponMachinesGashaponMachineIdRollPost(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/gashapon-machines/${gashaponMachineId}/roll');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponRewardPublicView,
        UserGashaponRewardPublicView>($request);
  }

  @override
  Future<Response<CreatePurchaseResponse>>
      _apiV1CampaignsCampaignIdTicketsCampaignTicketIdPurchasePost({
    required String? campaignId,
    required String? campaignTicketId,
    String? xIdempotencyKey,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/campaigns/${campaignId}/tickets/${campaignTicketId}/purchase');
    final Map<String, String> $headers = {
      if (xIdempotencyKey != null) 'X-Idempotency-Key': xIdempotencyKey,
    };
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      headers: $headers,
    );
    return client
        .send<CreatePurchaseResponse, CreatePurchaseResponse>($request);
  }

  @override
  Future<Response<CreateStripePaymentIntentResponse>>
      _apiV1CampaignsPaymentTransactionsTxIdStripePaymentIntentPost(
          {required String? txId}) {
    final Uri $url = Uri.parse(
        '/api/v1/campaigns/payment-transactions/${txId}/stripe/payment-intent');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<CreateStripePaymentIntentResponse,
        CreateStripePaymentIntentResponse>($request);
  }

  @override
  Future<Response<PurchaseStatusResponse>>
      _apiV1CampaignsPurchasesUserCampaignTicketIdGet(
          {required String? userCampaignTicketId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/purchases/${userCampaignTicketId}');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client
        .send<PurchaseStatusResponse, PurchaseStatusResponse>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1CampaignsPurchasesUserCampaignTicketIdCancelPost(
          {required String? userCampaignTicketId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/purchases/${userCampaignTicketId}/cancel');
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1GashaponItemsGashaponItemIdGashaponItemImageGet(
          {required String? gashaponItemId}) {
    final Uri $url = Uri.parse(
        '/api/v1/gashapon-items/${gashaponItemId}/gashapon-item-image');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<Banner>>> _apiV1BannersGet() {
    final Uri $url = Uri.parse('/api/v1/banners');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<Banner>, Banner>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BannersBannerIdBannerImageGet(
      {required String? bannerId}) {
    final Uri $url = Uri.parse('/api/v1/banners/${bannerId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageTag>> _apiV1BackOfficeTagsGet({
    required String? tagType,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/tags');
    final Map<String, dynamic> $params = <String, dynamic>{
      'tag_type': tagType,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<CustomizedPageTag, CustomizedPageTag>($request);
  }

  @override
  Future<Response<Tag>> _apiV1BackOfficeTagsPost(
      {required CreateOrUpdateTag? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/tags');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Tag, Tag>($request);
  }

  @override
  Future<Response<Tag>> _apiV1BackOfficeTagsTagIdGet({required String? tagId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/tags/${tagId}');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Tag, Tag>($request);
  }

  @override
  Future<Response<Tag>> _apiV1BackOfficeTagsTagIdPut({
    required String? tagId,
    required CreateOrUpdateTag? body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/tags/${tagId}');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Tag, Tag>($request);
  }

  @override
  Future<Response<Tag>> _apiV1BackOfficeTagsTagIdDelete(
      {required String? tagId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/tags/${tagId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Tag, Tag>($request);
  }

  @override
  Future<Response<CustomizedPageIntroduction>>
      _apiV1BackOfficeIntroductionsGet({
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/introductions');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageIntroduction, CustomizedPageIntroduction>($request);
  }

  @override
  Future<Response<Introduction>> _apiV1BackOfficeIntroductionsPost(
      {required BodyCreateIntroductionApiV1BackOfficeIntroductionsPost body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/introductions');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateIntroductionApiV1BackOfficeIntroductionsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Introduction, Introduction>($request);
  }

  @override
  Future<Response<Introduction>> _apiV1BackOfficeIntroductionsIntroductionIdGet(
      {required String? introductionId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/introductions/${introductionId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Introduction, Introduction>($request);
  }

  @override
  Future<Response<Introduction>>
      _apiV1BackOfficeIntroductionsIntroductionIdPut({
    required String? introductionId,
    required BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut
        body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/introductions/${introductionId}');
    final List<PartValue> $parts = <PartValue>[
      PartValue<
          BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Introduction, Introduction>($request);
  }

  @override
  Future<Response<Introduction>>
      _apiV1BackOfficeIntroductionsIntroductionIdDelete(
          {required String? introductionId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/introductions/${introductionId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Introduction, Introduction>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeIntroductionsIntroductionIdImageFileGet(
          {required String? introductionId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/introductions/${introductionId}/image-file');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeIntroductionsIntroductionIdVideoFileGet(
          {required String? introductionId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/introductions/${introductionId}/video-file');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageGashaponItem>>
      _apiV1BackOfficeGashaponItemsGet({
    String? name,
    String? itemFormat,
    String? itemType,
    String? deliveryMethod,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-items');
    final Map<String, dynamic> $params = <String, dynamic>{
      'name': name,
      'item_format': itemFormat,
      'item_type': itemType,
      'delivery_method': deliveryMethod,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageGashaponItem, CustomizedPageGashaponItem>($request);
  }

  @override
  Future<Response<GashaponItem>> _apiV1BackOfficeGashaponItemsPost(
      {required BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-items');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<GashaponItem, GashaponItem>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeGashaponItemsListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-items/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<GashaponItem>> _apiV1BackOfficeGashaponItemsGashaponItemIdGet(
      {required String? gashaponItemId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-items/${gashaponItemId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponItem, GashaponItem>($request);
  }

  @override
  Future<Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdPut({
    required String? campaignId,
    bool? deleteBannerImage,
    required BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns/${campaignId}');
    final Map<String, dynamic> $params = <String, dynamic>{
      'delete_banner_image': deleteBannerImage
    };
    final List<PartValue> $parts = <PartValue>[
      PartValue<
          BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
      parameters: $params,
      parameters: $params,
    );
    return client.send<GashaponItem, GashaponItem>($request);
  }

  @override
  Future<Response<GashaponItem>>
      _apiV1BackOfficeGashaponItemsGashaponItemIdDelete(
          {required String? gashaponItemId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-items/${gashaponItemId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponItem, GashaponItem>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeGashaponItemsGashaponItemIdGashaponItemImageGet(
          {required String? gashaponItemId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/gashapon-items/${gashaponItemId}/gashapon-item-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeCampaignsCampaignIdBannerImageGet(
      {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/campaigns/${campaignId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<CampaignUserRole>>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesGet(
          {required String? campaignId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-user-roles');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<CampaignUserRole>, CampaignUserRole>($request);
  }

  @override
  Future<Response<CampaignUserRole>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesPost({
    required String? campaignId,
    required CreateOrUpdateCampaignUserRole? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/user-gashapon-rewards/${userGashaponRewardId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponReward, UserGashaponReward>($request);
  }

  @override
  Future<Response<UserGashaponReward>>
      _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoPut({
    required String? userGashaponRewardId,
    required EditShippingInfo? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/user-gashapon-rewards/${userGashaponRewardId}/shipping-info');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserGashaponReward, UserGashaponReward>($request);
  }

  @override
  Future<Response<UserGashaponReward>>
      _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoDelete(
          {required String? userGashaponRewardId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/user-gashapon-rewards/${userGashaponRewardId}/shipping-info');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponReward, UserGashaponReward>($request);
  }

  @override
  Future<Response<CustomizedPageUser>> _apiV1BackOfficeUsersGet({
    String? username,
    String? name,
    String? email,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/users');
    final Map<String, dynamic> $params = <String, dynamic>{
      'username': username,
      'name': name,
      'email': email,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageUser, CustomizedPageUser>($request);
  }

  @override
  Future<Response<User>> _apiV1BackOfficeUsersPost({required SignUp? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/users');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<CampaignMission>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdGet({
    required String? campaignId,
    required String? campaignMissionId,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-missions/${campaignMissionId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<CampaignMission, CampaignMission>($request);
  }

  @override
  Future<Response<CampaignMission>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdPut({
    required String? campaignId,
    required String? campaignMissionId,
    required CreateOrUpdateCampaignMission? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-missions/${campaignMissionId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<SignUp, SignUp>($request);
  }

  @override
  Future<Response<User>> _apiV1BackOfficeUsersUserIdDelete(
      {required String? userId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/users/${userId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeRedeemScanPost(
      {required RedeemWithScan? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/redeem/scan');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeRedeemCodePost(
      {required RedeemWithCode? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/redeem/code');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeExportsStepTransactionsGet({
    String? startedDate,
    String? endedDate,
    List<dynamic>? userIds,
    List<dynamic>? challengeIds,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/exports/step-transactions');
    final Map<String, dynamic> $params = <String, dynamic>{
      'started_date': startedDate,
      'ended_date': endedDate,
      'user_ids': userIds,
      'challenge_ids': challengeIds,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageHighlight>> _apiV1BackOfficeHighlightsGet({
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageHighlight, CustomizedPageHighlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsPost(
      {required CreateOrUpdateHighlight? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdGet(
      {required Object? highlightId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights/${highlightId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdPut({
    required String? highlightId,
    required CreateOrUpdateHighlight? body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights/${highlightId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdDelete(
      {required String? highlightId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights/${highlightId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<CampaignTicket, CampaignTicket>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeCampaignsCampaignIdDashboardGet(
      {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/campaigns/${campaignId}/dashboard');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageShop>> _apiV1BackOfficeShopsGet({
    String? orderBy,
    String? name,
    String? status,
    String? category,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/shops');
    final Map<String, dynamic> $params = <String, dynamic>{
      'order_by': orderBy,
      'name': name,
      'status': status,
      'category': category,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageShop, CustomizedPageShop>($request);
  }

  @override
  Future<Response<Shop>> _apiV1BackOfficeShopsPost(
      {required BodyCreateShopApiV1BackOfficeShopsPost body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/shops');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateShopApiV1BackOfficeShopsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Shop, Shop>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeShopsListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/shops/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<ShopWithRoles>> _apiV1BackOfficeShopsShopIdGet(
      {required String? shopId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/shops/${shopId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<ShopWithRoles, ShopWithRoles>($request);
  }

  @override
  Future<Response<Shop>> _apiV1BackOfficeShopsShopIdPut({
    required String? shopId,
    bool? deleteShopImage,
    bool? deleteShopItemCatalog,
    required BodyUpdateShopApiV1BackOfficeShopsShopIdPut body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/shops/${shopId}');
    final Map<String, dynamic> $params = <String, dynamic>{
      'delete_shop_image': deleteShopImage,
      'delete_shop_item_catalog': deleteShopItemCatalog,
    };
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUpdateShopApiV1BackOfficeShopsShopIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
      parameters: $params,
    );
    return client.send<Shop, Shop>($request);
  }

  @override
  Future<Response<Shop>> _apiV1BackOfficeShopsShopIdDelete(
      {required String? shopId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/shops/${shopId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Shop, Shop>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeShopsShopIdShopImageGet(
      {required String? shopId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeShopsShopIdShopItemCatalogGet(
      {required String? shopId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-item-catalog');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageShopItem>>
      _apiV1BackOfficeShopsShopIdShopItemsGet({
    required String? shopId,
    String? name,
    String? pointType,
    String? status,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-items');
    final Map<String, dynamic> $params = <String, dynamic>{
      'name': name,
      'point_type': pointType,
      'status': status,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageShopItem, CustomizedPageShopItem>($request);
  }

  @override
  Future<Response<ShopItem>> _apiV1BackOfficeShopsShopIdShopItemsPost({
    required String? shopId,
    required BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-items');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<ShopItem, ShopItem>($request);
  }

  @override
  Future<Response<List<ShopItemListItem>>>
      _apiV1BackOfficeShopsShopIdShopItemsListGet({required String? shopId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-items/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<ShopItemListItem>, ShopItemListItem>($request);
  }

  @override
  Future<Response<CustomizedPageUserShopItem>>
      _apiV1BackOfficeShopsShopIdUserShopItemsGet({
    required String? shopId,
    String? orderBy,
    bool? shippingInfoExists,
    String? username,
    String? shopItemId,
    int? page,
    int? size,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/user-shop-items');
    final Map<String, dynamic> $params = <String, dynamic>{
      'order_by': orderBy,
      'shipping_info_exists': shippingInfoExists,
      'username': username,
      'shop_item_id': shopItemId,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageUserShopItem, CustomizedPageUserShopItem>($request);
  }

  @override
  Future<Response<UserShopItem>>
      _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdGet({
    required String? userShopItemId,
    required String? shopId,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/shops/${shopId}/user-shop-items/${userShopItemId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<UserShopItem, UserShopItem>($request);
  }

  @override
  Future<Response<UserShopItem>>
      _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoPut({
    required String? userShopItemId,
    required String? shopId,
    required EditShippingInfo? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/shops/${shopId}/user-shop-items/${userShopItemId}/shipping-info');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserShopItem, UserShopItem>($request);
  }

  @override
  Future<Response<UserShopItem>>
      _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoDelete({
    required String? userShopItemId,
    required String? shopId,
    required EditShippingInfo? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/shops/${shopId}/user-shop-items/${userShopItemId}/shipping-info');
    final $body = body;
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserShopItem, UserShopItem>($request);
  }

  @override
  Future<Response<List<ShopUserRole>>>
      _apiV1BackOfficeShopsShopIdShopUserRolesGet({
    required String? shopId,
    String? role,
    String? username,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-user-roles');
    final Map<String, dynamic> $params = <String, dynamic>{
      'role': role,
      'username': username,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
      parameters: $params,
    );
    return client.send<List<ShopUserRole>, ShopUserRole>($request);
  }

  @override
  Future<Response<ShopUserRole>> _apiV1BackOfficeShopsShopIdShopUserRolesPost({
    required String? shopId,
    required CreateShopUserRole? body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/shops/${shopId}/shop-user-roles');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Challenge, Challenge>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeChallengesListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/challenges/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<Challenge>> _apiV1BackOfficeChallengesChallengeIdGet(
      {required String? challengeId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/challenges/${challengeId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Challenge, Challenge>($request);
  }

  @override
  Future<Response<Challenge>> _apiV1BackOfficeChallengesChallengeIdPut({
    required String? challengeId,
    required BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/challenges/${challengeId}');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Challenge, Challenge>($request);
  }

  @override
  Future<Response<Challenge>> _apiV1BackOfficeChallengesChallengeIdDelete(
      {required String? challengeId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/challenges/${challengeId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Challenge, Challenge>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeChallengesChallengeIdChallengeImageGet(
          {required String? challengeId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenges/${challengeId}/challenge-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeChallengesChallengeIdBannerImageGet(
      {required String? challengeId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/challenges/${challengeId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<GashaponMachine>>>
      _apiV1BackOfficeChallengesChallengeIdGashaponMachinesGet(
          {required String? challengeId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenges/${challengeId}/gashapon-machines');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<GashaponMachine>, GashaponMachine>($request);
  }

  @override
  Future<Response<List<ChallengeTeam>>>
      _apiV1BackOfficeChallengesChallengeIdChallengeTeamsGet(
          {required String? challengeId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenges/${challengeId}/challenge-teams');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<ChallengeTeam>, ChallengeTeam>($request);
  }

  @override
  Future<Response<ChallengeTeam>>
      _apiV1BackOfficeChallengesChallengeIdChallengeTeamsPost({
    required String? challengeId,
    required BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
        body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenges/${challengeId}/challenge-teams');
    final List<PartValue> $parts = <PartValue>[
      PartValue<
          BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<ChallengeTeam, ChallengeTeam>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeChallengesChallengeIdLeaderboardGet(
      {required String? challengeId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/challenges/${challengeId}/leaderboard');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<StepMission>> _apiV1BackOfficeSettingsDailyMissionGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/settings/daily-mission');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<StepMission, StepMission>($request);
  }

  @override
  Future<Response<StepMission>> _apiV1BackOfficeSettingsDailyMissionPut(
      {required CreateStepMission? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/settings/daily-mission');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<ShopUserRole, ShopUserRole>($request);
  }

  @override
  Future<Response<ShopUserRole>>
      _apiV1BackOfficeShopsShopIdShopUserRolesRoleIdDelete({
    required String? shopId,
    required String? roleId,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/shops/${shopId}/shop-user-roles/${roleId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<ShopUserRole, ShopUserRole>($request);
  }

  @override
  Future<Response<CustomizedPageGashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGet({
    String? challengeId,
    String? name,
    String? status,
    String? pointType,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-machines');
    final Map<String, dynamic> $params = <String, dynamic>{
      'challenge_id': challengeId,
      'name': name,
      'status': status,
      'point_type': pointType,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageGashaponMachine,
        CustomizedPageGashaponMachine>($request);
  }

  @override
  Future<Response<GashaponMachine>> _apiV1BackOfficeGashaponMachinesPost(
      {required BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost
          body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-machines');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeGashaponMachinesListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-machines/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<GashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGet(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-machines/${gashaponMachineId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<GashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdPut({
    required String? gashaponMachineId,
    bool? deleteGashaponMachineImage,
    required BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
        body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-machines/${gashaponMachineId}');
    final Map<String, dynamic> $params = <String, dynamic>{
      'delete_gashapon_machine_image': deleteGashaponMachineImage
    };
    final List<PartValue> $parts = <PartValue>[
      PartValue<
          BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
      parameters: $params,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<GashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdDelete(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-machines/${gashaponMachineId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponMachineImageGet(
          {required String? gashaponMachineId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/gashapon-machines/${gashaponMachineId}/gashapon-machine-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<GashaponRewardWithChancePercentage>>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet({
    required String? gashaponMachineId,
    String? name,
    String? orderBy,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/gashapon-machines/${gashaponMachineId}/gashapon-rewards');
    final Map<String, dynamic> $params = <String, dynamic>{
      'name': name,
      'order_by': orderBy,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<List<GashaponRewardWithChancePercentage>,
        GashaponRewardWithChancePercentage>($request);
  }

  @override
  Future<Response<GashaponRewardWithChancePercentage>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsPost({
    required String? gashaponMachineId,
    required CreateGashaponReward? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/gashapon-machines/${gashaponMachineId}/gashapon-rewards');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<GashaponRewardWithChancePercentage,
        GashaponRewardWithChancePercentage>($request);
  }

  @override
  Future<Response<List<GashaponReward>>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsListGet(
          {required String? gashaponMachineId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/gashapon-machines/${gashaponMachineId}/gashapon-rewards/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<GashaponReward>, GashaponReward>($request);
  }

  @override
  Future<Response<StepMission>> _apiV1BackOfficeSettingsDailyMissionGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/settings/daily-mission');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<StepMission, StepMission>($request);
  }

  @override
  Future<Response<StepMission>> _apiV1BackOfficeSettingsDailyMissionPut(
      {required CreateStepMission? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/settings/daily-mission');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<StepMission, StepMission>($request);
  }

  @override
  Future<Response<StepMission>>
      _apiV1BackOfficeSettingsDailyMissionSetupPost() {
    final Uri $url =
        Uri.parse('/api/v1/back-office/settings/daily-mission/setup');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<StepMission, StepMission>($request);
  }

  @override
  Future<Response<CustomizedPageGashaponItem>>
      _apiV1BackOfficeGashaponItemsGet({
    String? name,
    String? status,
    String? pointType,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-machines');
    final Map<String, dynamic> $params = <String, dynamic>{
      'challenge_id': challengeId,
      'name': name,
      'status': status,
      'point_type': pointType,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageGashaponMachine,
        CustomizedPageGashaponMachine>($request);
  }

  @override
  Future<Response<GashaponMachine>> _apiV1BackOfficeGashaponMachinesPost(
      {required BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost
          body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-machines');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeGashaponMachinesListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/gashapon-machines/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<GashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGet(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-machines/${gashaponMachineId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<GashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdPut({
    required String? gashaponMachineId,
    bool? deleteGashaponMachineImage,
    required BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
        body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-machines/${gashaponMachineId}');
    final Map<String, dynamic> $params = <String, dynamic>{
      'delete_gashapon_machine_image': deleteGashaponMachineImage
    };
    final List<PartValue> $parts = <PartValue>[
      PartValue<
          BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
      parameters: $params,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<GashaponMachine>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdDelete(
          {required String? gashaponMachineId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-machines/${gashaponMachineId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponMachine, GashaponMachine>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponMachineImageGet(
          {required String? gashaponMachineId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/gashapon-machines/${gashaponMachineId}/gashapon-machine-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageBanner>> _apiV1BackOfficeBannersGet({
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/banners');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageBanner, CustomizedPageBanner>($request);
  }

  @override
  Future<Response<Banner>> _apiV1BackOfficeBannersPost(
      {required BodyCreateBannerApiV1BackOfficeBannersPost body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/banners');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateBannerApiV1BackOfficeBannersPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Banner, Banner>($request);
  }

  @override
  Future<Response<Banner>> _apiV1BackOfficeBannersBannerIdGet(
      {required String? bannerId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/banners/${bannerId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Banner, Banner>($request);
  }

  @override
  Future<Response<Banner>> _apiV1BackOfficeBannersBannerIdPut({
    required String? bannerId,
    required BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/banners/${bannerId}');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Banner, Banner>($request);
  }

  @override
  Future<Response<Banner>> _apiV1BackOfficeBannersBannerIdDelete(
      {required String? bannerId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/banners/${bannerId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Banner, Banner>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeBannersBannerIdBannerImageGet(
      {required String? bannerId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/banners/${bannerId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeExportsStepTransactionsGet({
    String? startedDate,
    String? endedDate,
    List<dynamic>? userIds,
    List<dynamic>? challengeIds,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/exports/step-transactions');
    final Map<String, dynamic> $params = <String, dynamic>{
      'started_date': startedDate,
      'ended_date': endedDate,
      'user_ids': userIds,
      'challenge_ids': challengeIds,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageQrLocation>> _apiV1BackOfficeQrLocationsGet({
    String? name,
    String? shop,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/qr-locations');
    final Map<String, dynamic> $params = <String, dynamic>{
      'name': name,
      'shop': shop,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageQrLocation, CustomizedPageQrLocation>($request);
  }

  @override
  Future<Response<QrLocation>> _apiV1BackOfficeQrLocationsPost(
      {required BodyCreateQrLocationApiV1BackOfficeQrLocationsPost body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/qr-locations');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateQrLocationApiV1BackOfficeQrLocationsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<QrLocation, QrLocation>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeQrLocationsListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/qr-locations/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<QrLocation>> _apiV1BackOfficeQrLocationsQrLocationIdGet(
      {required String? qrLocationId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/qr-locations/${qrLocationId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<QrLocation, QrLocation>($request);
  }

  @override
  Future<Response<QrLocation>> _apiV1BackOfficeQrLocationsQrLocationIdPut({
    required String? qrLocationId,
    bool? deleteLocationImage,
    required BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/qr-locations/${qrLocationId}');
    final Map<String, dynamic> $params = <String, dynamic>{
      'delete_location_image': deleteLocationImage
    };
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
      parameters: $params,
    );
    return client.send<QrLocation, QrLocation>($request);
  }

  @override
  Future<Response<QrLocation>> _apiV1BackOfficeQrLocationsQrLocationIdDelete(
      {required String? qrLocationId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/qr-locations/${qrLocationId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<QrLocation, QrLocation>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeQrLocationsQrLocationIdLocationImageGet(
          {required String? qrLocationId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/qr-locations/${qrLocationId}/location-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<QrLocation>>
      _apiV1BackOfficeQrLocationsQrLocationIdLocationImageDelete(
          {required String? qrLocationId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/qr-locations/${qrLocationId}/location-image');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<QrLocation, QrLocation>($request);
  }

  @override
  Future<Response<GashaponReward>>
      _apiV1BackOfficeGashaponRewardsGashaponRewardIdPut({
    required String? gashaponRewardId,
    required UpdateGashaponReward? body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-rewards/${gashaponRewardId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<GashaponReward, GashaponReward>($request);
  }

  @override
  Future<Response<GashaponReward>>
      _apiV1BackOfficeGashaponRewardsGashaponRewardIdDelete(
          {required String? gashaponRewardId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/gashapon-rewards/${gashaponRewardId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<GashaponReward, GashaponReward>($request);
  }

  @override
  Future<Response<List<Popup>>> _apiV1BackOfficePopupsGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/popups');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<Popup>, Popup>($request);
  }

  @override
  Future<Response<Popup>> _apiV1BackOfficePopupsPost(
      {required CreatePopup? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/popups');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Popup, Popup>($request);
  }

  @override
  Future<Response<Popup>> _apiV1BackOfficePopupsPopupIdGet(
      {required String? popupId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/popups/${popupId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Popup, Popup>($request);
  }

  @override
  Future<Response<Popup>> _apiV1BackOfficePopupsPopupIdPut({
    required String? popupId,
    required CreatePopup? body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/popups/${popupId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Popup, Popup>($request);
  }

  @override
  Future<Response<Popup>> _apiV1BackOfficePopupsPopupIdDelete(
      {required String? popupId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/popups/${popupId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Popup, Popup>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficePopupsPopupIdPopupImagePost({
    required String? popupId,
    required BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost
        body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/popups/${popupId}/popup-image');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<Popup>> _apiV1BackOfficePopupsPopupIdPopupImageDelete(
      {required String? popupId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/popups/${popupId}/popup-image');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Popup, Popup>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficePopupsPopupIdPopupImageGet(
      {required String? popupId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/popups/${popupId}/popup-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeRedeemScanPost(
      {required RedeemWithScan? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/redeem/scan');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeRedeemCodePost(
      {required RedeemWithCode? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/redeem/code');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageUserGashaponReward>>
      _apiV1BackOfficeUserGashaponRewardsGet({
    bool? shippingInfoExists,
    String? orderId,
    String? gashaponItemId,
    String? status,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/user-gashapon-rewards');
    final Map<String, dynamic> $params = <String, dynamic>{
      'shipping_info_exists': shippingInfoExists,
      'order_id': orderId,
      'gashapon_item_id': gashaponItemId,
      'status': status,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageUserGashaponReward,
        CustomizedPageUserGashaponReward>($request);
  }

  @override
  Future<Response<UserGashaponReward>>
      _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdGet(
          {required String? userGashaponRewardId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/user-gashapon-rewards/${userGashaponRewardId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponReward, UserGashaponReward>($request);
  }

  @override
  Future<Response<UserGashaponReward>>
      _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoPut({
    required String? userGashaponRewardId,
    required EditShippingInfo? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/user-gashapon-rewards/${userGashaponRewardId}/shipping-info');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserGashaponReward, UserGashaponReward>($request);
  }

  @override
  Future<Response<UserGashaponReward>>
      _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoDelete(
          {required String? userGashaponRewardId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/user-gashapon-rewards/${userGashaponRewardId}/shipping-info');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponReward, UserGashaponReward>($request);
  }

  @override
  Future<Response<ShopItem>> _apiV1BackOfficeShopItemsShopItemIdGet(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/shop-items/${shopItemId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<ShopItem, ShopItem>($request);
  }

  @override
  Future<Response<ShopItem>> _apiV1BackOfficeShopItemsShopItemIdPut({
    required String? shopItemId,
    required BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/shop-items/${shopItemId}');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<ShopItem, ShopItem>($request);
  }

  @override
  Future<Response<ShopItem>> _apiV1BackOfficeShopItemsShopItemIdDelete(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/shop-items/${shopItemId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<ShopItem, ShopItem>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeShopItemsShopItemIdShopItemImageGet(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/shop-items/${shopItemId}/shop-item-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageHighlight>> _apiV1BackOfficeHighlightsGet({
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageHighlight, CustomizedPageHighlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsPost(
      {required CreateOrUpdateHighlight? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdGet(
      {required Object? highlightId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights/${highlightId}');
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdPut({
    required String? highlightId,
    required CreateOrUpdateHighlight? body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights/${highlightId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdDelete(
      {required String? highlightId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/highlights/${highlightId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Highlight, Highlight>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeHighlightsHighlightIdHighlightImageGet(
          {required String? highlightId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/highlights/${highlightId}/highlight-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<BackOfficeUser>> _apiV1BackOfficeAuthSignUpPost(
      {required BackOfficeUserSignUp? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/auth/sign-up');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUserSignInResponse>> _apiV1BackOfficeAuthSignInPost(
      {required BackOfficeUserSignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/auth/sign-in');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUserSignInResponse,
        BackOfficeUserSignInResponse>($request);
  }

  @override
  Future<Response<AccessTokenResponse>> _apiV1BackOfficeAuthRefreshTokenPost(
      {required RefreshToken? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/auth/refresh-token');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<AccessTokenResponse, AccessTokenResponse>($request);
  }

  @override
  Future<Response<BackOfficeUser>> _apiV1BackOfficeAuthMeGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/auth/me');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUser>> _apiV1BackOfficeAuthSetupPasswordPost(
      {required BackOfficeUserSetupPassword? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/auth/setup-password');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<CustomizedPageBackOfficeUser>>
      _apiV1BackOfficeBackOfficeUsersGet({
    String? username,
    String? name,
    String? email,
    String? role,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/back-office-users');
    final Map<String, dynamic> $params = <String, dynamic>{
      'username': username,
      'name': name,
      'email': email,
      'role': role,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<CustomizedPageBackOfficeUser,
        CustomizedPageBackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUser>> _apiV1BackOfficeBackOfficeUsersPost(
      {required CreateBackOfficeUserInfo? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/back-office-users');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<List<BackOfficeUserListItem>>>
      _apiV1BackOfficeBackOfficeUsersListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/back-office-users/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<List<BackOfficeUserListItem>, BackOfficeUserListItem>($request);
  }

  @override
  Future<Response<BackOfficeUser>>
      _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdGet(
          {required String? backOfficeUserId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/back-office-users/${backOfficeUserId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUser>>
      _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdPut({
    required String? backOfficeUserId,
    required UpdateBackOfficeUserInfo? body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/back-office-users/${backOfficeUserId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUser>>
      _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdDelete(
          {required String? backOfficeUserId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/back-office-users/${backOfficeUserId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUser>>
      _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdResetPasswordPost({
    required String? backOfficeUserId,
    required ResetBackOfficeUserPassword? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/back-office-users/${backOfficeUserId}/reset-password');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<BackOfficeUser>>
      _apiV1BackOfficeBackOfficeUsersChangePasswordPost(
          {required ChangeBackOfficeUserPassword? body}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/back-office-users/change-password');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<BackOfficeUser, BackOfficeUser>($request);
  }

  @override
  Future<Response<ChallengeTeamMember>>
      _apiV1BackOfficeChallengeTeamMembersChallengeTeamMemberIdDelete(
          {required String? challengeTeamMemberId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenge-team-members/${challengeTeamMemberId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<ChallengeTeamMember, ChallengeTeamMember>($request);
  }

  @override
  Future<Response<TermAndCondition>> _apiV1BackOfficeTermAndConditionsGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/term-and-conditions');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<TermAndCondition, TermAndCondition>($request);
  }

  @override
  Future<Response<TermAndCondition>> _apiV1BackOfficeTermAndConditionsPut(
      {required CreateOrUpdateTermAndCondition? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/term-and-conditions');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<TermAndCondition, TermAndCondition>($request);
  }

  @override
  Future<Response<TermAndCondition>> _apiV1BackOfficeTermAndConditionsPost(
      {required CreateOrUpdateTermAndCondition? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/term-and-conditions');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<TermAndCondition, TermAndCondition>($request);
  }

  @override
  Future<Response<CustomizedPageUser>> _apiV1BackOfficeUsersGet({
    String? username,
    String? name,
    String? email,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/users');
    final Map<String, dynamic> $params = <String, dynamic>{
      'username': username,
      'name': name,
      'email': email,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageUser, CustomizedPageUser>($request);
  }

  @override
  Future<Response<User>> _apiV1BackOfficeUsersPost({required SignUp? body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/users');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeUsersListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/users/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<User>> _apiV1BackOfficeUsersUserIdGet(
      {required String? userId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/users/${userId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<SignUp>> _apiV1BackOfficeUsersUserIdPut({
    required String? userId,
    required SignUp? body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/users/${userId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<SignUp, SignUp>($request);
  }

  @override
  Future<Response<User>> _apiV1BackOfficeUsersUserIdDelete(
      {required String? userId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/users/${userId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<CustomizedPageChallenge>> _apiV1BackOfficeChallengesGet({
    String? name,
    String? status,
    String? registrationStatus,
    String? orderBy,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns');
    final Map<String, dynamic> $params = <String, dynamic>{
      'campaign_type': campaignType,
      'name': name,
      'status': status,
      'registration_status': registrationStatus,
      'order_by': orderBy,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<CustomizedPageCampaign, CustomizedPageCampaign>($request);
  }

  @override
  Future<Response<Campaign>> _apiV1BackOfficeCampaignsPost(
      {required BodyCreateCampaignApiV1BackOfficeCampaignsPost body}) {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateCampaignApiV1BackOfficeCampaignsPost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<Campaign, Campaign>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeCampaignsListGet() {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns/list');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdGet(
      {required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns/${campaignId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Campaign, Campaign>($request);
  }

  @override
  Future<Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdPut({
    required String? campaignId,
    bool? deleteBannerImage,
    required BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut body,
  }) {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns/${campaignId}');
    final Map<String, dynamic> $params = <String, dynamic>{
      'delete_banner_image': deleteBannerImage
    };
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
      parameters: $params,
    );
    return client.send<Campaign, Campaign>($request);
  }

  @override
  Future<Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdDelete(
      {required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/back-office/campaigns/${campaignId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<Campaign, Campaign>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeCampaignsCampaignIdCampaignImageGet(
      {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/campaigns/${campaignId}/campaign-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1BackOfficeCampaignsCampaignIdBannerImageGet(
      {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/campaigns/${campaignId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<CampaignUserRole>>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesGet(
          {required String? campaignId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-user-roles');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<CampaignUserRole>, CampaignUserRole>($request);
  }

  @override
  Future<Response<CampaignUserRole>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesPost({
    required String? campaignId,
    required CreateOrUpdateCampaignUserRole? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-user-roles');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<CampaignUserRole, CampaignUserRole>($request);
  }

  @override
  Future<Response<CampaignUserRole>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdPut({
    required String? campaignId,
    required String? campaignUserRoleId,
    required CreateOrUpdateCampaignUserRole? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-user-roles/${campaignUserRoleId}');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<CampaignUserRole, CampaignUserRole>($request);
  }

  @override
  Future<Response<CampaignUserRole>>
      _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdDelete({
    required String? campaignId,
    required String? campaignUserRoleId,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/campaigns/${campaignId}/campaign-user-roles/${campaignUserRoleId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<CampaignUserRole, CampaignUserRole>($request);
  }

  @override
  Future<Response<ChallengeTeam>>
      _apiV1BackOfficeChallengeTeamsChallengeTeamIdGet(
          {required String? challengeTeamId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/challenge-teams/${challengeTeamId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<ChallengeTeam, ChallengeTeam>($request);
  }

  @override
  Future<Response<ChallengeTeam>>
      _apiV1BackOfficeChallengeTeamsChallengeTeamIdPut({
    required String? challengeTeamId,
    required BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
        body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/challenge-teams/${challengeTeamId}');
    final List<PartValue> $parts = <PartValue>[
      PartValue<
          BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<ChallengeTeam, ChallengeTeam>($request);
  }

  @override
  Future<Response<ChallengeTeam>>
      _apiV1BackOfficeChallengeTeamsChallengeTeamIdDelete(
          {required String? challengeTeamId}) {
    final Uri $url =
        Uri.parse('/api/v1/back-office/challenge-teams/${challengeTeamId}');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<ChallengeTeam, ChallengeTeam>($request);
  }

  @override
  Future<Response<dynamic>>
      _apiV1BackOfficeChallengeTeamsChallengeTeamIdTeamImageGet(
          {required String? challengeTeamId}) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenge-teams/${challengeTeamId}/team-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageChallengeTeamMember>>
      _apiV1BackOfficeChallengeTeamsChallengeTeamIdMembersGet({
    required String? challengeTeamId,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/back-office/challenge-teams/${challengeTeamId}/members');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<CustomizedPageChallengeTeamMember,
        CustomizedPageChallengeTeamMember>($request);
  }

  @override
  Future<Response<User>> _apiV1AuthSignUpPost({required SignUp? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-up');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<SignInResponse>> _apiV1AuthSignInPost(
      {required SignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<SignInResponse, SignInResponse>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthSignInGoogleGet() {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/google');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<SignInResponse>> _apiV1AuthSignInGooglePost(
      {required GoogleBrowserSignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/google');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<SignInResponse, SignInResponse>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthSignInLineGet() {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/line');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<SignInResponse>> _apiV1AuthSignInLinePost(
      {required LineSignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/line');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponRewardPublicView,
        UserGashaponRewardPublicView>($request);
  }

  @override
  Future<Response<SignInResponse>> _apiV1AuthSignInAppleMobilePost(
      {required AppleMobileSignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/apple/mobile');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<SignInResponse, SignInResponse>($request);
  }

  @override
  Future<Response<SignInResponse>> _apiV1AuthSignInGoogleMobilePost(
      {required GoogleMobileSignIn? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/sign-in/google/mobile');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<SignInResponse, SignInResponse>($request);
  }

  @override
  Future<Response<UserProfile>> _apiV1AuthMeGet() {
    final Uri $url = Uri.parse('/api/v1/auth/me');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<UserProfile, UserProfile>($request);
  }

  @override
  Future<Response<UserPublicViewWithId>> _apiV1AuthMeDelete(
      {required DeleteAccount? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/me');
    final $body = body;
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserPublicViewWithId, UserPublicViewWithId>($request);
  }

  @override
  Future<Response<AccessTokenResponse>> _apiV1AuthRefreshTokenPost(
      {required RefreshToken? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/refresh-token');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<AccessTokenResponse, AccessTokenResponse>($request);
  }

  @override
  Future<Response<RequestOTPResponse>> _apiV1AuthRequestOtpForVerifyPost(
      {required RequestOTP? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/request-otp-for-verify');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<RequestOTPResponse, RequestOTPResponse>($request);
  }

  @override
  Future<Response<VerifyOTPResponse>> _apiV1AuthVerifyOtpPost(
      {required VerifyOTP? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/verify-otp');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<VerifyOTPResponse, VerifyOTPResponse>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthRequestIdCancelOtpDelete(
      {required String? requestId}) {
    final Uri $url = Uri.parse('/api/v1/auth/${requestId}/cancel_otp');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthForgotPasswordPost(
      {required RequestForgotPasswordEmail? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/forgot-password');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthVerifyResetPasswordTokenPost(
      {required VerifyResetPasswordToken? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/verify-reset-password-token');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1AuthResetPasswordPost(
      {required ResetPassword? body}) {
    final Uri $url = Uri.parse('/api/v1/auth/reset-password');
    final $body = body;
    final Request $request = Request(
      'PATCH',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersDisplayBadgesPatch(
      {required UpdateUserDisplayBadges? body}) {
    final Uri $url = Uri.parse('/api/v1/users/display-badges');
    final $body = body;
    final Request $request = Request(
      'PATCH',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersProfileImagePost(
      {required BodyCreateProfileImageApiV1UsersProfileImagePost body}) {
    final Uri $url = Uri.parse('/api/v1/users/profile-image');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateProfileImageApiV1UsersProfileImagePost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersProfileImageDelete() {
    final Uri $url = Uri.parse('/api/v1/users/profile-image');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1UsersUserIdProfileImageGet(
      {required String? userId}) {
    final Uri $url = Uri.parse('/api/v1/users/${userId}/profile-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageUserGashaponRewardPublicView>>
      _apiV1UserGashaponRewardsGet({
    String? redeemMethod,
    String? shippingStatus,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/user-gashapon-rewards');
    final Map<String, dynamic> $params = <String, dynamic>{
      'redeem_method': redeemMethod,
      'shipping_status': shippingStatus,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageUserGashaponRewardPublicView,
        CustomizedPageUserGashaponRewardPublicView>($request);
  }

  @override
  Future<Response<UserGashaponRewardPublicView>>
      _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToRedeemPost(
          {required String? userGashaponRewardId}) {
    final Uri $url = Uri.parse(
        '/api/v1/user-gashapon-rewards/${userGashaponRewardId}/request-to-redeem');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<UserGashaponRewardPublicView,
        UserGashaponRewardPublicView>($request);
  }

  @override
  Future<Response<RedeemWithScan>>
      _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToScanPost(
          {required String? userGashaponRewardId}) {
    final Uri $url = Uri.parse(
        '/api/v1/user-gashapon-rewards/${userGashaponRewardId}/request-to-scan');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<RedeemWithScan, RedeemWithScan>($request);
  }

  @override
  Future<Response<UserGashaponRewardPublicView>>
      _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToShipPost({
    required String? userGashaponRewardId,
    required RecipientInfo? body,
  }) {
    final Uri $url = Uri.parse(
        '/api/v1/user-gashapon-rewards/${userGashaponRewardId}/request-to-ship');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UserGashaponRewardPublicView,
        UserGashaponRewardPublicView>($request);
  }

  @override
  Future<Response<Wallet>> _apiV1WalletsGet() {
    final Uri $url = Uri.parse('/api/v1/wallets');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<Wallet, Wallet>($request);
  }

  @override
  Future<Response<CustomizedPageWalletTransaction>>
      _apiV1WalletsWalletIdTransactionsGet({
    required String? walletId,
    String? transactionType,
    bool? hasPoint,
    bool? hasCarbonPoint,
    String? startedDate,
    String? endedDate,
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/wallets/${walletId}/transactions');
    final Map<String, dynamic> $params = <String, dynamic>{
      'transaction_type': transactionType,
      'has_point': hasPoint,
      'has_carbon_point': hasCarbonPoint,
      'started_date': startedDate,
      'ended_date': endedDate,
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageWalletTransaction,
        CustomizedPageWalletTransaction>($request);
  }

  @override
  Future<Response<List<ShopItemPublicView>>> _apiV1ShopItemsGet() {
    final Uri $url = Uri.parse('/api/v1/shop-items');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<ShopItemPublicView>, ShopItemPublicView>($request);
  }

  @override
  Future<Response<ShopItemPublicView>> _apiV1ShopItemsShopItemIdGet(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/shop-items/${shopItemId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<ShopItemPublicView, ShopItemPublicView>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1ShopItemsShopItemIdItemImageGet(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/shop-items/${shopItemId}/item-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<UserShopItemPublicView>>
      _apiV1ShopItemsShopItemIdPurchasePost({required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/shop-items/${shopItemId}/purchase');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client
        .send<UserShopItemPublicView, UserShopItemPublicView>($request);
  }

  @override
  Future<Response<List<HighlightPublicView>>> _apiV1HighlightsGet(
      {String? highlightType}) {
    final Uri $url = Uri.parse('/api/v1/highlights');
    final Map<String, dynamic> $params = <String, dynamic>{
      'highlight_type': highlightType
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client
        .send<List<HighlightPublicView>, HighlightPublicView>($request);
  }

  @override
  Future<Response<HighlightPublicView>> _apiV1HighlightsHighlightIdGet(
      {required String? highlightId}) {
    final Uri $url = Uri.parse('/api/v1/highlights/${highlightId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<HighlightPublicView, HighlightPublicView>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1HighlightsHighlightIdHighlightImageGet(
      {required String? highlightId}) {
    final Uri $url =
        Uri.parse('/api/v1/highlights/${highlightId}/highlight-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<CustomizedPageUserShopItemPublicView>>
      _apiV1UserShopItemsGet({
    int? page,
    int? size,
  }) {
    final Uri $url = Uri.parse('/api/v1/user-shop-items');
    final Map<String, dynamic> $params = <String, dynamic>{
      'page': page,
      'size': size,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<CustomizedPageUserShopItemPublicView,
        CustomizedPageUserShopItemPublicView>($request);
  }

  @override
  Future<Response<UserShopItemPublicView>>
      _apiV1UserShopItemsUserShopItemIdRequestToRedeemPost(
          {required String? userShopItemId}) {
    final Uri $url = Uri.parse(
        '/api/v1/user-shop-items/${userShopItemId}/request-to-redeem');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client
        .send<UserShopItemPublicView, UserShopItemPublicView>($request);
  }

  @override
  Future<Response<RedeemWithScan>>
      _apiV1UserShopItemsUserShopItemIdRequestToScanPost(
          {required String? userShopItemId}) {
    final Uri $url =
        Uri.parse('/api/v1/user-shop-items/${userShopItemId}/request-to-scan');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<RedeemWithScan, RedeemWithScan>($request);
  }

  @override
  Future<Response<UserShopItemPublicView>>
      _apiV1UserShopItemsUserShopItemIdRequestToShipPost({
    required String? userShopItemId,
    required RecipientInfo? body,
  }) {
    final Uri $url =
        Uri.parse('/api/v1/user-shop-items/${userShopItemId}/request-to-ship');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client
        .send<UserShopItemPublicView, UserShopItemPublicView>($request);
  }

  @override
  Future<Response<TermAndConditionPublicView>> _apiV1TermAndConditionsGet() {
    final Uri $url = Uri.parse('/api/v1/term-and-conditions');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<TermAndConditionPublicView, TermAndConditionPublicView>($request);
  }

  @override
  Future<Response<UpdateUserInfo>> _apiV1UsersPut(
      {required UpdateUserInfo? body}) {
    final Uri $url = Uri.parse('/api/v1/users');
    final $body = body;
    final Request $request = Request(
      'PUT',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<UpdateUserInfo, UpdateUserInfo>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersChangePasswordPost(
      {required ChangeUserPassword? body}) {
    final Uri $url = Uri.parse('/api/v1/users/change-password');
    final $body = body;
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersDisplayTagPatch(
      {required UpdateUserDisplayTag? body}) {
    final Uri $url = Uri.parse('/api/v1/users/display-tag');
    final $body = body;
    final Request $request = Request(
      'PATCH',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersDisplayBadgesPatch(
      {required UpdateUserDisplayBadges? body}) {
    final Uri $url = Uri.parse('/api/v1/users/display-badges');
    final $body = body;
    final Request $request = Request(
      'PATCH',
      $url,
      client.baseUrl,
      body: $body,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersProfileImagePost(
      {required BodyCreateProfileImageApiV1UsersProfileImagePost body}) {
    final Uri $url = Uri.parse('/api/v1/users/profile-image');
    final List<PartValue> $parts = <PartValue>[
      PartValue<BodyCreateProfileImageApiV1UsersProfileImagePost>(
        'body',
        body,
      )
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<User>> _apiV1UsersProfileImageDelete() {
    final Uri $url = Uri.parse('/api/v1/users/profile-image');
    final Request $request = Request(
      'DELETE',
      $url,
      client.baseUrl,
    );
    return client.send<User, User>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1UsersUserIdProfileImageGet(
      {required String? userId}) {
    final Uri $url = Uri.parse('/api/v1/users/${userId}/profile-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<List<ShopItemPublicView>>> _apiV1ShopItemsGet() {
    final Uri $url = Uri.parse('/api/v1/shop-items');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<ShopItemPublicView>, ShopItemPublicView>($request);
  }

  @override
  Future<Response<ShopItemPublicView>> _apiV1ShopItemsShopItemIdGet(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/shop-items/${shopItemId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<ShopItemPublicView, ShopItemPublicView>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1ShopItemsShopItemIdItemImageGet(
      {required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/shop-items/${shopItemId}/item-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<UserShopItemPublicView>>
      _apiV1ShopItemsShopItemIdPurchasePost({required String? shopItemId}) {
    final Uri $url = Uri.parse('/api/v1/shop-items/${shopItemId}/purchase');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client
        .send<UserShopItemPublicView, UserShopItemPublicView>($request);
  }

  @override
  Future<Response<TermAndConditionPublicView>> _apiV1TermAndConditionsGet() {
    final Uri $url = Uri.parse('/api/v1/term-and-conditions');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<TermAndConditionPublicView, TermAndConditionPublicView>($request);
  }

  @override
  Future<Response<List<CampaignPublicViewWithMeta>>> _apiV1CampaignsGet({
    String? campaignType,
    String? province,
  }) {
    final Uri $url = Uri.parse('/api/v1/campaigns');
    final Map<String, dynamic> $params = <String, dynamic>{
      'campaign_type': campaignType,
      'province': province,
    };
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<List<CampaignPublicViewWithMeta>,
        CampaignPublicViewWithMeta>($request);
  }

  @override
  Future<Response<CampaignPublicViewWithMeta>> _apiV1CampaignsCampaignIdGet(
      {required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client
        .send<CampaignPublicViewWithMeta, CampaignPublicViewWithMeta>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1CampaignsCampaignIdCampaignImageGet(
      {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/${campaignId}/campaign-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1CampaignsCampaignIdBannerImageGet(
      {required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}/banner-image');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<dynamic, dynamic>($request);
  }

  @override
  Future<Response<UserCampaignProgressPublicView>>
      _apiV1CampaignsCampaignIdJoinFreePost({required String? campaignId}) {
    final Uri $url = Uri.parse('/api/v1/campaigns/${campaignId}/join-free');
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
    );
    return client.send<UserCampaignProgressPublicView,
        UserCampaignProgressPublicView>($request);
  }

  @override
  Future<Response<List<CampaignTicketPublicView>>>
      _apiV1CampaignsCampaignIdCampaignTicketsGet(
          {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/${campaignId}/campaign-tickets');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<CampaignTicketPublicView>,
        CampaignTicketPublicView>($request);
  }

  @override
  Future<Response<List<CampaignMissionPublicViewWithProgress>>>
      _apiV1CampaignsCampaignIdCampaignMissionsGet(
          {required String? campaignId}) {
    final Uri $url =
        Uri.parse('/api/v1/campaigns/${campaignId}/campaign-missions');
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
    );
    return client.send<List<CampaignMissionPublicViewWithProgress>,
        CampaignMissionPublicViewWithProgress>($request);
  }

  @override
  Future<Response<dynamic>> _apiV1StripeWebhookPost({String? stripeSignature}) {
    final Uri $url = Uri.parse('/api/v1/stripe/webhook');
    final Map<String, String> $headers = {
      if (stripeSignature != null) 'stripe-signature': stripeSignature,
    };
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      headers: $headers,
    );
    return client.send<dynamic, dynamic>($request);
  }
}
