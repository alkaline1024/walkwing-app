// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:json_annotation/json_annotation.dart' as json;
import 'package:collection/collection.dart';
import 'dart:convert';

import 'package:chopper/chopper.dart';

import 'client_mapping.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' show MultipartFile;
import 'package:chopper/chopper.dart' as chopper;
import 'walkwingapi.enums.swagger.dart' as enums;
export 'walkwingapi.enums.swagger.dart';

part 'walkwingapi.swagger.chopper.dart';
part 'walkwingapi.swagger.g.dart';

// **************************************************************************
// SwaggerChopperGenerator
// **************************************************************************

@ChopperApi()
abstract class Walkwingapi extends ChopperService {
  static Walkwingapi create({
    ChopperClient? client,
    http.Client? httpClient,
    Authenticator? authenticator,
    ErrorConverter? errorConverter,
    Converter? converter,
    Uri? baseUrl,
    List<Interceptor>? interceptors,
  }) {
    if (client != null) {
      return _$Walkwingapi(client);
    }

    final newClient = ChopperClient(
      services: [_$Walkwingapi()],
      converter: converter ?? $JsonSerializableConverter(),
      interceptors: interceptors ?? [],
      client: httpClient,
      authenticator: authenticator,
      errorConverter: errorConverter,
      baseUrl: baseUrl ?? Uri.parse('http://'),
    );
    return _$Walkwingapi(newClient);
  }

  ///Root
  Future<chopper.Response> get() {
    return _get();
  }

  ///Root
  @GET(path: '/')
  Future<chopper.Response> _get();

  ///Privacy Policy
  Future<chopper.Response> privacyPolicyGet() {
    return _privacyPolicyGet();
  }

  ///Privacy Policy
  @GET(path: '/privacy-policy')
  Future<chopper.Response> _privacyPolicyGet();

  ///Get Current User Wallet
  Future<chopper.Response<Wallet>> apiV1WalletsGet() {
    generatedMapping.putIfAbsent(Wallet, () => Wallet.fromJsonFactory);

    return _apiV1WalletsGet();
  }

  ///Get Current User Wallet
  @GET(path: '/api/v1/wallets')
  Future<chopper.Response<Wallet>> _apiV1WalletsGet();

  ///Get Wallet Transactions
  ///@param wallet_id
  ///@param transaction_type
  ///@param has_point
  ///@param has_carbon_point
  ///@param started_date
  ///@param ended_date
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageWalletTransaction>>
  apiV1WalletsWalletIdTransactionsGet({
    required String? walletId,
    String? transactionType,
    bool? hasPoint,
    bool? hasCarbonPoint,
    String? startedDate,
    String? endedDate,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageWalletTransaction,
      () => CustomizedPageWalletTransaction.fromJsonFactory,
    );

    return _apiV1WalletsWalletIdTransactionsGet(
      walletId: walletId,
      transactionType: transactionType,
      hasPoint: hasPoint,
      hasCarbonPoint: hasCarbonPoint,
      startedDate: startedDate,
      endedDate: endedDate,
      page: page,
      size: size,
    );
  }

  ///Get Wallet Transactions
  ///@param wallet_id
  ///@param transaction_type
  ///@param has_point
  ///@param has_carbon_point
  ///@param started_date
  ///@param ended_date
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/wallets/{wallet_id}/transactions')
  Future<chopper.Response<CustomizedPageWalletTransaction>>
  _apiV1WalletsWalletIdTransactionsGet({
    @Path('wallet_id') required String? walletId,
    @Query('transaction_type') String? transactionType,
    @Query('has_point') bool? hasPoint,
    @Query('has_carbon_point') bool? hasCarbonPoint,
    @Query('started_date') String? startedDate,
    @Query('ended_date') String? endedDate,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Get User Shop Items
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserShopItemPublicView>>
  apiV1UserShopItemsGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserShopItemPublicView,
      () => CustomizedPageUserShopItemPublicView.fromJsonFactory,
    );

    return _apiV1UserShopItemsGet(page: page, size: size);
  }

  ///Get User Shop Items
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/user-shop-items')
  Future<chopper.Response<CustomizedPageUserShopItemPublicView>>
  _apiV1UserShopItemsGet({@Query('page') int? page, @Query('size') int? size});

  ///Request To Redeem
  ///@param user_shop_item_id
  Future<chopper.Response<UserShopItemPublicView>>
  apiV1UserShopItemsUserShopItemIdRequestToRedeemPost({
    required String? userShopItemId,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItemPublicView,
      () => UserShopItemPublicView.fromJsonFactory,
    );

    return _apiV1UserShopItemsUserShopItemIdRequestToRedeemPost(
      userShopItemId: userShopItemId,
    );
  }

  ///Request To Redeem
  ///@param user_shop_item_id
  @POST(
    path: '/api/v1/user-shop-items/{user_shop_item_id}/request-to-redeem',
    optionalBody: true,
  )
  Future<chopper.Response<UserShopItemPublicView>>
  _apiV1UserShopItemsUserShopItemIdRequestToRedeemPost({
    @Path('user_shop_item_id') required String? userShopItemId,
  });

  ///Request To Scan
  ///@param user_shop_item_id
  Future<chopper.Response<RedeemWithScan>>
  apiV1UserShopItemsUserShopItemIdRequestToScanPost({
    required String? userShopItemId,
  }) {
    generatedMapping.putIfAbsent(
      RedeemWithScan,
      () => RedeemWithScan.fromJsonFactory,
    );

    return _apiV1UserShopItemsUserShopItemIdRequestToScanPost(
      userShopItemId: userShopItemId,
    );
  }

  ///Request To Scan
  ///@param user_shop_item_id
  @POST(
    path: '/api/v1/user-shop-items/{user_shop_item_id}/request-to-scan',
    optionalBody: true,
  )
  Future<chopper.Response<RedeemWithScan>>
  _apiV1UserShopItemsUserShopItemIdRequestToScanPost({
    @Path('user_shop_item_id') required String? userShopItemId,
  });

  ///Request To Ship
  ///@param user_shop_item_id
  Future<chopper.Response<UserShopItemPublicView>>
  apiV1UserShopItemsUserShopItemIdRequestToShipPost({
    required String? userShopItemId,
    required RecipientInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItemPublicView,
      () => UserShopItemPublicView.fromJsonFactory,
    );

    return _apiV1UserShopItemsUserShopItemIdRequestToShipPost(
      userShopItemId: userShopItemId,
      body: body,
    );
  }

  ///Request To Ship
  ///@param user_shop_item_id
  @POST(
    path: '/api/v1/user-shop-items/{user_shop_item_id}/request-to-ship',
    optionalBody: true,
  )
  Future<chopper.Response<UserShopItemPublicView>>
  _apiV1UserShopItemsUserShopItemIdRequestToShipPost({
    @Path('user_shop_item_id') required String? userShopItemId,
    @Body() required RecipientInfo? body,
  });

  ///Stripe Webhook
  ///@param stripe-signature
  Future<chopper.Response> apiV1StripeWebhookPost({String? stripeSignature}) {
    return _apiV1StripeWebhookPost(
      stripeSignature: stripeSignature?.toString(),
    );
  }

  ///Stripe Webhook
  ///@param stripe-signature
  @POST(path: '/api/v1/stripe/webhook', optionalBody: true)
  Future<chopper.Response> _apiV1StripeWebhookPost({
    @Header('stripe-signature') String? stripeSignature,
  });

  ///Get Gashapon Item Image
  ///@param gashapon_item_id
  Future<chopper.Response>
  apiV1GashaponItemsGashaponItemIdGashaponItemImageGet({
    required String? gashaponItemId,
  }) {
    return _apiV1GashaponItemsGashaponItemIdGashaponItemImageGet(
      gashaponItemId: gashaponItemId,
    );
  }

  ///Get Gashapon Item Image
  ///@param gashapon_item_id
  @GET(path: '/api/v1/gashapon-items/{gashapon_item_id}/gashapon-item-image')
  Future<chopper.Response>
  _apiV1GashaponItemsGashaponItemIdGashaponItemImageGet({
    @Path('gashapon_item_id') required String? gashaponItemId,
  });

  ///Get User Gashapon Rewards
  ///@param redeem_method
  ///@param shipping_status
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserGashaponRewardPublicView>>
  apiV1UserGashaponRewardsGet({
    String? redeemMethod,
    String? shippingStatus,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserGashaponRewardPublicView,
      () => CustomizedPageUserGashaponRewardPublicView.fromJsonFactory,
    );

    return _apiV1UserGashaponRewardsGet(
      redeemMethod: redeemMethod,
      shippingStatus: shippingStatus,
      page: page,
      size: size,
    );
  }

  ///Get User Gashapon Rewards
  ///@param redeem_method
  ///@param shipping_status
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/user-gashapon-rewards')
  Future<chopper.Response<CustomizedPageUserGashaponRewardPublicView>>
  _apiV1UserGashaponRewardsGet({
    @Query('redeem_method') String? redeemMethod,
    @Query('shipping_status') String? shippingStatus,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Request To Redeem
  ///@param user_gashapon_reward_id
  Future<chopper.Response<UserGashaponRewardPublicView>>
  apiV1UserGashaponRewardsUserGashaponRewardIdRequestToRedeemPost({
    required String? userGashaponRewardId,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponRewardPublicView,
      () => UserGashaponRewardPublicView.fromJsonFactory,
    );

    return _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToRedeemPost(
      userGashaponRewardId: userGashaponRewardId,
    );
  }

  ///Request To Redeem
  ///@param user_gashapon_reward_id
  @POST(
    path:
        '/api/v1/user-gashapon-rewards/{user_gashapon_reward_id}/request-to-redeem',
    optionalBody: true,
  )
  Future<chopper.Response<UserGashaponRewardPublicView>>
  _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToRedeemPost({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
  });

  ///Request To Scan
  ///@param user_gashapon_reward_id
  Future<chopper.Response<RedeemWithScan>>
  apiV1UserGashaponRewardsUserGashaponRewardIdRequestToScanPost({
    required String? userGashaponRewardId,
  }) {
    generatedMapping.putIfAbsent(
      RedeemWithScan,
      () => RedeemWithScan.fromJsonFactory,
    );

    return _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToScanPost(
      userGashaponRewardId: userGashaponRewardId,
    );
  }

  ///Request To Scan
  ///@param user_gashapon_reward_id
  @POST(
    path:
        '/api/v1/user-gashapon-rewards/{user_gashapon_reward_id}/request-to-scan',
    optionalBody: true,
  )
  Future<chopper.Response<RedeemWithScan>>
  _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToScanPost({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
  });

  ///Request To Ship
  ///@param user_gashapon_reward_id
  Future<chopper.Response<UserGashaponRewardPublicView>>
  apiV1UserGashaponRewardsUserGashaponRewardIdRequestToShipPost({
    required String? userGashaponRewardId,
    required RecipientInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponRewardPublicView,
      () => UserGashaponRewardPublicView.fromJsonFactory,
    );

    return _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToShipPost(
      userGashaponRewardId: userGashaponRewardId,
      body: body,
    );
  }

  ///Request To Ship
  ///@param user_gashapon_reward_id
  @POST(
    path:
        '/api/v1/user-gashapon-rewards/{user_gashapon_reward_id}/request-to-ship',
    optionalBody: true,
  )
  Future<chopper.Response<UserGashaponRewardPublicView>>
  _apiV1UserGashaponRewardsUserGashaponRewardIdRequestToShipPost({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
    @Body() required RecipientInfo? body,
  });

  ///Update Current User
  Future<chopper.Response<UpdateUserInfo>> apiV1UsersPut({
    required UpdateUserInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UpdateUserInfo,
      () => UpdateUserInfo.fromJsonFactory,
    );

    return _apiV1UsersPut(body: body);
  }

  ///Update Current User
  @PUT(path: '/api/v1/users', optionalBody: true)
  Future<chopper.Response<UpdateUserInfo>> _apiV1UsersPut({
    @Body() required UpdateUserInfo? body,
  });

  ///Change Password
  Future<chopper.Response<User>> apiV1UsersChangePasswordPost({
    required ChangeUserPassword? body,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1UsersChangePasswordPost(body: body);
  }

  ///Change Password
  @POST(path: '/api/v1/users/change-password', optionalBody: true)
  Future<chopper.Response<User>> _apiV1UsersChangePasswordPost({
    @Body() required ChangeUserPassword? body,
  });

  ///Update Display Tag
  Future<chopper.Response<User>> apiV1UsersDisplayTagPatch({
    required UpdateUserDisplayTag? body,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1UsersDisplayTagPatch(body: body);
  }

  ///Update Display Tag
  @PATCH(path: '/api/v1/users/display-tag', optionalBody: true)
  Future<chopper.Response<User>> _apiV1UsersDisplayTagPatch({
    @Body() required UpdateUserDisplayTag? body,
  });

  ///Update Display Badges
  Future<chopper.Response<User>> apiV1UsersDisplayBadgesPatch({
    required UpdateUserDisplayBadges? body,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1UsersDisplayBadgesPatch(body: body);
  }

  ///Update Display Badges
  @PATCH(path: '/api/v1/users/display-badges', optionalBody: true)
  Future<chopper.Response<User>> _apiV1UsersDisplayBadgesPatch({
    @Body() required UpdateUserDisplayBadges? body,
  });

  ///Create Profile Image
  Future<chopper.Response<User>> apiV1UsersProfileImagePost({
    required BodyCreateProfileImageApiV1UsersProfileImagePost body,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1UsersProfileImagePost(body: body);
  }

  ///Create Profile Image
  @POST(path: '/api/v1/users/profile-image', optionalBody: true)
  @Multipart()
  Future<chopper.Response<User>> _apiV1UsersProfileImagePost({
    @Part() required BodyCreateProfileImageApiV1UsersProfileImagePost body,
  });

  ///Delete Profile Image
  Future<chopper.Response<User>> apiV1UsersProfileImageDelete() {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1UsersProfileImageDelete();
  }

  ///Delete Profile Image
  @DELETE(path: '/api/v1/users/profile-image')
  Future<chopper.Response<User>> _apiV1UsersProfileImageDelete();

  ///Get Profile Image
  ///@param user_id
  Future<chopper.Response> apiV1UsersUserIdProfileImageGet({
    required String? userId,
  }) {
    return _apiV1UsersUserIdProfileImageGet(userId: userId);
  }

  ///Get Profile Image
  ///@param user_id
  @GET(path: '/api/v1/users/{user_id}/profile-image')
  Future<chopper.Response> _apiV1UsersUserIdProfileImageGet({
    @Path('user_id') required String? userId,
  });

  ///Get Highlight
  ///@param highlight_type
  Future<chopper.Response<List<HighlightPublicView>>> apiV1HighlightsGet({
    enums.ApiV1HighlightsGetHighlightType? highlightType,
  }) {
    generatedMapping.putIfAbsent(
      HighlightPublicView,
      () => HighlightPublicView.fromJsonFactory,
    );

    return _apiV1HighlightsGet(highlightType: highlightType?.value?.toString());
  }

  ///Get Highlight
  ///@param highlight_type
  @GET(path: '/api/v1/highlights')
  Future<chopper.Response<List<HighlightPublicView>>> _apiV1HighlightsGet({
    @Query('highlight_type') String? highlightType,
  });

  ///Get Highlight By Id
  ///@param highlight_id
  Future<chopper.Response<HighlightPublicView>> apiV1HighlightsHighlightIdGet({
    required String? highlightId,
  }) {
    generatedMapping.putIfAbsent(
      HighlightPublicView,
      () => HighlightPublicView.fromJsonFactory,
    );

    return _apiV1HighlightsHighlightIdGet(highlightId: highlightId);
  }

  ///Get Highlight By Id
  ///@param highlight_id
  @GET(path: '/api/v1/highlights/{highlight_id}')
  Future<chopper.Response<HighlightPublicView>> _apiV1HighlightsHighlightIdGet({
    @Path('highlight_id') required String? highlightId,
  });

  ///Get Highlight Image
  ///@param highlight_id
  Future<chopper.Response> apiV1HighlightsHighlightIdHighlightImageGet({
    required String? highlightId,
  }) {
    return _apiV1HighlightsHighlightIdHighlightImageGet(
      highlightId: highlightId,
    );
  }

  ///Get Highlight Image
  ///@param highlight_id
  @GET(path: '/api/v1/highlights/{highlight_id}/highlight-image')
  Future<chopper.Response> _apiV1HighlightsHighlightIdHighlightImageGet({
    @Path('highlight_id') required String? highlightId,
  });

  ///Get Banners
  Future<chopper.Response<List<Banner>>> apiV1BannersGet() {
    generatedMapping.putIfAbsent(Banner, () => Banner.fromJsonFactory);

    return _apiV1BannersGet();
  }

  ///Get Banners
  @GET(path: '/api/v1/banners')
  Future<chopper.Response<List<Banner>>> _apiV1BannersGet();

  ///Get Banner Image
  ///@param banner_id
  Future<chopper.Response> apiV1BannersBannerIdBannerImageGet({
    required String? bannerId,
  }) {
    return _apiV1BannersBannerIdBannerImageGet(bannerId: bannerId);
  }

  ///Get Banner Image
  ///@param banner_id
  @GET(path: '/api/v1/banners/{banner_id}/banner-image')
  Future<chopper.Response> _apiV1BannersBannerIdBannerImageGet({
    @Path('banner_id') required String? bannerId,
  });

  ///Get Profile Tags
  Future<chopper.Response<List<TagPublicView>>> apiV1TagsProfileGet() {
    generatedMapping.putIfAbsent(
      TagPublicView,
      () => TagPublicView.fromJsonFactory,
    );

    return _apiV1TagsProfileGet();
  }

  ///Get Profile Tags
  @GET(path: '/api/v1/tags/profile')
  Future<chopper.Response<List<TagPublicView>>> _apiV1TagsProfileGet();

  ///Sign Up
  Future<chopper.Response<User>> apiV1AuthSignUpPost({required SignUp? body}) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1AuthSignUpPost(body: body);
  }

  ///Sign Up
  @POST(path: '/api/v1/auth/sign-up', optionalBody: true)
  Future<chopper.Response<User>> _apiV1AuthSignUpPost({
    @Body() required SignUp? body,
  });

  ///Sign In
  Future<chopper.Response<SignInResponse>> apiV1AuthSignInPost({
    required SignIn? body,
  }) {
    generatedMapping.putIfAbsent(
      SignInResponse,
      () => SignInResponse.fromJsonFactory,
    );

    return _apiV1AuthSignInPost(body: body);
  }

  ///Sign In
  @POST(path: '/api/v1/auth/sign-in', optionalBody: true)
  Future<chopper.Response<SignInResponse>> _apiV1AuthSignInPost({
    @Body() required SignIn? body,
  });

  ///Get Google Sign In Url
  Future<chopper.Response> apiV1AuthSignInGoogleGet() {
    return _apiV1AuthSignInGoogleGet();
  }

  ///Get Google Sign In Url
  @GET(path: '/api/v1/auth/sign-in/google')
  Future<chopper.Response> _apiV1AuthSignInGoogleGet();

  ///Auth Google
  Future<chopper.Response<SignInResponse>> apiV1AuthSignInGooglePost({
    required GoogleBrowserSignIn? body,
  }) {
    generatedMapping.putIfAbsent(
      SignInResponse,
      () => SignInResponse.fromJsonFactory,
    );

    return _apiV1AuthSignInGooglePost(body: body);
  }

  ///Auth Google
  @POST(path: '/api/v1/auth/sign-in/google', optionalBody: true)
  Future<chopper.Response<SignInResponse>> _apiV1AuthSignInGooglePost({
    @Body() required GoogleBrowserSignIn? body,
  });

  ///Get Line Sign In Url
  Future<chopper.Response> apiV1AuthSignInLineGet() {
    return _apiV1AuthSignInLineGet();
  }

  ///Get Line Sign In Url
  @GET(path: '/api/v1/auth/sign-in/line')
  Future<chopper.Response> _apiV1AuthSignInLineGet();

  ///Auth Line
  Future<chopper.Response<SignInResponse>> apiV1AuthSignInLinePost({
    required LineSignIn? body,
  }) {
    generatedMapping.putIfAbsent(
      SignInResponse,
      () => SignInResponse.fromJsonFactory,
    );

    return _apiV1AuthSignInLinePost(body: body);
  }

  ///Auth Line
  @POST(path: '/api/v1/auth/sign-in/line', optionalBody: true)
  Future<chopper.Response<SignInResponse>> _apiV1AuthSignInLinePost({
    @Body() required LineSignIn? body,
  });

  ///Mobile Auth Apple
  Future<chopper.Response<SignInResponse>> apiV1AuthSignInAppleMobilePost({
    required AppleMobileSignIn? body,
  }) {
    generatedMapping.putIfAbsent(
      SignInResponse,
      () => SignInResponse.fromJsonFactory,
    );

    return _apiV1AuthSignInAppleMobilePost(body: body);
  }

  ///Mobile Auth Apple
  @POST(path: '/api/v1/auth/sign-in/apple/mobile', optionalBody: true)
  Future<chopper.Response<SignInResponse>> _apiV1AuthSignInAppleMobilePost({
    @Body() required AppleMobileSignIn? body,
  });

  ///Mobile Auth Google
  Future<chopper.Response<SignInResponse>> apiV1AuthSignInGoogleMobilePost({
    required GoogleMobileSignIn? body,
  }) {
    generatedMapping.putIfAbsent(
      SignInResponse,
      () => SignInResponse.fromJsonFactory,
    );

    return _apiV1AuthSignInGoogleMobilePost(body: body);
  }

  ///Mobile Auth Google
  @POST(path: '/api/v1/auth/sign-in/google/mobile', optionalBody: true)
  Future<chopper.Response<SignInResponse>> _apiV1AuthSignInGoogleMobilePost({
    @Body() required GoogleMobileSignIn? body,
  });

  ///Get Me
  Future<chopper.Response<UserProfile>> apiV1AuthMeGet() {
    generatedMapping.putIfAbsent(
      UserProfile,
      () => UserProfile.fromJsonFactory,
    );

    return _apiV1AuthMeGet();
  }

  ///Get Me
  @GET(path: '/api/v1/auth/me')
  Future<chopper.Response<UserProfile>> _apiV1AuthMeGet();

  ///Delete Account
  Future<chopper.Response<UserPublicViewWithId>> apiV1AuthMeDelete({
    required DeleteAccount? body,
  }) {
    generatedMapping.putIfAbsent(
      UserPublicViewWithId,
      () => UserPublicViewWithId.fromJsonFactory,
    );

    return _apiV1AuthMeDelete(body: body);
  }

  ///Delete Account
  @DELETE(path: '/api/v1/auth/me')
  Future<chopper.Response<UserPublicViewWithId>> _apiV1AuthMeDelete({
    @Body() required DeleteAccount? body,
  });

  ///Refresh Token
  Future<chopper.Response<AccessTokenResponse>> apiV1AuthRefreshTokenPost({
    required RefreshToken? body,
  }) {
    generatedMapping.putIfAbsent(
      AccessTokenResponse,
      () => AccessTokenResponse.fromJsonFactory,
    );

    return _apiV1AuthRefreshTokenPost(body: body);
  }

  ///Refresh Token
  @POST(path: '/api/v1/auth/refresh-token', optionalBody: true)
  Future<chopper.Response<AccessTokenResponse>> _apiV1AuthRefreshTokenPost({
    @Body() required RefreshToken? body,
  });

  ///Request Otp For Verify
  Future<chopper.Response<RequestOTPResponse>>
  apiV1AuthRequestOtpForVerifyPost({required RequestOTP? body}) {
    generatedMapping.putIfAbsent(
      RequestOTPResponse,
      () => RequestOTPResponse.fromJsonFactory,
    );

    return _apiV1AuthRequestOtpForVerifyPost(body: body);
  }

  ///Request Otp For Verify
  @POST(path: '/api/v1/auth/request-otp-for-verify', optionalBody: true)
  Future<chopper.Response<RequestOTPResponse>>
  _apiV1AuthRequestOtpForVerifyPost({@Body() required RequestOTP? body});

  ///Verify Otp
  Future<chopper.Response<VerifyOTPResponse>> apiV1AuthVerifyOtpPost({
    required VerifyOTP? body,
  }) {
    generatedMapping.putIfAbsent(
      VerifyOTPResponse,
      () => VerifyOTPResponse.fromJsonFactory,
    );

    return _apiV1AuthVerifyOtpPost(body: body);
  }

  ///Verify Otp
  @POST(path: '/api/v1/auth/verify-otp', optionalBody: true)
  Future<chopper.Response<VerifyOTPResponse>> _apiV1AuthVerifyOtpPost({
    @Body() required VerifyOTP? body,
  });

  ///Cancel Otp
  ///@param request_id
  Future<chopper.Response> apiV1AuthRequestIdCancelOtpDelete({
    required String? requestId,
  }) {
    return _apiV1AuthRequestIdCancelOtpDelete(requestId: requestId);
  }

  ///Cancel Otp
  ///@param request_id
  @DELETE(path: '/api/v1/auth/{request_id}/cancel_otp')
  Future<chopper.Response> _apiV1AuthRequestIdCancelOtpDelete({
    @Path('request_id') required String? requestId,
  });

  ///Request Reset Password Email
  Future<chopper.Response> apiV1AuthForgotPasswordPost({
    required RequestForgotPasswordEmail? body,
  }) {
    return _apiV1AuthForgotPasswordPost(body: body);
  }

  ///Request Reset Password Email
  @POST(path: '/api/v1/auth/forgot-password', optionalBody: true)
  Future<chopper.Response> _apiV1AuthForgotPasswordPost({
    @Body() required RequestForgotPasswordEmail? body,
  });

  ///Verify Reset Password Token
  Future<chopper.Response> apiV1AuthVerifyResetPasswordTokenPost({
    required VerifyResetPasswordToken? body,
  }) {
    return _apiV1AuthVerifyResetPasswordTokenPost(body: body);
  }

  ///Verify Reset Password Token
  @POST(path: '/api/v1/auth/verify-reset-password-token', optionalBody: true)
  Future<chopper.Response> _apiV1AuthVerifyResetPasswordTokenPost({
    @Body() required VerifyResetPasswordToken? body,
  });

  ///Reset Password
  Future<chopper.Response> apiV1AuthResetPasswordPost({
    required ResetPassword? body,
  }) {
    return _apiV1AuthResetPasswordPost(body: body);
  }

  ///Reset Password
  @POST(path: '/api/v1/auth/reset-password', optionalBody: true)
  Future<chopper.Response> _apiV1AuthResetPasswordPost({
    @Body() required ResetPassword? body,
  });

  ///Get Published Challenges
  Future<chopper.Response<List<ChallengePublicView>>> apiV1ChallengesGet() {
    generatedMapping.putIfAbsent(
      ChallengePublicView,
      () => ChallengePublicView.fromJsonFactory,
    );

    return _apiV1ChallengesGet();
  }

  ///Get Published Challenges
  @GET(path: '/api/v1/challenges')
  Future<chopper.Response<List<ChallengePublicView>>> _apiV1ChallengesGet();

  ///Get Published Challenge By Id
  ///@param challenge_id
  Future<chopper.Response<ChallengeWithJoinedTeam>>
  apiV1ChallengesChallengeIdGet({required String? challengeId}) {
    generatedMapping.putIfAbsent(
      ChallengeWithJoinedTeam,
      () => ChallengeWithJoinedTeam.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdGet(challengeId: challengeId);
  }

  ///Get Published Challenge By Id
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}')
  Future<chopper.Response<ChallengeWithJoinedTeam>>
  _apiV1ChallengesChallengeIdGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Image
  ///@param challenge_id
  Future<chopper.Response> apiV1ChallengesChallengeIdChallengeImageGet({
    required String? challengeId,
  }) {
    return _apiV1ChallengesChallengeIdChallengeImageGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Image
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/challenge-image')
  Future<chopper.Response> _apiV1ChallengesChallengeIdChallengeImageGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Teams
  ///@param challenge_id
  Future<chopper.Response<List<ChallengeTeamPublicView>>>
  apiV1ChallengesChallengeIdChallengeTeamsGet({required String? challengeId}) {
    generatedMapping.putIfAbsent(
      ChallengeTeamPublicView,
      () => ChallengeTeamPublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdChallengeTeamsGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Teams
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/challenge-teams')
  Future<chopper.Response<List<ChallengeTeamPublicView>>>
  _apiV1ChallengesChallengeIdChallengeTeamsGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Team By Id
  ///@param challenge_id
  ///@param challenge_team_id
  Future<chopper.Response<ChallengeTeamPublicView>>
  apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdGet({
    required String? challengeId,
    required String? challengeTeamId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeamPublicView,
      () => ChallengeTeamPublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdGet(
      challengeId: challengeId,
      challengeTeamId: challengeTeamId,
    );
  }

  ///Get Challenge Team By Id
  ///@param challenge_id
  ///@param challenge_team_id
  @GET(
    path:
        '/api/v1/challenges/{challenge_id}/challenge-teams/{challenge_team_id}',
  )
  Future<chopper.Response<ChallengeTeamPublicView>>
  _apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdGet({
    @Path('challenge_id') required String? challengeId,
    @Path('challenge_team_id') required String? challengeTeamId,
  });

  ///Join Team
  ///@param challenge_id
  ///@param challenge_team_id
  Future<chopper.Response<ChallengeTeamMember>>
  apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdJoinPost({
    required String? challengeId,
    required String? challengeTeamId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeamMember,
      () => ChallengeTeamMember.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdJoinPost(
      challengeId: challengeId,
      challengeTeamId: challengeTeamId,
    );
  }

  ///Join Team
  ///@param challenge_id
  ///@param challenge_team_id
  @POST(
    path:
        '/api/v1/challenges/{challenge_id}/challenge-teams/{challenge_team_id}/join',
    optionalBody: true,
  )
  Future<chopper.Response<ChallengeTeamMember>>
  _apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdJoinPost({
    @Path('challenge_id') required String? challengeId,
    @Path('challenge_team_id') required String? challengeTeamId,
  });

  ///Get Challenge Gashapon Machines
  ///@param challenge_id
  Future<chopper.Response<List<GashaponMachinePublicView>>>
  apiV1ChallengesChallengeIdGashaponMachinesGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachinePublicView,
      () => GashaponMachinePublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdGashaponMachinesGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Gashapon Machines
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/gashapon-machines')
  Future<chopper.Response<List<GashaponMachinePublicView>>>
  _apiV1ChallengesChallengeIdGashaponMachinesGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get User Challenge Progress
  ///@param challenge_id
  Future<chopper.Response<UserChallengeProgressPublicView>>
  apiV1ChallengesChallengeIdUserChallengeProgressGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      UserChallengeProgressPublicView,
      () => UserChallengeProgressPublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdUserChallengeProgressGet(
      challengeId: challengeId,
    );
  }

  ///Get User Challenge Progress
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/user-challenge-progress')
  Future<chopper.Response<UserChallengeProgressPublicView>>
  _apiV1ChallengesChallengeIdUserChallengeProgressGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Create Or Update User Challenge Progress
  ///@param challenge_id
  Future<chopper.Response<UserChallengeProgressPublicView>>
  apiV1ChallengesChallengeIdUserChallengeProgressPost({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      UserChallengeProgressPublicView,
      () => UserChallengeProgressPublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdUserChallengeProgressPost(
      challengeId: challengeId,
    );
  }

  ///Create Or Update User Challenge Progress
  ///@param challenge_id
  @POST(
    path: '/api/v1/challenges/{challenge_id}/user-challenge-progress',
    optionalBody: true,
  )
  Future<chopper.Response<UserChallengeProgressPublicView>>
  _apiV1ChallengesChallengeIdUserChallengeProgressPost({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Leaderboard
  ///@param challenge_id
  Future<chopper.Response<List<ChallengeTeamProgressPublicView>>>
  apiV1ChallengesChallengeIdLeaderboardGet({required String? challengeId}) {
    generatedMapping.putIfAbsent(
      ChallengeTeamProgressPublicView,
      () => ChallengeTeamProgressPublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdLeaderboardGet(challengeId: challengeId);
  }

  ///Get Challenge Leaderboard
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/leaderboard')
  Future<chopper.Response<List<ChallengeTeamProgressPublicView>>>
  _apiV1ChallengesChallengeIdLeaderboardGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get My Challenge Summary
  ///@param challenge_id
  Future<chopper.Response<UserChallengeSummary>>
  apiV1ChallengesChallengeIdMyProgressSummaryGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      UserChallengeSummary,
      () => UserChallengeSummary.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdMyProgressSummaryGet(
      challengeId: challengeId,
    );
  }

  ///Get My Challenge Summary
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/my-progress-summary')
  Future<chopper.Response<UserChallengeSummary>>
  _apiV1ChallengesChallengeIdMyProgressSummaryGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Claim Challenge Reward
  ///@param challenge_id
  Future<chopper.Response<RewardTier>>
  apiV1ChallengesChallengeIdClaimRewardPost({required String? challengeId}) {
    generatedMapping.putIfAbsent(RewardTier, () => RewardTier.fromJsonFactory);

    return _apiV1ChallengesChallengeIdClaimRewardPost(challengeId: challengeId);
  }

  ///Claim Challenge Reward
  ///@param challenge_id
  @POST(
    path: '/api/v1/challenges/{challenge_id}/claim-reward',
    optionalBody: true,
  )
  Future<chopper.Response<RewardTier>>
  _apiV1ChallengesChallengeIdClaimRewardPost({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Introductions
  Future<chopper.Response<List<Introduction>>> apiV1IntroductionsGet() {
    generatedMapping.putIfAbsent(
      Introduction,
      () => Introduction.fromJsonFactory,
    );

    return _apiV1IntroductionsGet();
  }

  ///Get Introductions
  @GET(path: '/api/v1/introductions')
  Future<chopper.Response<List<Introduction>>> _apiV1IntroductionsGet();

  ///Get Introduction Image File
  ///@param introduction_id
  Future<chopper.Response> apiV1IntroductionsIntroductionIdImageFileGet({
    required String? introductionId,
  }) {
    return _apiV1IntroductionsIntroductionIdImageFileGet(
      introductionId: introductionId,
    );
  }

  ///Get Introduction Image File
  ///@param introduction_id
  @GET(path: '/api/v1/introductions/{introduction_id}/image-file')
  Future<chopper.Response> _apiV1IntroductionsIntroductionIdImageFileGet({
    @Path('introduction_id') required String? introductionId,
  });

  ///Get Introduction Video File
  ///@param introduction_id
  Future<chopper.Response> apiV1IntroductionsIntroductionIdVideoFileGet({
    required String? introductionId,
  }) {
    return _apiV1IntroductionsIntroductionIdVideoFileGet(
      introductionId: introductionId,
    );
  }

  ///Get Introduction Video File
  ///@param introduction_id
  @GET(path: '/api/v1/introductions/{introduction_id}/video-file')
  Future<chopper.Response> _apiV1IntroductionsIntroductionIdVideoFileGet({
    @Path('introduction_id') required String? introductionId,
  });

  ///Get Popup
  Future<chopper.Response<List<Popup>>> apiV1BackOfficePopupsGet() {
    generatedMapping.putIfAbsent(Popup, () => Popup.fromJsonFactory);

    return _apiV1BackOfficePopupsGet();
  }

  ///Get Popup
  @GET(path: '/api/v1/back-office/popups')
  Future<chopper.Response<List<Popup>>> _apiV1BackOfficePopupsGet();

  ///Create Popup
  Future<chopper.Response<Popup>> apiV1BackOfficePopupsPost({
    required CreatePopup? body,
  }) {
    generatedMapping.putIfAbsent(Popup, () => Popup.fromJsonFactory);

    return _apiV1BackOfficePopupsPost(body: body);
  }

  ///Create Popup
  @POST(path: '/api/v1/back-office/popups', optionalBody: true)
  Future<chopper.Response<Popup>> _apiV1BackOfficePopupsPost({
    @Body() required CreatePopup? body,
  });

  ///Get Popup By Id
  ///@param popup_id
  Future<chopper.Response<Popup>> apiV1BackOfficePopupsPopupIdGet({
    required String? popupId,
  }) {
    generatedMapping.putIfAbsent(Popup, () => Popup.fromJsonFactory);

    return _apiV1BackOfficePopupsPopupIdGet(popupId: popupId);
  }

  ///Get Popup By Id
  ///@param popup_id
  @GET(path: '/api/v1/back-office/popups/{popup_id}')
  Future<chopper.Response<Popup>> _apiV1BackOfficePopupsPopupIdGet({
    @Path('popup_id') required String? popupId,
  });

  ///Update Popup
  ///@param popup_id
  Future<chopper.Response<Popup>> apiV1BackOfficePopupsPopupIdPut({
    required String? popupId,
    required CreatePopup? body,
  }) {
    generatedMapping.putIfAbsent(Popup, () => Popup.fromJsonFactory);

    return _apiV1BackOfficePopupsPopupIdPut(popupId: popupId, body: body);
  }

  ///Update Popup
  ///@param popup_id
  @PUT(path: '/api/v1/back-office/popups/{popup_id}', optionalBody: true)
  Future<chopper.Response<Popup>> _apiV1BackOfficePopupsPopupIdPut({
    @Path('popup_id') required String? popupId,
    @Body() required CreatePopup? body,
  });

  ///Delete Popup
  ///@param popup_id
  Future<chopper.Response<Popup>> apiV1BackOfficePopupsPopupIdDelete({
    required String? popupId,
  }) {
    generatedMapping.putIfAbsent(Popup, () => Popup.fromJsonFactory);

    return _apiV1BackOfficePopupsPopupIdDelete(popupId: popupId);
  }

  ///Delete Popup
  ///@param popup_id
  @DELETE(path: '/api/v1/back-office/popups/{popup_id}')
  Future<chopper.Response<Popup>> _apiV1BackOfficePopupsPopupIdDelete({
    @Path('popup_id') required String? popupId,
  });

  ///Upload Popup Image
  ///@param popup_id
  Future<chopper.Response> apiV1BackOfficePopupsPopupIdPopupImagePost({
    required String? popupId,
    required BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost
    body,
  }) {
    return _apiV1BackOfficePopupsPopupIdPopupImagePost(
      popupId: popupId,
      body: body,
    );
  }

  ///Upload Popup Image
  ///@param popup_id
  @POST(
    path: '/api/v1/back-office/popups/{popup_id}/popup-image',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response> _apiV1BackOfficePopupsPopupIdPopupImagePost({
    @Path('popup_id') required String? popupId,
    @Part()
    required BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost
    body,
  });

  ///Delete Popup Image
  ///@param popup_id
  Future<chopper.Response<Popup>> apiV1BackOfficePopupsPopupIdPopupImageDelete({
    required String? popupId,
  }) {
    generatedMapping.putIfAbsent(Popup, () => Popup.fromJsonFactory);

    return _apiV1BackOfficePopupsPopupIdPopupImageDelete(popupId: popupId);
  }

  ///Delete Popup Image
  ///@param popup_id
  @DELETE(path: '/api/v1/back-office/popups/{popup_id}/popup-image')
  Future<chopper.Response<Popup>>
  _apiV1BackOfficePopupsPopupIdPopupImageDelete({
    @Path('popup_id') required String? popupId,
  });

  ///Get Popup Image
  ///@param popup_id
  Future<chopper.Response> apiV1BackOfficePopupsPopupIdPopupImageGet({
    required String? popupId,
  }) {
    return _apiV1BackOfficePopupsPopupIdPopupImageGet(popupId: popupId);
  }

  ///Get Popup Image
  ///@param popup_id
  @GET(path: '/api/v1/back-office/popups/{popup_id}/popup-image')
  Future<chopper.Response> _apiV1BackOfficePopupsPopupIdPopupImageGet({
    @Path('popup_id') required String? popupId,
  });

  ///Sign Up
  Future<chopper.Response<BackOfficeUser>> apiV1BackOfficeAuthSignUpPost({
    required BackOfficeUserSignUp? body,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeAuthSignUpPost(body: body);
  }

  ///Sign Up
  @POST(path: '/api/v1/back-office/auth/sign-up', optionalBody: true)
  Future<chopper.Response<BackOfficeUser>> _apiV1BackOfficeAuthSignUpPost({
    @Body() required BackOfficeUserSignUp? body,
  });

  ///Sign In
  Future<chopper.Response<BackOfficeUserSignInResponse>>
  apiV1BackOfficeAuthSignInPost({required BackOfficeUserSignIn? body}) {
    generatedMapping.putIfAbsent(
      BackOfficeUserSignInResponse,
      () => BackOfficeUserSignInResponse.fromJsonFactory,
    );

    return _apiV1BackOfficeAuthSignInPost(body: body);
  }

  ///Sign In
  @POST(path: '/api/v1/back-office/auth/sign-in', optionalBody: true)
  Future<chopper.Response<BackOfficeUserSignInResponse>>
  _apiV1BackOfficeAuthSignInPost({@Body() required BackOfficeUserSignIn? body});

  ///Refresh Token
  Future<chopper.Response<AccessTokenResponse>>
  apiV1BackOfficeAuthRefreshTokenPost({required RefreshToken? body}) {
    generatedMapping.putIfAbsent(
      AccessTokenResponse,
      () => AccessTokenResponse.fromJsonFactory,
    );

    return _apiV1BackOfficeAuthRefreshTokenPost(body: body);
  }

  ///Refresh Token
  @POST(path: '/api/v1/back-office/auth/refresh-token', optionalBody: true)
  Future<chopper.Response<AccessTokenResponse>>
  _apiV1BackOfficeAuthRefreshTokenPost({@Body() required RefreshToken? body});

  ///Get Me
  Future<chopper.Response<BackOfficeUser>> apiV1BackOfficeAuthMeGet() {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeAuthMeGet();
  }

  ///Get Me
  @GET(path: '/api/v1/back-office/auth/me')
  Future<chopper.Response<BackOfficeUser>> _apiV1BackOfficeAuthMeGet();

  ///Setup Password
  Future<chopper.Response<BackOfficeUser>>
  apiV1BackOfficeAuthSetupPasswordPost({
    required BackOfficeUserSetupPassword? body,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeAuthSetupPasswordPost(body: body);
  }

  ///Setup Password
  @POST(path: '/api/v1/back-office/auth/setup-password', optionalBody: true)
  Future<chopper.Response<BackOfficeUser>>
  _apiV1BackOfficeAuthSetupPasswordPost({
    @Body() required BackOfficeUserSetupPassword? body,
  });

  ///Delete Challenge Team Member
  ///@param challenge_team_member_id
  Future<chopper.Response<ChallengeTeamMember>>
  apiV1BackOfficeChallengeTeamMembersChallengeTeamMemberIdDelete({
    required String? challengeTeamMemberId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeamMember,
      () => ChallengeTeamMember.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengeTeamMembersChallengeTeamMemberIdDelete(
      challengeTeamMemberId: challengeTeamMemberId,
    );
  }

  ///Delete Challenge Team Member
  ///@param challenge_team_member_id
  @DELETE(
    path:
        '/api/v1/back-office/challenge-team-members/{challenge_team_member_id}',
  )
  Future<chopper.Response<ChallengeTeamMember>>
  _apiV1BackOfficeChallengeTeamMembersChallengeTeamMemberIdDelete({
    @Path('challenge_team_member_id') required String? challengeTeamMemberId,
  });

  ///Get Qr Locations
  ///@param name
  ///@param shop
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageQrLocation>>
  apiV1BackOfficeQrLocationsGet({
    String? name,
    String? shop,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageQrLocation,
      () => CustomizedPageQrLocation.fromJsonFactory,
    );

    return _apiV1BackOfficeQrLocationsGet(
      name: name,
      shop: shop,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Qr Locations
  ///@param name
  ///@param shop
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/qr-locations')
  Future<chopper.Response<CustomizedPageQrLocation>>
  _apiV1BackOfficeQrLocationsGet({
    @Query('name') String? name,
    @Query('shop') String? shop,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Qr Location
  Future<chopper.Response<QrLocation>> apiV1BackOfficeQrLocationsPost({
    required BodyCreateQrLocationApiV1BackOfficeQrLocationsPost body,
  }) {
    generatedMapping.putIfAbsent(QrLocation, () => QrLocation.fromJsonFactory);

    return _apiV1BackOfficeQrLocationsPost(body: body);
  }

  ///Create Qr Location
  @POST(path: '/api/v1/back-office/qr-locations', optionalBody: true)
  @Multipart()
  Future<chopper.Response<QrLocation>> _apiV1BackOfficeQrLocationsPost({
    @Part() required BodyCreateQrLocationApiV1BackOfficeQrLocationsPost body,
  });

  ///Get Qr Location List
  Future<chopper.Response> apiV1BackOfficeQrLocationsListGet() {
    return _apiV1BackOfficeQrLocationsListGet();
  }

  ///Get Qr Location List
  @GET(path: '/api/v1/back-office/qr-locations/list')
  Future<chopper.Response> _apiV1BackOfficeQrLocationsListGet();

  ///Get Qr Location By Id
  ///@param qr_location_id
  Future<chopper.Response<QrLocation>>
  apiV1BackOfficeQrLocationsQrLocationIdGet({required String? qrLocationId}) {
    generatedMapping.putIfAbsent(QrLocation, () => QrLocation.fromJsonFactory);

    return _apiV1BackOfficeQrLocationsQrLocationIdGet(
      qrLocationId: qrLocationId,
    );
  }

  ///Get Qr Location By Id
  ///@param qr_location_id
  @GET(path: '/api/v1/back-office/qr-locations/{qr_location_id}')
  Future<chopper.Response<QrLocation>>
  _apiV1BackOfficeQrLocationsQrLocationIdGet({
    @Path('qr_location_id') required String? qrLocationId,
  });

  ///Update Qr Location
  ///@param qr_location_id
  ///@param delete_location_image
  Future<chopper.Response<QrLocation>>
  apiV1BackOfficeQrLocationsQrLocationIdPut({
    required String? qrLocationId,
    bool? deleteLocationImage,
    required BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut body,
  }) {
    generatedMapping.putIfAbsent(QrLocation, () => QrLocation.fromJsonFactory);

    return _apiV1BackOfficeQrLocationsQrLocationIdPut(
      qrLocationId: qrLocationId,
      deleteLocationImage: deleteLocationImage,
      body: body,
    );
  }

  ///Update Qr Location
  ///@param qr_location_id
  ///@param delete_location_image
  @PUT(
    path: '/api/v1/back-office/qr-locations/{qr_location_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<QrLocation>>
  _apiV1BackOfficeQrLocationsQrLocationIdPut({
    @Path('qr_location_id') required String? qrLocationId,
    @Query('delete_location_image') bool? deleteLocationImage,
    @Part()
    required BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut body,
  });

  ///Delete Qr Location
  ///@param qr_location_id
  Future<chopper.Response<QrLocation>>
  apiV1BackOfficeQrLocationsQrLocationIdDelete({
    required String? qrLocationId,
  }) {
    generatedMapping.putIfAbsent(QrLocation, () => QrLocation.fromJsonFactory);

    return _apiV1BackOfficeQrLocationsQrLocationIdDelete(
      qrLocationId: qrLocationId,
    );
  }

  ///Delete Qr Location
  ///@param qr_location_id
  @DELETE(path: '/api/v1/back-office/qr-locations/{qr_location_id}')
  Future<chopper.Response<QrLocation>>
  _apiV1BackOfficeQrLocationsQrLocationIdDelete({
    @Path('qr_location_id') required String? qrLocationId,
  });

  ///Get Location Image
  ///@param qr_location_id
  Future<chopper.Response>
  apiV1BackOfficeQrLocationsQrLocationIdLocationImageGet({
    required String? qrLocationId,
  }) {
    return _apiV1BackOfficeQrLocationsQrLocationIdLocationImageGet(
      qrLocationId: qrLocationId,
    );
  }

  ///Get Location Image
  ///@param qr_location_id
  @GET(path: '/api/v1/back-office/qr-locations/{qr_location_id}/location-image')
  Future<chopper.Response>
  _apiV1BackOfficeQrLocationsQrLocationIdLocationImageGet({
    @Path('qr_location_id') required String? qrLocationId,
  });

  ///Delete Location Image
  ///@param qr_location_id
  Future<chopper.Response<QrLocation>>
  apiV1BackOfficeQrLocationsQrLocationIdLocationImageDelete({
    required String? qrLocationId,
  }) {
    generatedMapping.putIfAbsent(QrLocation, () => QrLocation.fromJsonFactory);

    return _apiV1BackOfficeQrLocationsQrLocationIdLocationImageDelete(
      qrLocationId: qrLocationId,
    );
  }

  ///Delete Location Image
  ///@param qr_location_id
  @DELETE(
    path: '/api/v1/back-office/qr-locations/{qr_location_id}/location-image',
  )
  Future<chopper.Response<QrLocation>>
  _apiV1BackOfficeQrLocationsQrLocationIdLocationImageDelete({
    @Path('qr_location_id') required String? qrLocationId,
  });

  ///Get Gashapon Items
  ///@param name
  ///@param item_format
  ///@param item_type
  ///@param delivery_method
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageGashaponItem>>
  apiV1BackOfficeGashaponItemsGet({
    String? name,
    String? itemFormat,
    String? itemType,
    String? deliveryMethod,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageGashaponItem,
      () => CustomizedPageGashaponItem.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponItemsGet(
      name: name,
      itemFormat: itemFormat,
      itemType: itemType,
      deliveryMethod: deliveryMethod,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Gashapon Items
  ///@param name
  ///@param item_format
  ///@param item_type
  ///@param delivery_method
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/gashapon-items')
  Future<chopper.Response<CustomizedPageGashaponItem>>
  _apiV1BackOfficeGashaponItemsGet({
    @Query('name') String? name,
    @Query('item_format') String? itemFormat,
    @Query('item_type') String? itemType,
    @Query('delivery_method') String? deliveryMethod,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Gashapon Item
  Future<chopper.Response<GashaponItem>> apiV1BackOfficeGashaponItemsPost({
    required BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponItem,
      () => GashaponItem.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponItemsPost(body: body);
  }

  ///Create Gashapon Item
  @POST(path: '/api/v1/back-office/gashapon-items', optionalBody: true)
  @Multipart()
  Future<chopper.Response<GashaponItem>> _apiV1BackOfficeGashaponItemsPost({
    @Part()
    required BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost body,
  });

  ///Get Gashapon Item List
  Future<chopper.Response> apiV1BackOfficeGashaponItemsListGet() {
    return _apiV1BackOfficeGashaponItemsListGet();
  }

  ///Get Gashapon Item List
  @GET(path: '/api/v1/back-office/gashapon-items/list')
  Future<chopper.Response> _apiV1BackOfficeGashaponItemsListGet();

  ///Get Gashapon Item By Id
  ///@param gashapon_item_id
  Future<chopper.Response<GashaponItem>>
  apiV1BackOfficeGashaponItemsGashaponItemIdGet({
    required String? gashaponItemId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponItem,
      () => GashaponItem.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponItemsGashaponItemIdGet(
      gashaponItemId: gashaponItemId,
    );
  }

  ///Get Gashapon Item By Id
  ///@param gashapon_item_id
  @GET(path: '/api/v1/back-office/gashapon-items/{gashapon_item_id}')
  Future<chopper.Response<GashaponItem>>
  _apiV1BackOfficeGashaponItemsGashaponItemIdGet({
    @Path('gashapon_item_id') required String? gashaponItemId,
  });

  ///Update Gashapon Item
  ///@param gashapon_item_id
  ///@param delete_gashapon_item_image
  Future<chopper.Response<GashaponItem>>
  apiV1BackOfficeGashaponItemsGashaponItemIdPut({
    required String? gashaponItemId,
    bool? deleteGashaponItemImage,
    required BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut
    body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponItem,
      () => GashaponItem.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponItemsGashaponItemIdPut(
      gashaponItemId: gashaponItemId,
      deleteGashaponItemImage: deleteGashaponItemImage,
      body: body,
    );
  }

  ///Update Gashapon Item
  ///@param gashapon_item_id
  ///@param delete_gashapon_item_image
  @PUT(
    path: '/api/v1/back-office/gashapon-items/{gashapon_item_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<GashaponItem>>
  _apiV1BackOfficeGashaponItemsGashaponItemIdPut({
    @Path('gashapon_item_id') required String? gashaponItemId,
    @Query('delete_gashapon_item_image') bool? deleteGashaponItemImage,
    @Part()
    required BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut
    body,
  });

  ///Delete Gashapon Item
  ///@param gashapon_item_id
  Future<chopper.Response<GashaponItem>>
  apiV1BackOfficeGashaponItemsGashaponItemIdDelete({
    required String? gashaponItemId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponItem,
      () => GashaponItem.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponItemsGashaponItemIdDelete(
      gashaponItemId: gashaponItemId,
    );
  }

  ///Delete Gashapon Item
  ///@param gashapon_item_id
  @DELETE(path: '/api/v1/back-office/gashapon-items/{gashapon_item_id}')
  Future<chopper.Response<GashaponItem>>
  _apiV1BackOfficeGashaponItemsGashaponItemIdDelete({
    @Path('gashapon_item_id') required String? gashaponItemId,
  });

  ///Get Gashapon Item Image
  ///@param gashapon_item_id
  Future<chopper.Response>
  apiV1BackOfficeGashaponItemsGashaponItemIdGashaponItemImageGet({
    required String? gashaponItemId,
  }) {
    return _apiV1BackOfficeGashaponItemsGashaponItemIdGashaponItemImageGet(
      gashaponItemId: gashaponItemId,
    );
  }

  ///Get Gashapon Item Image
  ///@param gashapon_item_id
  @GET(
    path:
        '/api/v1/back-office/gashapon-items/{gashapon_item_id}/gashapon-item-image',
  )
  Future<chopper.Response>
  _apiV1BackOfficeGashaponItemsGashaponItemIdGashaponItemImageGet({
    @Path('gashapon_item_id') required String? gashaponItemId,
  });

  ///Get User Gashapon Rewards
  ///@param shipping_info_exists
  ///@param order_id
  ///@param gashapon_item_id
  ///@param status
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserGashaponReward>>
  apiV1BackOfficeUserGashaponRewardsGet({
    bool? shippingInfoExists,
    String? orderId,
    String? gashaponItemId,
    String? status,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserGashaponReward,
      () => CustomizedPageUserGashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeUserGashaponRewardsGet(
      shippingInfoExists: shippingInfoExists,
      orderId: orderId,
      gashaponItemId: gashaponItemId,
      status: status,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get User Gashapon Rewards
  ///@param shipping_info_exists
  ///@param order_id
  ///@param gashapon_item_id
  ///@param status
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/user-gashapon-rewards')
  Future<chopper.Response<CustomizedPageUserGashaponReward>>
  _apiV1BackOfficeUserGashaponRewardsGet({
    @Query('shipping_info_exists') bool? shippingInfoExists,
    @Query('order_id') String? orderId,
    @Query('gashapon_item_id') String? gashaponItemId,
    @Query('status') String? status,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Get User Gashapon Reward By Id
  ///@param user_gashapon_reward_id
  Future<chopper.Response<UserGashaponReward>>
  apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdGet({
    required String? userGashaponRewardId,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponReward,
      () => UserGashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdGet(
      userGashaponRewardId: userGashaponRewardId,
    );
  }

  ///Get User Gashapon Reward By Id
  ///@param user_gashapon_reward_id
  @GET(
    path: '/api/v1/back-office/user-gashapon-rewards/{user_gashapon_reward_id}',
  )
  Future<chopper.Response<UserGashaponReward>>
  _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdGet({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
  });

  ///Edit Shipping Info
  ///@param user_gashapon_reward_id
  Future<chopper.Response<UserGashaponReward>>
  apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoPut({
    required String? userGashaponRewardId,
    required EditShippingInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponReward,
      () => UserGashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoPut(
      userGashaponRewardId: userGashaponRewardId,
      body: body,
    );
  }

  ///Edit Shipping Info
  ///@param user_gashapon_reward_id
  @PUT(
    path:
        '/api/v1/back-office/user-gashapon-rewards/{user_gashapon_reward_id}/shipping-info',
    optionalBody: true,
  )
  Future<chopper.Response<UserGashaponReward>>
  _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoPut({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
    @Body() required EditShippingInfo? body,
  });

  ///Delete Shipping Info
  ///@param user_gashapon_reward_id
  Future<chopper.Response<UserGashaponReward>>
  apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoDelete({
    required String? userGashaponRewardId,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponReward,
      () => UserGashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoDelete(
      userGashaponRewardId: userGashaponRewardId,
    );
  }

  ///Delete Shipping Info
  ///@param user_gashapon_reward_id
  @DELETE(
    path:
        '/api/v1/back-office/user-gashapon-rewards/{user_gashapon_reward_id}/shipping-info',
  )
  Future<chopper.Response<UserGashaponReward>>
  _apiV1BackOfficeUserGashaponRewardsUserGashaponRewardIdShippingInfoDelete({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
  });

  ///Get Users
  ///@param username
  ///@param name
  ///@param email
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUser>> apiV1BackOfficeUsersGet({
    String? username,
    String? name,
    String? email,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUser,
      () => CustomizedPageUser.fromJsonFactory,
    );

    return _apiV1BackOfficeUsersGet(
      username: username,
      name: name,
      email: email,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Users
  ///@param username
  ///@param name
  ///@param email
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/users')
  Future<chopper.Response<CustomizedPageUser>> _apiV1BackOfficeUsersGet({
    @Query('username') String? username,
    @Query('name') String? name,
    @Query('email') String? email,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create User
  Future<chopper.Response<User>> apiV1BackOfficeUsersPost({
    required SignUp? body,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1BackOfficeUsersPost(body: body);
  }

  ///Create User
  @POST(path: '/api/v1/back-office/users', optionalBody: true)
  Future<chopper.Response<User>> _apiV1BackOfficeUsersPost({
    @Body() required SignUp? body,
  });

  ///Get Users List
  Future<chopper.Response> apiV1BackOfficeUsersListGet() {
    return _apiV1BackOfficeUsersListGet();
  }

  ///Get Users List
  @GET(path: '/api/v1/back-office/users/list')
  Future<chopper.Response> _apiV1BackOfficeUsersListGet();

  ///Get User By Id
  ///@param user_id
  Future<chopper.Response<User>> apiV1BackOfficeUsersUserIdGet({
    required String? userId,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1BackOfficeUsersUserIdGet(userId: userId);
  }

  ///Get User By Id
  ///@param user_id
  @GET(path: '/api/v1/back-office/users/{user_id}')
  Future<chopper.Response<User>> _apiV1BackOfficeUsersUserIdGet({
    @Path('user_id') required String? userId,
  });

  ///Update User
  ///@param user_id
  Future<chopper.Response<SignUp>> apiV1BackOfficeUsersUserIdPut({
    required String? userId,
    required SignUp? body,
  }) {
    generatedMapping.putIfAbsent(SignUp, () => SignUp.fromJsonFactory);

    return _apiV1BackOfficeUsersUserIdPut(userId: userId, body: body);
  }

  ///Update User
  ///@param user_id
  @PUT(path: '/api/v1/back-office/users/{user_id}', optionalBody: true)
  Future<chopper.Response<SignUp>> _apiV1BackOfficeUsersUserIdPut({
    @Path('user_id') required String? userId,
    @Body() required SignUp? body,
  });

  ///Delete User
  ///@param user_id
  Future<chopper.Response<User>> apiV1BackOfficeUsersUserIdDelete({
    required String? userId,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1BackOfficeUsersUserIdDelete(userId: userId);
  }

  ///Delete User
  ///@param user_id
  @DELETE(path: '/api/v1/back-office/users/{user_id}')
  Future<chopper.Response<User>> _apiV1BackOfficeUsersUserIdDelete({
    @Path('user_id') required String? userId,
  });

  ///Redeem With Scan Qr Code
  Future<chopper.Response> apiV1BackOfficeRedeemScanPost({
    required RedeemWithScan? body,
  }) {
    return _apiV1BackOfficeRedeemScanPost(body: body);
  }

  ///Redeem With Scan Qr Code
  @POST(path: '/api/v1/back-office/redeem/scan', optionalBody: true)
  Future<chopper.Response> _apiV1BackOfficeRedeemScanPost({
    @Body() required RedeemWithScan? body,
  });

  ///Redeem With Code
  Future<chopper.Response> apiV1BackOfficeRedeemCodePost({
    required RedeemWithCode? body,
  }) {
    return _apiV1BackOfficeRedeemCodePost(body: body);
  }

  ///Redeem With Code
  @POST(path: '/api/v1/back-office/redeem/code', optionalBody: true)
  Future<chopper.Response> _apiV1BackOfficeRedeemCodePost({
    @Body() required RedeemWithCode? body,
  });

  ///Export Step Transactions
  ///@param started_date
  ///@param ended_date
  ///@param user_ids
  ///@param challenge_ids
  Future<chopper.Response> apiV1BackOfficeExportsStepTransactionsGet({
    String? startedDate,
    String? endedDate,
    List? userIds,
    List? challengeIds,
  }) {
    return _apiV1BackOfficeExportsStepTransactionsGet(
      startedDate: startedDate,
      endedDate: endedDate,
      userIds: userIds,
      challengeIds: challengeIds,
    );
  }

  ///Export Step Transactions
  ///@param started_date
  ///@param ended_date
  ///@param user_ids
  ///@param challenge_ids
  @GET(path: '/api/v1/back-office/exports/step-transactions')
  Future<chopper.Response> _apiV1BackOfficeExportsStepTransactionsGet({
    @Query('started_date') String? startedDate,
    @Query('ended_date') String? endedDate,
    @Query('user_ids') List? userIds,
    @Query('challenge_ids') List? challengeIds,
  });

  ///Get Highlights
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageHighlight>>
  apiV1BackOfficeHighlightsGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageHighlight,
      () => CustomizedPageHighlight.fromJsonFactory,
    );

    return _apiV1BackOfficeHighlightsGet(page: page, size: size);
  }

  ///Get Highlights
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/highlights')
  Future<chopper.Response<CustomizedPageHighlight>>
  _apiV1BackOfficeHighlightsGet({
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Highlight
  Future<chopper.Response<Highlight>> apiV1BackOfficeHighlightsPost({
    required CreateOrUpdateHighlight? body,
  }) {
    generatedMapping.putIfAbsent(Highlight, () => Highlight.fromJsonFactory);

    return _apiV1BackOfficeHighlightsPost(body: body);
  }

  ///Create Highlight
  @POST(path: '/api/v1/back-office/highlights', optionalBody: true)
  Future<chopper.Response<Highlight>> _apiV1BackOfficeHighlightsPost({
    @Body() required CreateOrUpdateHighlight? body,
  });

  ///Get Highlight By Id
  ///@param highlight_id
  Future<chopper.Response<Highlight>> apiV1BackOfficeHighlightsHighlightIdGet({
    required Object? highlightId,
  }) {
    generatedMapping.putIfAbsent(Highlight, () => Highlight.fromJsonFactory);

    return _apiV1BackOfficeHighlightsHighlightIdGet(highlightId: highlightId);
  }

  ///Get Highlight By Id
  ///@param highlight_id
  @GET(path: '/api/v1/back-office/highlights/{highlight_id}')
  Future<chopper.Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdGet({
    @Path('highlight_id') required Object? highlightId,
  });

  ///Update Highlight
  ///@param highlight_id
  Future<chopper.Response<Highlight>> apiV1BackOfficeHighlightsHighlightIdPut({
    required String? highlightId,
    required CreateOrUpdateHighlight? body,
  }) {
    generatedMapping.putIfAbsent(Highlight, () => Highlight.fromJsonFactory);

    return _apiV1BackOfficeHighlightsHighlightIdPut(
      highlightId: highlightId,
      body: body,
    );
  }

  ///Update Highlight
  ///@param highlight_id
  @PUT(
    path: '/api/v1/back-office/highlights/{highlight_id}',
    optionalBody: true,
  )
  Future<chopper.Response<Highlight>> _apiV1BackOfficeHighlightsHighlightIdPut({
    @Path('highlight_id') required String? highlightId,
    @Body() required CreateOrUpdateHighlight? body,
  });

  ///Delete Highlight
  ///@param highlight_id
  Future<chopper.Response<Highlight>>
  apiV1BackOfficeHighlightsHighlightIdDelete({required String? highlightId}) {
    generatedMapping.putIfAbsent(Highlight, () => Highlight.fromJsonFactory);

    return _apiV1BackOfficeHighlightsHighlightIdDelete(
      highlightId: highlightId,
    );
  }

  ///Delete Highlight
  ///@param highlight_id
  @DELETE(path: '/api/v1/back-office/highlights/{highlight_id}')
  Future<chopper.Response<Highlight>>
  _apiV1BackOfficeHighlightsHighlightIdDelete({
    @Path('highlight_id') required String? highlightId,
  });

  ///Get Highlight Image
  ///@param highlight_id
  Future<chopper.Response>
  apiV1BackOfficeHighlightsHighlightIdHighlightImageGet({
    required String? highlightId,
  }) {
    return _apiV1BackOfficeHighlightsHighlightIdHighlightImageGet(
      highlightId: highlightId,
    );
  }

  ///Get Highlight Image
  ///@param highlight_id
  @GET(path: '/api/v1/back-office/highlights/{highlight_id}/highlight-image')
  Future<chopper.Response>
  _apiV1BackOfficeHighlightsHighlightIdHighlightImageGet({
    @Path('highlight_id') required String? highlightId,
  });

  ///Get Back Office Users
  ///@param username
  ///@param name
  ///@param email
  ///@param role
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageBackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersGet({
    String? username,
    String? name,
    String? email,
    String? role,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageBackOfficeUser,
      () => CustomizedPageBackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersGet(
      username: username,
      name: name,
      email: email,
      role: role,
      page: page,
      size: size,
    );
  }

  ///Get Back Office Users
  ///@param username
  ///@param name
  ///@param email
  ///@param role
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/back-office-users')
  Future<chopper.Response<CustomizedPageBackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersGet({
    @Query('username') String? username,
    @Query('name') String? name,
    @Query('email') String? email,
    @Query('role') String? role,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Back Office User
  Future<chopper.Response<BackOfficeUser>> apiV1BackOfficeBackOfficeUsersPost({
    required CreateBackOfficeUserInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersPost(body: body);
  }

  ///Create Back Office User
  @POST(path: '/api/v1/back-office/back-office-users', optionalBody: true)
  Future<chopper.Response<BackOfficeUser>> _apiV1BackOfficeBackOfficeUsersPost({
    @Body() required CreateBackOfficeUserInfo? body,
  });

  ///Get Back Office Users List
  Future<chopper.Response<List<BackOfficeUserListItem>>>
  apiV1BackOfficeBackOfficeUsersListGet() {
    generatedMapping.putIfAbsent(
      BackOfficeUserListItem,
      () => BackOfficeUserListItem.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersListGet();
  }

  ///Get Back Office Users List
  @GET(path: '/api/v1/back-office/back-office-users/list')
  Future<chopper.Response<List<BackOfficeUserListItem>>>
  _apiV1BackOfficeBackOfficeUsersListGet();

  ///Get Back Office User By Id
  ///@param back_office_user_id
  Future<chopper.Response<BackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersBackOfficeUserIdGet({
    required String? backOfficeUserId,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdGet(
      backOfficeUserId: backOfficeUserId,
    );
  }

  ///Get Back Office User By Id
  ///@param back_office_user_id
  @GET(path: '/api/v1/back-office/back-office-users/{back_office_user_id}')
  Future<chopper.Response<BackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdGet({
    @Path('back_office_user_id') required String? backOfficeUserId,
  });

  ///Update User
  ///@param back_office_user_id
  Future<chopper.Response<BackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersBackOfficeUserIdPut({
    required String? backOfficeUserId,
    required UpdateBackOfficeUserInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdPut(
      backOfficeUserId: backOfficeUserId,
      body: body,
    );
  }

  ///Update User
  ///@param back_office_user_id
  @PUT(
    path: '/api/v1/back-office/back-office-users/{back_office_user_id}',
    optionalBody: true,
  )
  Future<chopper.Response<BackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdPut({
    @Path('back_office_user_id') required String? backOfficeUserId,
    @Body() required UpdateBackOfficeUserInfo? body,
  });

  ///Delete User
  ///@param back_office_user_id
  Future<chopper.Response<BackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersBackOfficeUserIdDelete({
    required String? backOfficeUserId,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdDelete(
      backOfficeUserId: backOfficeUserId,
    );
  }

  ///Delete User
  ///@param back_office_user_id
  @DELETE(path: '/api/v1/back-office/back-office-users/{back_office_user_id}')
  Future<chopper.Response<BackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdDelete({
    @Path('back_office_user_id') required String? backOfficeUserId,
  });

  ///Reset Password
  ///@param back_office_user_id
  Future<chopper.Response<BackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersBackOfficeUserIdResetPasswordPost({
    required String? backOfficeUserId,
    required ResetBackOfficeUserPassword? body,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdResetPasswordPost(
      backOfficeUserId: backOfficeUserId,
      body: body,
    );
  }

  ///Reset Password
  ///@param back_office_user_id
  @POST(
    path:
        '/api/v1/back-office/back-office-users/{back_office_user_id}/reset-password',
    optionalBody: true,
  )
  Future<chopper.Response<BackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersBackOfficeUserIdResetPasswordPost({
    @Path('back_office_user_id') required String? backOfficeUserId,
    @Body() required ResetBackOfficeUserPassword? body,
  });

  ///Change Password
  Future<chopper.Response<BackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersChangePasswordPost({
    required ChangeBackOfficeUserPassword? body,
  }) {
    generatedMapping.putIfAbsent(
      BackOfficeUser,
      () => BackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersChangePasswordPost(body: body);
  }

  ///Change Password
  @POST(
    path: '/api/v1/back-office/back-office-users/change-password',
    optionalBody: true,
  )
  Future<chopper.Response<BackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersChangePasswordPost({
    @Body() required ChangeBackOfficeUserPassword? body,
  });

  ///Get Banners
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageBanner>> apiV1BackOfficeBannersGet({
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageBanner,
      () => CustomizedPageBanner.fromJsonFactory,
    );

    return _apiV1BackOfficeBannersGet(page: page, size: size);
  }

  ///Get Banners
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/banners')
  Future<chopper.Response<CustomizedPageBanner>> _apiV1BackOfficeBannersGet({
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Banner
  Future<chopper.Response<Banner>> apiV1BackOfficeBannersPost({
    required BodyCreateBannerApiV1BackOfficeBannersPost body,
  }) {
    generatedMapping.putIfAbsent(Banner, () => Banner.fromJsonFactory);

    return _apiV1BackOfficeBannersPost(body: body);
  }

  ///Create Banner
  @POST(path: '/api/v1/back-office/banners', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Banner>> _apiV1BackOfficeBannersPost({
    @Part() required BodyCreateBannerApiV1BackOfficeBannersPost body,
  });

  ///Get Banner By Id
  ///@param banner_id
  Future<chopper.Response<Banner>> apiV1BackOfficeBannersBannerIdGet({
    required String? bannerId,
  }) {
    generatedMapping.putIfAbsent(Banner, () => Banner.fromJsonFactory);

    return _apiV1BackOfficeBannersBannerIdGet(bannerId: bannerId);
  }

  ///Get Banner By Id
  ///@param banner_id
  @GET(path: '/api/v1/back-office/banners/{banner_id}')
  Future<chopper.Response<Banner>> _apiV1BackOfficeBannersBannerIdGet({
    @Path('banner_id') required String? bannerId,
  });

  ///Update Banner
  ///@param banner_id
  Future<chopper.Response<Banner>> apiV1BackOfficeBannersBannerIdPut({
    required String? bannerId,
    required BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut body,
  }) {
    generatedMapping.putIfAbsent(Banner, () => Banner.fromJsonFactory);

    return _apiV1BackOfficeBannersBannerIdPut(bannerId: bannerId, body: body);
  }

  ///Update Banner
  ///@param banner_id
  @PUT(path: '/api/v1/back-office/banners/{banner_id}', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Banner>> _apiV1BackOfficeBannersBannerIdPut({
    @Path('banner_id') required String? bannerId,
    @Part() required BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut body,
  });

  ///Delete Banner
  ///@param banner_id
  Future<chopper.Response<Banner>> apiV1BackOfficeBannersBannerIdDelete({
    required String? bannerId,
  }) {
    generatedMapping.putIfAbsent(Banner, () => Banner.fromJsonFactory);

    return _apiV1BackOfficeBannersBannerIdDelete(bannerId: bannerId);
  }

  ///Delete Banner
  ///@param banner_id
  @DELETE(path: '/api/v1/back-office/banners/{banner_id}')
  Future<chopper.Response<Banner>> _apiV1BackOfficeBannersBannerIdDelete({
    @Path('banner_id') required String? bannerId,
  });

  ///Get Banner Image File
  ///@param banner_id
  Future<chopper.Response> apiV1BackOfficeBannersBannerIdBannerImageGet({
    required String? bannerId,
  }) {
    return _apiV1BackOfficeBannersBannerIdBannerImageGet(bannerId: bannerId);
  }

  ///Get Banner Image File
  ///@param banner_id
  @GET(path: '/api/v1/back-office/banners/{banner_id}/banner-image')
  Future<chopper.Response> _apiV1BackOfficeBannersBannerIdBannerImageGet({
    @Path('banner_id') required String? bannerId,
  });

  ///Get Tags
  ///@param tag_type
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageTag>> apiV1BackOfficeTagsGet({
    required enums.ApiV1BackOfficeTagsGetTagType? tagType,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageTag,
      () => CustomizedPageTag.fromJsonFactory,
    );

    return _apiV1BackOfficeTagsGet(
      tagType: tagType?.value?.toString(),
      page: page,
      size: size,
    );
  }

  ///Get Tags
  ///@param tag_type
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/tags')
  Future<chopper.Response<CustomizedPageTag>> _apiV1BackOfficeTagsGet({
    @Query('tag_type') required String? tagType,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Tag
  Future<chopper.Response<Tag>> apiV1BackOfficeTagsPost({
    required CreateOrUpdateTag? body,
  }) {
    generatedMapping.putIfAbsent(Tag, () => Tag.fromJsonFactory);

    return _apiV1BackOfficeTagsPost(body: body);
  }

  ///Create Tag
  @POST(path: '/api/v1/back-office/tags', optionalBody: true)
  Future<chopper.Response<Tag>> _apiV1BackOfficeTagsPost({
    @Body() required CreateOrUpdateTag? body,
  });

  ///Get Tag By Id
  ///@param tag_id
  Future<chopper.Response<Tag>> apiV1BackOfficeTagsTagIdGet({
    required String? tagId,
  }) {
    generatedMapping.putIfAbsent(Tag, () => Tag.fromJsonFactory);

    return _apiV1BackOfficeTagsTagIdGet(tagId: tagId);
  }

  ///Get Tag By Id
  ///@param tag_id
  @GET(path: '/api/v1/back-office/tags/{tag_id}')
  Future<chopper.Response<Tag>> _apiV1BackOfficeTagsTagIdGet({
    @Path('tag_id') required String? tagId,
  });

  ///Update Tag
  ///@param tag_id
  Future<chopper.Response<Tag>> apiV1BackOfficeTagsTagIdPut({
    required String? tagId,
    required CreateOrUpdateTag? body,
  }) {
    generatedMapping.putIfAbsent(Tag, () => Tag.fromJsonFactory);

    return _apiV1BackOfficeTagsTagIdPut(tagId: tagId, body: body);
  }

  ///Update Tag
  ///@param tag_id
  @PUT(path: '/api/v1/back-office/tags/{tag_id}', optionalBody: true)
  Future<chopper.Response<Tag>> _apiV1BackOfficeTagsTagIdPut({
    @Path('tag_id') required String? tagId,
    @Body() required CreateOrUpdateTag? body,
  });

  ///Delete Tag
  ///@param tag_id
  Future<chopper.Response<Tag>> apiV1BackOfficeTagsTagIdDelete({
    required String? tagId,
  }) {
    generatedMapping.putIfAbsent(Tag, () => Tag.fromJsonFactory);

    return _apiV1BackOfficeTagsTagIdDelete(tagId: tagId);
  }

  ///Delete Tag
  ///@param tag_id
  @DELETE(path: '/api/v1/back-office/tags/{tag_id}')
  Future<chopper.Response<Tag>> _apiV1BackOfficeTagsTagIdDelete({
    @Path('tag_id') required String? tagId,
  });

  ///Get Challenges
  ///@param name
  ///@param status
  ///@param registration_status
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageChallenge>>
  apiV1BackOfficeChallengesGet({
    String? name,
    String? status,
    String? registrationStatus,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageChallenge,
      () => CustomizedPageChallenge.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengesGet(
      name: name,
      status: status,
      registrationStatus: registrationStatus,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Challenges
  ///@param name
  ///@param status
  ///@param registration_status
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/challenges')
  Future<chopper.Response<CustomizedPageChallenge>>
  _apiV1BackOfficeChallengesGet({
    @Query('name') String? name,
    @Query('status') String? status,
    @Query('registration_status') String? registrationStatus,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Challenge
  Future<chopper.Response<Challenge>> apiV1BackOfficeChallengesPost({
    required BodyCreateChallengeApiV1BackOfficeChallengesPost body,
  }) {
    generatedMapping.putIfAbsent(Challenge, () => Challenge.fromJsonFactory);

    return _apiV1BackOfficeChallengesPost(body: body);
  }

  ///Create Challenge
  @POST(path: '/api/v1/back-office/challenges', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Challenge>> _apiV1BackOfficeChallengesPost({
    @Part() required BodyCreateChallengeApiV1BackOfficeChallengesPost body,
  });

  ///Get Challenge List
  Future<chopper.Response> apiV1BackOfficeChallengesListGet() {
    return _apiV1BackOfficeChallengesListGet();
  }

  ///Get Challenge List
  @GET(path: '/api/v1/back-office/challenges/list')
  Future<chopper.Response> _apiV1BackOfficeChallengesListGet();

  ///Get Challenge By Id
  ///@param challenge_id
  Future<chopper.Response<Challenge>> apiV1BackOfficeChallengesChallengeIdGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(Challenge, () => Challenge.fromJsonFactory);

    return _apiV1BackOfficeChallengesChallengeIdGet(challengeId: challengeId);
  }

  ///Get Challenge By Id
  ///@param challenge_id
  @GET(path: '/api/v1/back-office/challenges/{challenge_id}')
  Future<chopper.Response<Challenge>> _apiV1BackOfficeChallengesChallengeIdGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Update Challenge
  ///@param challenge_id
  Future<chopper.Response<Challenge>> apiV1BackOfficeChallengesChallengeIdPut({
    required String? challengeId,
    required BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut body,
  }) {
    generatedMapping.putIfAbsent(Challenge, () => Challenge.fromJsonFactory);

    return _apiV1BackOfficeChallengesChallengeIdPut(
      challengeId: challengeId,
      body: body,
    );
  }

  ///Update Challenge
  ///@param challenge_id
  @PUT(
    path: '/api/v1/back-office/challenges/{challenge_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<Challenge>> _apiV1BackOfficeChallengesChallengeIdPut({
    @Path('challenge_id') required String? challengeId,
    @Part()
    required BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut body,
  });

  ///Delete Challenge
  ///@param challenge_id
  Future<chopper.Response<Challenge>>
  apiV1BackOfficeChallengesChallengeIdDelete({required String? challengeId}) {
    generatedMapping.putIfAbsent(Challenge, () => Challenge.fromJsonFactory);

    return _apiV1BackOfficeChallengesChallengeIdDelete(
      challengeId: challengeId,
    );
  }

  ///Delete Challenge
  ///@param challenge_id
  @DELETE(path: '/api/v1/back-office/challenges/{challenge_id}')
  Future<chopper.Response<Challenge>>
  _apiV1BackOfficeChallengesChallengeIdDelete({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Image
  ///@param challenge_id
  Future<chopper.Response>
  apiV1BackOfficeChallengesChallengeIdChallengeImageGet({
    required String? challengeId,
  }) {
    return _apiV1BackOfficeChallengesChallengeIdChallengeImageGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Image
  ///@param challenge_id
  @GET(path: '/api/v1/back-office/challenges/{challenge_id}/challenge-image')
  Future<chopper.Response>
  _apiV1BackOfficeChallengesChallengeIdChallengeImageGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Banner Image
  ///@param challenge_id
  Future<chopper.Response> apiV1BackOfficeChallengesChallengeIdBannerImageGet({
    required String? challengeId,
  }) {
    return _apiV1BackOfficeChallengesChallengeIdBannerImageGet(
      challengeId: challengeId,
    );
  }

  ///Get Banner Image
  ///@param challenge_id
  @GET(path: '/api/v1/back-office/challenges/{challenge_id}/banner-image')
  Future<chopper.Response> _apiV1BackOfficeChallengesChallengeIdBannerImageGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Gashapon Machines
  ///@param challenge_id
  Future<chopper.Response<List<GashaponMachine>>>
  apiV1BackOfficeChallengesChallengeIdGashaponMachinesGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachine,
      () => GashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengesChallengeIdGashaponMachinesGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Gashapon Machines
  ///@param challenge_id
  @GET(path: '/api/v1/back-office/challenges/{challenge_id}/gashapon-machines')
  Future<chopper.Response<List<GashaponMachine>>>
  _apiV1BackOfficeChallengesChallengeIdGashaponMachinesGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Challenge Teams By Challenge
  ///@param challenge_id
  Future<chopper.Response<List<ChallengeTeam>>>
  apiV1BackOfficeChallengesChallengeIdChallengeTeamsGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeam,
      () => ChallengeTeam.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengesChallengeIdChallengeTeamsGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Teams By Challenge
  ///@param challenge_id
  @GET(path: '/api/v1/back-office/challenges/{challenge_id}/challenge-teams')
  Future<chopper.Response<List<ChallengeTeam>>>
  _apiV1BackOfficeChallengesChallengeIdChallengeTeamsGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Create Challenge Team
  ///@param challenge_id
  Future<chopper.Response<ChallengeTeam>>
  apiV1BackOfficeChallengesChallengeIdChallengeTeamsPost({
    required String? challengeId,
    required BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
    body,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeam,
      () => ChallengeTeam.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengesChallengeIdChallengeTeamsPost(
      challengeId: challengeId,
      body: body,
    );
  }

  ///Create Challenge Team
  ///@param challenge_id
  @POST(
    path: '/api/v1/back-office/challenges/{challenge_id}/challenge-teams',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<ChallengeTeam>>
  _apiV1BackOfficeChallengesChallengeIdChallengeTeamsPost({
    @Path('challenge_id') required String? challengeId,
    @Part()
    required BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
    body,
  });

  ///Get Challenge Leaderboard
  ///@param challenge_id
  Future<chopper.Response> apiV1BackOfficeChallengesChallengeIdLeaderboardGet({
    required String? challengeId,
  }) {
    return _apiV1BackOfficeChallengesChallengeIdLeaderboardGet(
      challengeId: challengeId,
    );
  }

  ///Get Challenge Leaderboard
  ///@param challenge_id
  @GET(path: '/api/v1/back-office/challenges/{challenge_id}/leaderboard')
  Future<chopper.Response> _apiV1BackOfficeChallengesChallengeIdLeaderboardGet({
    @Path('challenge_id') required String? challengeId,
  });

  ///Get Daily Mission
  Future<chopper.Response<StepMission>>
  apiV1BackOfficeSettingsDailyMissionGet() {
    generatedMapping.putIfAbsent(
      StepMission,
      () => StepMission.fromJsonFactory,
    );

    return _apiV1BackOfficeSettingsDailyMissionGet();
  }

  ///Get Daily Mission
  @GET(path: '/api/v1/back-office/settings/daily-mission')
  Future<chopper.Response<StepMission>>
  _apiV1BackOfficeSettingsDailyMissionGet();

  ///Update Daily Mission
  Future<chopper.Response<StepMission>> apiV1BackOfficeSettingsDailyMissionPut({
    required CreateStepMission? body,
  }) {
    generatedMapping.putIfAbsent(
      StepMission,
      () => StepMission.fromJsonFactory,
    );

    return _apiV1BackOfficeSettingsDailyMissionPut(body: body);
  }

  ///Update Daily Mission
  @PUT(path: '/api/v1/back-office/settings/daily-mission', optionalBody: true)
  Future<chopper.Response<StepMission>>
  _apiV1BackOfficeSettingsDailyMissionPut({
    @Body() required CreateStepMission? body,
  });

  ///Setup Daily Mission
  Future<chopper.Response<StepMission>>
  apiV1BackOfficeSettingsDailyMissionSetupPost() {
    generatedMapping.putIfAbsent(
      StepMission,
      () => StepMission.fromJsonFactory,
    );

    return _apiV1BackOfficeSettingsDailyMissionSetupPost();
  }

  ///Setup Daily Mission
  @POST(
    path: '/api/v1/back-office/settings/daily-mission/setup',
    optionalBody: true,
  )
  Future<chopper.Response<StepMission>>
  _apiV1BackOfficeSettingsDailyMissionSetupPost();

  ///Get Introductions
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageIntroduction>>
  apiV1BackOfficeIntroductionsGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageIntroduction,
      () => CustomizedPageIntroduction.fromJsonFactory,
    );

    return _apiV1BackOfficeIntroductionsGet(page: page, size: size);
  }

  ///Get Introductions
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/introductions')
  Future<chopper.Response<CustomizedPageIntroduction>>
  _apiV1BackOfficeIntroductionsGet({
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Introduction
  Future<chopper.Response<Introduction>> apiV1BackOfficeIntroductionsPost({
    required BodyCreateIntroductionApiV1BackOfficeIntroductionsPost body,
  }) {
    generatedMapping.putIfAbsent(
      Introduction,
      () => Introduction.fromJsonFactory,
    );

    return _apiV1BackOfficeIntroductionsPost(body: body);
  }

  ///Create Introduction
  @POST(path: '/api/v1/back-office/introductions', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Introduction>> _apiV1BackOfficeIntroductionsPost({
    @Part()
    required BodyCreateIntroductionApiV1BackOfficeIntroductionsPost body,
  });

  ///Get Introduction By Id
  ///@param introduction_id
  Future<chopper.Response<Introduction>>
  apiV1BackOfficeIntroductionsIntroductionIdGet({
    required String? introductionId,
  }) {
    generatedMapping.putIfAbsent(
      Introduction,
      () => Introduction.fromJsonFactory,
    );

    return _apiV1BackOfficeIntroductionsIntroductionIdGet(
      introductionId: introductionId,
    );
  }

  ///Get Introduction By Id
  ///@param introduction_id
  @GET(path: '/api/v1/back-office/introductions/{introduction_id}')
  Future<chopper.Response<Introduction>>
  _apiV1BackOfficeIntroductionsIntroductionIdGet({
    @Path('introduction_id') required String? introductionId,
  });

  ///Update Introduction
  ///@param introduction_id
  Future<chopper.Response<Introduction>>
  apiV1BackOfficeIntroductionsIntroductionIdPut({
    required String? introductionId,
    required BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut
    body,
  }) {
    generatedMapping.putIfAbsent(
      Introduction,
      () => Introduction.fromJsonFactory,
    );

    return _apiV1BackOfficeIntroductionsIntroductionIdPut(
      introductionId: introductionId,
      body: body,
    );
  }

  ///Update Introduction
  ///@param introduction_id
  @PUT(
    path: '/api/v1/back-office/introductions/{introduction_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<Introduction>>
  _apiV1BackOfficeIntroductionsIntroductionIdPut({
    @Path('introduction_id') required String? introductionId,
    @Part()
    required BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut
    body,
  });

  ///Delete Introduction
  ///@param introduction_id
  Future<chopper.Response<Introduction>>
  apiV1BackOfficeIntroductionsIntroductionIdDelete({
    required String? introductionId,
  }) {
    generatedMapping.putIfAbsent(
      Introduction,
      () => Introduction.fromJsonFactory,
    );

    return _apiV1BackOfficeIntroductionsIntroductionIdDelete(
      introductionId: introductionId,
    );
  }

  ///Delete Introduction
  ///@param introduction_id
  @DELETE(path: '/api/v1/back-office/introductions/{introduction_id}')
  Future<chopper.Response<Introduction>>
  _apiV1BackOfficeIntroductionsIntroductionIdDelete({
    @Path('introduction_id') required String? introductionId,
  });

  ///Get Introduction Image File
  ///@param introduction_id
  Future<chopper.Response>
  apiV1BackOfficeIntroductionsIntroductionIdImageFileGet({
    required String? introductionId,
  }) {
    return _apiV1BackOfficeIntroductionsIntroductionIdImageFileGet(
      introductionId: introductionId,
    );
  }

  ///Get Introduction Image File
  ///@param introduction_id
  @GET(path: '/api/v1/back-office/introductions/{introduction_id}/image-file')
  Future<chopper.Response>
  _apiV1BackOfficeIntroductionsIntroductionIdImageFileGet({
    @Path('introduction_id') required String? introductionId,
  });

  ///Get Introduction Video File
  ///@param introduction_id
  Future<chopper.Response>
  apiV1BackOfficeIntroductionsIntroductionIdVideoFileGet({
    required String? introductionId,
  }) {
    return _apiV1BackOfficeIntroductionsIntroductionIdVideoFileGet(
      introductionId: introductionId,
    );
  }

  ///Get Introduction Video File
  ///@param introduction_id
  @GET(path: '/api/v1/back-office/introductions/{introduction_id}/video-file')
  Future<chopper.Response>
  _apiV1BackOfficeIntroductionsIntroductionIdVideoFileGet({
    @Path('introduction_id') required String? introductionId,
  });

  ///Get Gashapon Machines
  ///@param challenge_id
  ///@param name
  ///@param status
  ///@param point_type
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageGashaponMachine>>
  apiV1BackOfficeGashaponMachinesGet({
    String? challengeId,
    String? name,
    String? status,
    String? pointType,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageGashaponMachine,
      () => CustomizedPageGashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGet(
      challengeId: challengeId,
      name: name,
      status: status,
      pointType: pointType,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Gashapon Machines
  ///@param challenge_id
  ///@param name
  ///@param status
  ///@param point_type
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/gashapon-machines')
  Future<chopper.Response<CustomizedPageGashaponMachine>>
  _apiV1BackOfficeGashaponMachinesGet({
    @Query('challenge_id') String? challengeId,
    @Query('name') String? name,
    @Query('status') String? status,
    @Query('point_type') String? pointType,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Gashapon Machine
  Future<chopper.Response<GashaponMachine>>
  apiV1BackOfficeGashaponMachinesPost({
    required BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachine,
      () => GashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesPost(body: body);
  }

  ///Create Gashapon Machine
  @POST(path: '/api/v1/back-office/gashapon-machines', optionalBody: true)
  @Multipart()
  Future<chopper.Response<GashaponMachine>>
  _apiV1BackOfficeGashaponMachinesPost({
    @Part()
    required BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost body,
  });

  ///Get Gashapon Machine List
  Future<chopper.Response> apiV1BackOfficeGashaponMachinesListGet() {
    return _apiV1BackOfficeGashaponMachinesListGet();
  }

  ///Get Gashapon Machine List
  @GET(path: '/api/v1/back-office/gashapon-machines/list')
  Future<chopper.Response> _apiV1BackOfficeGashaponMachinesListGet();

  ///Get Gashapon Machine By Id
  ///@param gashapon_machine_id
  Future<chopper.Response<GashaponMachine>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGet({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachine,
      () => GashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Gashapon Machine By Id
  ///@param gashapon_machine_id
  @GET(path: '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}')
  Future<chopper.Response<GashaponMachine>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Update Gashapon Machine
  ///@param gashapon_machine_id
  ///@param delete_gashapon_machine_image
  Future<chopper.Response<GashaponMachine>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdPut({
    required String? gashaponMachineId,
    bool? deleteGashaponMachineImage,
    required BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
    body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachine,
      () => GashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdPut(
      gashaponMachineId: gashaponMachineId,
      deleteGashaponMachineImage: deleteGashaponMachineImage,
      body: body,
    );
  }

  ///Update Gashapon Machine
  ///@param gashapon_machine_id
  ///@param delete_gashapon_machine_image
  @PUT(
    path: '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<GashaponMachine>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdPut({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
    @Query('delete_gashapon_machine_image') bool? deleteGashaponMachineImage,
    @Part()
    required BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
    body,
  });

  ///Delete Gashapon Machine
  ///@param gashapon_machine_id
  Future<chopper.Response<GashaponMachine>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdDelete({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachine,
      () => GashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdDelete(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Delete Gashapon Machine
  ///@param gashapon_machine_id
  @DELETE(path: '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}')
  Future<chopper.Response<GashaponMachine>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdDelete({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Get Gashapon Machine Image
  ///@param gashapon_machine_id
  Future<chopper.Response>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponMachineImageGet({
    required String? gashaponMachineId,
  }) {
    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponMachineImageGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Gashapon Machine Image
  ///@param gashapon_machine_id
  @GET(
    path:
        '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}/gashapon-machine-image',
  )
  Future<chopper.Response>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponMachineImageGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Get Gashapon Rewards
  ///@param gashapon_machine_id
  ///@param name
  ///@param order_by
  Future<chopper.Response<List<GashaponRewardWithChancePercentage>>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet({
    required String? gashaponMachineId,
    String? name,
    String? orderBy,
  }) {
    generatedMapping.putIfAbsent(
      GashaponRewardWithChancePercentage,
      () => GashaponRewardWithChancePercentage.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet(
      gashaponMachineId: gashaponMachineId,
      name: name,
      orderBy: orderBy,
    );
  }

  ///Get Gashapon Rewards
  ///@param gashapon_machine_id
  ///@param name
  ///@param order_by
  @GET(
    path:
        '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}/gashapon-rewards',
  )
  Future<chopper.Response<List<GashaponRewardWithChancePercentage>>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
    @Query('name') String? name,
    @Query('order_by') String? orderBy,
  });

  ///Create Gashapon Reward
  ///@param gashapon_machine_id
  Future<chopper.Response<GashaponRewardWithChancePercentage>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsPost({
    required String? gashaponMachineId,
    required CreateGashaponReward? body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponRewardWithChancePercentage,
      () => GashaponRewardWithChancePercentage.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsPost(
      gashaponMachineId: gashaponMachineId,
      body: body,
    );
  }

  ///Create Gashapon Reward
  ///@param gashapon_machine_id
  @POST(
    path:
        '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}/gashapon-rewards',
    optionalBody: true,
  )
  Future<chopper.Response<GashaponRewardWithChancePercentage>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsPost({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
    @Body() required CreateGashaponReward? body,
  });

  ///Get Gashapon Rewards List Options
  ///@param gashapon_machine_id
  Future<chopper.Response<List<GashaponReward>>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsListGet({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponReward,
      () => GashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsListGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Gashapon Rewards List Options
  ///@param gashapon_machine_id
  @GET(
    path:
        '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}/gashapon-rewards/list',
  )
  Future<chopper.Response<List<GashaponReward>>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsListGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Get Shops
  ///@param order_by
  ///@param name
  ///@param status
  ///@param category
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageShop>> apiV1BackOfficeShopsGet({
    String? orderBy,
    String? name,
    String? status,
    String? category,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageShop,
      () => CustomizedPageShop.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsGet(
      orderBy: orderBy,
      name: name,
      status: status,
      category: category,
      page: page,
      size: size,
    );
  }

  ///Get Shops
  ///@param order_by
  ///@param name
  ///@param status
  ///@param category
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/shops')
  Future<chopper.Response<CustomizedPageShop>> _apiV1BackOfficeShopsGet({
    @Query('order_by') String? orderBy,
    @Query('name') String? name,
    @Query('status') String? status,
    @Query('category') String? category,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Shop
  Future<chopper.Response<Shop>> apiV1BackOfficeShopsPost({
    required BodyCreateShopApiV1BackOfficeShopsPost body,
  }) {
    generatedMapping.putIfAbsent(Shop, () => Shop.fromJsonFactory);

    return _apiV1BackOfficeShopsPost(body: body);
  }

  ///Create Shop
  @POST(path: '/api/v1/back-office/shops', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Shop>> _apiV1BackOfficeShopsPost({
    @Part() required BodyCreateShopApiV1BackOfficeShopsPost body,
  });

  ///Get Shop List
  Future<chopper.Response> apiV1BackOfficeShopsListGet() {
    return _apiV1BackOfficeShopsListGet();
  }

  ///Get Shop List
  @GET(path: '/api/v1/back-office/shops/list')
  Future<chopper.Response> _apiV1BackOfficeShopsListGet();

  ///Get Shop By Id
  ///@param shop_id
  Future<chopper.Response<ShopWithRoles>> apiV1BackOfficeShopsShopIdGet({
    required String? shopId,
  }) {
    generatedMapping.putIfAbsent(
      ShopWithRoles,
      () => ShopWithRoles.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdGet(shopId: shopId);
  }

  ///Get Shop By Id
  ///@param shop_id
  @GET(path: '/api/v1/back-office/shops/{shop_id}')
  Future<chopper.Response<ShopWithRoles>> _apiV1BackOfficeShopsShopIdGet({
    @Path('shop_id') required String? shopId,
  });

  ///Update Shop
  ///@param shop_id
  ///@param delete_shop_image
  ///@param delete_shop_item_catalog
  Future<chopper.Response<Shop>> apiV1BackOfficeShopsShopIdPut({
    required String? shopId,
    bool? deleteShopImage,
    bool? deleteShopItemCatalog,
    required BodyUpdateShopApiV1BackOfficeShopsShopIdPut body,
  }) {
    generatedMapping.putIfAbsent(Shop, () => Shop.fromJsonFactory);

    return _apiV1BackOfficeShopsShopIdPut(
      shopId: shopId,
      deleteShopImage: deleteShopImage,
      deleteShopItemCatalog: deleteShopItemCatalog,
      body: body,
    );
  }

  ///Update Shop
  ///@param shop_id
  ///@param delete_shop_image
  ///@param delete_shop_item_catalog
  @PUT(path: '/api/v1/back-office/shops/{shop_id}', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Shop>> _apiV1BackOfficeShopsShopIdPut({
    @Path('shop_id') required String? shopId,
    @Query('delete_shop_image') bool? deleteShopImage,
    @Query('delete_shop_item_catalog') bool? deleteShopItemCatalog,
    @Part() required BodyUpdateShopApiV1BackOfficeShopsShopIdPut body,
  });

  ///Delete Shop
  ///@param shop_id
  Future<chopper.Response<Shop>> apiV1BackOfficeShopsShopIdDelete({
    required String? shopId,
  }) {
    generatedMapping.putIfAbsent(Shop, () => Shop.fromJsonFactory);

    return _apiV1BackOfficeShopsShopIdDelete(shopId: shopId);
  }

  ///Delete Shop
  ///@param shop_id
  @DELETE(path: '/api/v1/back-office/shops/{shop_id}')
  Future<chopper.Response<Shop>> _apiV1BackOfficeShopsShopIdDelete({
    @Path('shop_id') required String? shopId,
  });

  ///Get Shop Image
  ///@param shop_id
  Future<chopper.Response> apiV1BackOfficeShopsShopIdShopImageGet({
    required String? shopId,
  }) {
    return _apiV1BackOfficeShopsShopIdShopImageGet(shopId: shopId);
  }

  ///Get Shop Image
  ///@param shop_id
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-image')
  Future<chopper.Response> _apiV1BackOfficeShopsShopIdShopImageGet({
    @Path('shop_id') required String? shopId,
  });

  ///Get Shop Item Catalog
  ///@param shop_id
  Future<chopper.Response> apiV1BackOfficeShopsShopIdShopItemCatalogGet({
    required String? shopId,
  }) {
    return _apiV1BackOfficeShopsShopIdShopItemCatalogGet(shopId: shopId);
  }

  ///Get Shop Item Catalog
  ///@param shop_id
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-item-catalog')
  Future<chopper.Response> _apiV1BackOfficeShopsShopIdShopItemCatalogGet({
    @Path('shop_id') required String? shopId,
  });

  ///Get Shop Items
  ///@param shop_id
  ///@param name
  ///@param point_type
  ///@param status
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageShopItem>>
  apiV1BackOfficeShopsShopIdShopItemsGet({
    required String? shopId,
    String? name,
    String? pointType,
    String? status,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageShopItem,
      () => CustomizedPageShopItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopItemsGet(
      shopId: shopId,
      name: name,
      pointType: pointType,
      status: status,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Shop Items
  ///@param shop_id
  ///@param name
  ///@param point_type
  ///@param status
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-items')
  Future<chopper.Response<CustomizedPageShopItem>>
  _apiV1BackOfficeShopsShopIdShopItemsGet({
    @Path('shop_id') required String? shopId,
    @Query('name') String? name,
    @Query('point_type') String? pointType,
    @Query('status') String? status,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Shop Item
  ///@param shop_id
  Future<chopper.Response<ShopItem>> apiV1BackOfficeShopsShopIdShopItemsPost({
    required String? shopId,
    required BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost body,
  }) {
    generatedMapping.putIfAbsent(ShopItem, () => ShopItem.fromJsonFactory);

    return _apiV1BackOfficeShopsShopIdShopItemsPost(shopId: shopId, body: body);
  }

  ///Create Shop Item
  ///@param shop_id
  @POST(
    path: '/api/v1/back-office/shops/{shop_id}/shop-items',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<ShopItem>> _apiV1BackOfficeShopsShopIdShopItemsPost({
    @Path('shop_id') required String? shopId,
    @Part()
    required BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost body,
  });

  ///Get Shop Item List
  ///@param shop_id
  Future<chopper.Response<List<ShopItemListItem>>>
  apiV1BackOfficeShopsShopIdShopItemsListGet({required String? shopId}) {
    generatedMapping.putIfAbsent(
      ShopItemListItem,
      () => ShopItemListItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopItemsListGet(shopId: shopId);
  }

  ///Get Shop Item List
  ///@param shop_id
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-items/list')
  Future<chopper.Response<List<ShopItemListItem>>>
  _apiV1BackOfficeShopsShopIdShopItemsListGet({
    @Path('shop_id') required String? shopId,
  });

  ///Get User Shop Items
  ///@param shop_id
  ///@param order_by
  ///@param shipping_info_exists
  ///@param username
  ///@param shop_item_id
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserShopItem>>
  apiV1BackOfficeShopsShopIdUserShopItemsGet({
    required String? shopId,
    String? orderBy,
    bool? shippingInfoExists,
    String? username,
    String? shopItemId,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserShopItem,
      () => CustomizedPageUserShopItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdUserShopItemsGet(
      shopId: shopId,
      orderBy: orderBy,
      shippingInfoExists: shippingInfoExists,
      username: username,
      shopItemId: shopItemId,
      page: page,
      size: size,
    );
  }

  ///Get User Shop Items
  ///@param shop_id
  ///@param order_by
  ///@param shipping_info_exists
  ///@param username
  ///@param shop_item_id
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/shops/{shop_id}/user-shop-items')
  Future<chopper.Response<CustomizedPageUserShopItem>>
  _apiV1BackOfficeShopsShopIdUserShopItemsGet({
    @Path('shop_id') required String? shopId,
    @Query('order_by') String? orderBy,
    @Query('shipping_info_exists') bool? shippingInfoExists,
    @Query('username') String? username,
    @Query('shop_item_id') String? shopItemId,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Get User Shop Item By Id
  ///@param user_shop_item_id
  ///@param shop_id
  Future<chopper.Response<UserShopItem>>
  apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdGet({
    required String? userShopItemId,
    required String? shopId,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItem,
      () => UserShopItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdGet(
      userShopItemId: userShopItemId,
      shopId: shopId,
    );
  }

  ///Get User Shop Item By Id
  ///@param user_shop_item_id
  ///@param shop_id
  @GET(
    path:
        '/api/v1/back-office/shops/{shop_id}/user-shop-items/{user_shop_item_id}',
  )
  Future<chopper.Response<UserShopItem>>
  _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdGet({
    @Path('user_shop_item_id') required String? userShopItemId,
    @Path('shop_id') required String? shopId,
  });

  ///Edit User Shop Item Shipping Info
  ///@param user_shop_item_id
  ///@param shop_id
  Future<chopper.Response<UserShopItem>>
  apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoPut({
    required String? userShopItemId,
    required String? shopId,
    required EditShippingInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItem,
      () => UserShopItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoPut(
      userShopItemId: userShopItemId,
      shopId: shopId,
      body: body,
    );
  }

  ///Edit User Shop Item Shipping Info
  ///@param user_shop_item_id
  ///@param shop_id
  @PUT(
    path:
        '/api/v1/back-office/shops/{shop_id}/user-shop-items/{user_shop_item_id}/shipping-info',
    optionalBody: true,
  )
  Future<chopper.Response<UserShopItem>>
  _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoPut({
    @Path('user_shop_item_id') required String? userShopItemId,
    @Path('shop_id') required String? shopId,
    @Body() required EditShippingInfo? body,
  });

  ///Delete User Shop Item Shipping Info
  ///@param user_shop_item_id
  ///@param shop_id
  Future<chopper.Response<UserShopItem>>
  apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoDelete({
    required String? userShopItemId,
    required String? shopId,
    required EditShippingInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItem,
      () => UserShopItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoDelete(
      userShopItemId: userShopItemId,
      shopId: shopId,
      body: body,
    );
  }

  ///Delete User Shop Item Shipping Info
  ///@param user_shop_item_id
  ///@param shop_id
  @DELETE(
    path:
        '/api/v1/back-office/shops/{shop_id}/user-shop-items/{user_shop_item_id}/shipping-info',
  )
  Future<chopper.Response<UserShopItem>>
  _apiV1BackOfficeShopsShopIdUserShopItemsUserShopItemIdShippingInfoDelete({
    @Path('user_shop_item_id') required String? userShopItemId,
    @Path('shop_id') required String? shopId,
    @Body() required EditShippingInfo? body,
  });

  ///Get Shop User Roles
  ///@param shop_id
  ///@param role
  ///@param username
  Future<chopper.Response<List<ShopUserRole>>>
  apiV1BackOfficeShopsShopIdShopUserRolesGet({
    required String? shopId,
    String? role,
    String? username,
  }) {
    generatedMapping.putIfAbsent(
      ShopUserRole,
      () => ShopUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopUserRolesGet(
      shopId: shopId,
      role: role,
      username: username,
    );
  }

  ///Get Shop User Roles
  ///@param shop_id
  ///@param role
  ///@param username
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-user-roles')
  Future<chopper.Response<List<ShopUserRole>>>
  _apiV1BackOfficeShopsShopIdShopUserRolesGet({
    @Path('shop_id') required String? shopId,
    @Query('role') String? role,
    @Query('username') String? username,
  });

  ///Create Shop User Roles
  ///@param shop_id
  Future<chopper.Response<ShopUserRole>>
  apiV1BackOfficeShopsShopIdShopUserRolesPost({
    required String? shopId,
    required CreateShopUserRole? body,
  }) {
    generatedMapping.putIfAbsent(
      ShopUserRole,
      () => ShopUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopUserRolesPost(
      shopId: shopId,
      body: body,
    );
  }

  ///Create Shop User Roles
  ///@param shop_id
  @POST(
    path: '/api/v1/back-office/shops/{shop_id}/shop-user-roles',
    optionalBody: true,
  )
  Future<chopper.Response<ShopUserRole>>
  _apiV1BackOfficeShopsShopIdShopUserRolesPost({
    @Path('shop_id') required String? shopId,
    @Body() required CreateShopUserRole? body,
  });

  ///Delete Shop User Role
  ///@param shop_id
  ///@param role_id
  Future<chopper.Response<ShopUserRole>>
  apiV1BackOfficeShopsShopIdShopUserRolesRoleIdDelete({
    required String? shopId,
    required String? roleId,
  }) {
    generatedMapping.putIfAbsent(
      ShopUserRole,
      () => ShopUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopUserRolesRoleIdDelete(
      shopId: shopId,
      roleId: roleId,
    );
  }

  ///Delete Shop User Role
  ///@param shop_id
  ///@param role_id
  @DELETE(path: '/api/v1/back-office/shops/{shop_id}/shop-user-roles/{role_id}')
  Future<chopper.Response<ShopUserRole>>
  _apiV1BackOfficeShopsShopIdShopUserRolesRoleIdDelete({
    @Path('shop_id') required String? shopId,
    @Path('role_id') required String? roleId,
  });

  ///Get Challenge Team By Id
  ///@param challenge_team_id
  Future<chopper.Response<ChallengeTeam>>
  apiV1BackOfficeChallengeTeamsChallengeTeamIdGet({
    required String? challengeTeamId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeam,
      () => ChallengeTeam.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengeTeamsChallengeTeamIdGet(
      challengeTeamId: challengeTeamId,
    );
  }

  ///Get Challenge Team By Id
  ///@param challenge_team_id
  @GET(path: '/api/v1/back-office/challenge-teams/{challenge_team_id}')
  Future<chopper.Response<ChallengeTeam>>
  _apiV1BackOfficeChallengeTeamsChallengeTeamIdGet({
    @Path('challenge_team_id') required String? challengeTeamId,
  });

  ///Update Challenge Team
  ///@param challenge_team_id
  Future<chopper.Response<ChallengeTeam>>
  apiV1BackOfficeChallengeTeamsChallengeTeamIdPut({
    required String? challengeTeamId,
    required BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
    body,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeam,
      () => ChallengeTeam.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengeTeamsChallengeTeamIdPut(
      challengeTeamId: challengeTeamId,
      body: body,
    );
  }

  ///Update Challenge Team
  ///@param challenge_team_id
  @PUT(
    path: '/api/v1/back-office/challenge-teams/{challenge_team_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<ChallengeTeam>>
  _apiV1BackOfficeChallengeTeamsChallengeTeamIdPut({
    @Path('challenge_team_id') required String? challengeTeamId,
    @Part()
    required BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
    body,
  });

  ///Delete Challenge Team
  ///@param challenge_team_id
  Future<chopper.Response<ChallengeTeam>>
  apiV1BackOfficeChallengeTeamsChallengeTeamIdDelete({
    required String? challengeTeamId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengeTeam,
      () => ChallengeTeam.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengeTeamsChallengeTeamIdDelete(
      challengeTeamId: challengeTeamId,
    );
  }

  ///Delete Challenge Team
  ///@param challenge_team_id
  @DELETE(path: '/api/v1/back-office/challenge-teams/{challenge_team_id}')
  Future<chopper.Response<ChallengeTeam>>
  _apiV1BackOfficeChallengeTeamsChallengeTeamIdDelete({
    @Path('challenge_team_id') required String? challengeTeamId,
  });

  ///Get Challenge Team Image
  ///@param challenge_team_id
  Future<chopper.Response>
  apiV1BackOfficeChallengeTeamsChallengeTeamIdTeamImageGet({
    required String? challengeTeamId,
  }) {
    return _apiV1BackOfficeChallengeTeamsChallengeTeamIdTeamImageGet(
      challengeTeamId: challengeTeamId,
    );
  }

  ///Get Challenge Team Image
  ///@param challenge_team_id
  @GET(
    path: '/api/v1/back-office/challenge-teams/{challenge_team_id}/team-image',
  )
  Future<chopper.Response>
  _apiV1BackOfficeChallengeTeamsChallengeTeamIdTeamImageGet({
    @Path('challenge_team_id') required String? challengeTeamId,
  });

  ///Get Challenge Team Members
  ///@param challenge_team_id
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageChallengeTeamMember>>
  apiV1BackOfficeChallengeTeamsChallengeTeamIdMembersGet({
    required String? challengeTeamId,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageChallengeTeamMember,
      () => CustomizedPageChallengeTeamMember.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengeTeamsChallengeTeamIdMembersGet(
      challengeTeamId: challengeTeamId,
      page: page,
      size: size,
    );
  }

  ///Get Challenge Team Members
  ///@param challenge_team_id
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/challenge-teams/{challenge_team_id}/members')
  Future<chopper.Response<CustomizedPageChallengeTeamMember>>
  _apiV1BackOfficeChallengeTeamsChallengeTeamIdMembersGet({
    @Path('challenge_team_id') required String? challengeTeamId,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Update Gashapon Reward
  ///@param gashapon_reward_id
  Future<chopper.Response<GashaponReward>>
  apiV1BackOfficeGashaponRewardsGashaponRewardIdPut({
    required String? gashaponRewardId,
    required UpdateGashaponReward? body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponReward,
      () => GashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponRewardsGashaponRewardIdPut(
      gashaponRewardId: gashaponRewardId,
      body: body,
    );
  }

  ///Update Gashapon Reward
  ///@param gashapon_reward_id
  @PUT(
    path: '/api/v1/back-office/gashapon-rewards/{gashapon_reward_id}',
    optionalBody: true,
  )
  Future<chopper.Response<GashaponReward>>
  _apiV1BackOfficeGashaponRewardsGashaponRewardIdPut({
    @Path('gashapon_reward_id') required String? gashaponRewardId,
    @Body() required UpdateGashaponReward? body,
  });

  ///Delete Gashapon Reward
  ///@param gashapon_reward_id
  Future<chopper.Response<GashaponReward>>
  apiV1BackOfficeGashaponRewardsGashaponRewardIdDelete({
    required String? gashaponRewardId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponReward,
      () => GashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponRewardsGashaponRewardIdDelete(
      gashaponRewardId: gashaponRewardId,
    );
  }

  ///Delete Gashapon Reward
  ///@param gashapon_reward_id
  @DELETE(path: '/api/v1/back-office/gashapon-rewards/{gashapon_reward_id}')
  Future<chopper.Response<GashaponReward>>
  _apiV1BackOfficeGashaponRewardsGashaponRewardIdDelete({
    @Path('gashapon_reward_id') required String? gashaponRewardId,
  });

  ///Get Shop Item By Id
  ///@param shop_item_id
  Future<chopper.Response<ShopItem>> apiV1BackOfficeShopItemsShopItemIdGet({
    required String? shopItemId,
  }) {
    generatedMapping.putIfAbsent(ShopItem, () => ShopItem.fromJsonFactory);

    return _apiV1BackOfficeShopItemsShopItemIdGet(shopItemId: shopItemId);
  }

  ///Get Shop Item By Id
  ///@param shop_item_id
  @GET(path: '/api/v1/back-office/shop-items/{shop_item_id}')
  Future<chopper.Response<ShopItem>> _apiV1BackOfficeShopItemsShopItemIdGet({
    @Path('shop_item_id') required String? shopItemId,
  });

  ///Update Shop Item
  ///@param shop_item_id
  Future<chopper.Response<ShopItem>> apiV1BackOfficeShopItemsShopItemIdPut({
    required String? shopItemId,
    required BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut body,
  }) {
    generatedMapping.putIfAbsent(ShopItem, () => ShopItem.fromJsonFactory);

    return _apiV1BackOfficeShopItemsShopItemIdPut(
      shopItemId: shopItemId,
      body: body,
    );
  }

  ///Update Shop Item
  ///@param shop_item_id
  @PUT(
    path: '/api/v1/back-office/shop-items/{shop_item_id}',
    optionalBody: true,
  )
  @Multipart()
  Future<chopper.Response<ShopItem>> _apiV1BackOfficeShopItemsShopItemIdPut({
    @Path('shop_item_id') required String? shopItemId,
    @Part()
    required BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut body,
  });

  ///Delete Shop Item
  ///@param shop_item_id
  Future<chopper.Response<ShopItem>> apiV1BackOfficeShopItemsShopItemIdDelete({
    required String? shopItemId,
  }) {
    generatedMapping.putIfAbsent(ShopItem, () => ShopItem.fromJsonFactory);

    return _apiV1BackOfficeShopItemsShopItemIdDelete(shopItemId: shopItemId);
  }

  ///Delete Shop Item
  ///@param shop_item_id
  @DELETE(path: '/api/v1/back-office/shop-items/{shop_item_id}')
  Future<chopper.Response<ShopItem>> _apiV1BackOfficeShopItemsShopItemIdDelete({
    @Path('shop_item_id') required String? shopItemId,
  });

  ///Get Shop Item Image
  ///@param shop_item_id
  Future<chopper.Response> apiV1BackOfficeShopItemsShopItemIdShopItemImageGet({
    required String? shopItemId,
  }) {
    return _apiV1BackOfficeShopItemsShopItemIdShopItemImageGet(
      shopItemId: shopItemId,
    );
  }

  ///Get Shop Item Image
  ///@param shop_item_id
  @GET(path: '/api/v1/back-office/shop-items/{shop_item_id}/shop-item-image')
  Future<chopper.Response> _apiV1BackOfficeShopItemsShopItemIdShopItemImageGet({
    @Path('shop_item_id') required String? shopItemId,
  });

  ///Get Term And Condition
  Future<chopper.Response<TermAndCondition>>
  apiV1BackOfficeTermAndConditionsGet() {
    generatedMapping.putIfAbsent(
      TermAndCondition,
      () => TermAndCondition.fromJsonFactory,
    );

    return _apiV1BackOfficeTermAndConditionsGet();
  }

  ///Get Term And Condition
  @GET(path: '/api/v1/back-office/term-and-conditions')
  Future<chopper.Response<TermAndCondition>>
  _apiV1BackOfficeTermAndConditionsGet();

  ///Update Term And Condition
  Future<chopper.Response<TermAndCondition>>
  apiV1BackOfficeTermAndConditionsPut({
    required CreateOrUpdateTermAndCondition? body,
  }) {
    generatedMapping.putIfAbsent(
      TermAndCondition,
      () => TermAndCondition.fromJsonFactory,
    );

    return _apiV1BackOfficeTermAndConditionsPut(body: body);
  }

  ///Update Term And Condition
  @PUT(path: '/api/v1/back-office/term-and-conditions', optionalBody: true)
  Future<chopper.Response<TermAndCondition>>
  _apiV1BackOfficeTermAndConditionsPut({
    @Body() required CreateOrUpdateTermAndCondition? body,
  });

  ///Setup Term And Condition
  Future<chopper.Response<TermAndCondition>>
  apiV1BackOfficeTermAndConditionsPost({
    required CreateOrUpdateTermAndCondition? body,
  }) {
    generatedMapping.putIfAbsent(
      TermAndCondition,
      () => TermAndCondition.fromJsonFactory,
    );

    return _apiV1BackOfficeTermAndConditionsPost(body: body);
  }

  ///Setup Term And Condition
  @POST(path: '/api/v1/back-office/term-and-conditions', optionalBody: true)
  Future<chopper.Response<TermAndCondition>>
  _apiV1BackOfficeTermAndConditionsPost({
    @Body() required CreateOrUpdateTermAndCondition? body,
  });

  ///Get Campaigns
  ///@param campaign_type
  ///@param name
  ///@param status
  ///@param registration_status
  ///@param order_by
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageCampaign>> apiV1BackOfficeCampaignsGet({
    String? campaignType,
    String? name,
    String? status,
    String? registrationStatus,
    String? orderBy,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageCampaign,
      () => CustomizedPageCampaign.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsGet(
      campaignType: campaignType,
      name: name,
      status: status,
      registrationStatus: registrationStatus,
      orderBy: orderBy,
      page: page,
      size: size,
    );
  }

  ///Get Campaigns
  ///@param campaign_type
  ///@param name
  ///@param status
  ///@param registration_status
  ///@param order_by
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/campaigns')
  Future<chopper.Response<CustomizedPageCampaign>>
  _apiV1BackOfficeCampaignsGet({
    @Query('campaign_type') String? campaignType,
    @Query('name') String? name,
    @Query('status') String? status,
    @Query('registration_status') String? registrationStatus,
    @Query('order_by') String? orderBy,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Campaign
  Future<chopper.Response<Campaign>> apiV1BackOfficeCampaignsPost({
    required BodyCreateCampaignApiV1BackOfficeCampaignsPost body,
  }) {
    generatedMapping.putIfAbsent(Campaign, () => Campaign.fromJsonFactory);

    return _apiV1BackOfficeCampaignsPost(body: body);
  }

  ///Create Campaign
  @POST(path: '/api/v1/back-office/campaigns', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Campaign>> _apiV1BackOfficeCampaignsPost({
    @Part() required BodyCreateCampaignApiV1BackOfficeCampaignsPost body,
  });

  ///Get Campaign List
  Future<chopper.Response> apiV1BackOfficeCampaignsListGet() {
    return _apiV1BackOfficeCampaignsListGet();
  }

  ///Get Campaign List
  @GET(path: '/api/v1/back-office/campaigns/list')
  Future<chopper.Response> _apiV1BackOfficeCampaignsListGet();

  ///Get Campaign By Id
  ///@param campaign_id
  Future<chopper.Response<Campaign>> apiV1BackOfficeCampaignsCampaignIdGet({
    required String? campaignId,
  }) {
    generatedMapping.putIfAbsent(Campaign, () => Campaign.fromJsonFactory);

    return _apiV1BackOfficeCampaignsCampaignIdGet(campaignId: campaignId);
  }

  ///Get Campaign By Id
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}')
  Future<chopper.Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Update Campaign
  ///@param campaign_id
  ///@param delete_banner_image
  Future<chopper.Response<Campaign>> apiV1BackOfficeCampaignsCampaignIdPut({
    required String? campaignId,
    bool? deleteBannerImage,
    required BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut body,
  }) {
    generatedMapping.putIfAbsent(Campaign, () => Campaign.fromJsonFactory);

    return _apiV1BackOfficeCampaignsCampaignIdPut(
      campaignId: campaignId,
      deleteBannerImage: deleteBannerImage,
      body: body,
    );
  }

  ///Update Campaign
  ///@param campaign_id
  ///@param delete_banner_image
  @PUT(path: '/api/v1/back-office/campaigns/{campaign_id}', optionalBody: true)
  @Multipart()
  Future<chopper.Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdPut({
    @Path('campaign_id') required String? campaignId,
    @Query('delete_banner_image') bool? deleteBannerImage,
    @Part()
    required BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut body,
  });

  ///Delete Campaign
  ///@param campaign_id
  Future<chopper.Response<Campaign>> apiV1BackOfficeCampaignsCampaignIdDelete({
    required String? campaignId,
  }) {
    generatedMapping.putIfAbsent(Campaign, () => Campaign.fromJsonFactory);

    return _apiV1BackOfficeCampaignsCampaignIdDelete(campaignId: campaignId);
  }

  ///Delete Campaign
  ///@param campaign_id
  @DELETE(path: '/api/v1/back-office/campaigns/{campaign_id}')
  Future<chopper.Response<Campaign>> _apiV1BackOfficeCampaignsCampaignIdDelete({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Image
  ///@param campaign_id
  Future<chopper.Response> apiV1BackOfficeCampaignsCampaignIdCampaignImageGet({
    required String? campaignId,
  }) {
    return _apiV1BackOfficeCampaignsCampaignIdCampaignImageGet(
      campaignId: campaignId,
    );
  }

  ///Get Campaign Image
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-image')
  Future<chopper.Response> _apiV1BackOfficeCampaignsCampaignIdCampaignImageGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Banner Image
  ///@param campaign_id
  Future<chopper.Response> apiV1BackOfficeCampaignsCampaignIdBannerImageGet({
    required String? campaignId,
  }) {
    return _apiV1BackOfficeCampaignsCampaignIdBannerImageGet(
      campaignId: campaignId,
    );
  }

  ///Get Campaign Banner Image
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}/banner-image')
  Future<chopper.Response> _apiV1BackOfficeCampaignsCampaignIdBannerImageGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign User Roles
  ///@param campaign_id
  Future<chopper.Response<List<CampaignUserRole>>>
  apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesGet({
    required String? campaignId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignUserRole,
      () => CampaignUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesGet(
      campaignId: campaignId,
    );
  }

  ///Get Campaign User Roles
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-user-roles')
  Future<chopper.Response<List<CampaignUserRole>>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Create Campaign User Role
  ///@param campaign_id
  Future<chopper.Response<CampaignUserRole>>
  apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesPost({
    required String? campaignId,
    required CreateOrUpdateCampaignUserRole? body,
  }) {
    generatedMapping.putIfAbsent(
      CampaignUserRole,
      () => CampaignUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesPost(
      campaignId: campaignId,
      body: body,
    );
  }

  ///Create Campaign User Role
  ///@param campaign_id
  @POST(
    path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-user-roles',
    optionalBody: true,
  )
  Future<chopper.Response<CampaignUserRole>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesPost({
    @Path('campaign_id') required String? campaignId,
    @Body() required CreateOrUpdateCampaignUserRole? body,
  });

  ///Update Campaign User Role
  ///@param campaign_id
  ///@param campaign_user_role_id
  Future<chopper.Response<CampaignUserRole>>
  apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdPut({
    required String? campaignId,
    required String? campaignUserRoleId,
    required CreateOrUpdateCampaignUserRole? body,
  }) {
    generatedMapping.putIfAbsent(
      CampaignUserRole,
      () => CampaignUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdPut(
      campaignId: campaignId,
      campaignUserRoleId: campaignUserRoleId,
      body: body,
    );
  }

  ///Update Campaign User Role
  ///@param campaign_id
  ///@param campaign_user_role_id
  @PUT(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-user-roles/{campaign_user_role_id}',
    optionalBody: true,
  )
  Future<chopper.Response<CampaignUserRole>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdPut({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_user_role_id') required String? campaignUserRoleId,
    @Body() required CreateOrUpdateCampaignUserRole? body,
  });

  ///Delete Campaign User Role
  ///@param campaign_id
  ///@param campaign_user_role_id
  Future<chopper.Response<CampaignUserRole>>
  apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdDelete({
    required String? campaignId,
    required String? campaignUserRoleId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignUserRole,
      () => CampaignUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdDelete(
      campaignId: campaignId,
      campaignUserRoleId: campaignUserRoleId,
    );
  }

  ///Delete Campaign User Role
  ///@param campaign_id
  ///@param campaign_user_role_id
  @DELETE(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-user-roles/{campaign_user_role_id}',
  )
  Future<chopper.Response<CampaignUserRole>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignUserRolesCampaignUserRoleIdDelete({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_user_role_id') required String? campaignUserRoleId,
  });

  ///Get Campaign Missions
  ///@param campaign_id
  Future<chopper.Response<List<CampaignMission>>>
  apiV1BackOfficeCampaignsCampaignIdCampaignMissionsGet({
    required String? campaignId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignMission,
      () => CampaignMission.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsGet(
      campaignId: campaignId,
    );
  }

  ///Get Campaign Missions
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-missions')
  Future<chopper.Response<List<CampaignMission>>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Create Campaign Mission
  ///@param campaign_id
  Future<chopper.Response<CampaignMission>>
  apiV1BackOfficeCampaignsCampaignIdCampaignMissionsPost({
    required String? campaignId,
    required CreateOrUpdateCampaignMission? body,
  }) {
    generatedMapping.putIfAbsent(
      CampaignMission,
      () => CampaignMission.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsPost(
      campaignId: campaignId,
      body: body,
    );
  }

  ///Create Campaign Mission
  ///@param campaign_id
  @POST(
    path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-missions',
    optionalBody: true,
  )
  Future<chopper.Response<CampaignMission>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsPost({
    @Path('campaign_id') required String? campaignId,
    @Body() required CreateOrUpdateCampaignMission? body,
  });

  ///Get Campaign Mission
  ///@param campaign_id
  ///@param campaign_mission_id
  Future<chopper.Response<CampaignMission>>
  apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdGet({
    required String? campaignId,
    required String? campaignMissionId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignMission,
      () => CampaignMission.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdGet(
      campaignId: campaignId,
      campaignMissionId: campaignMissionId,
    );
  }

  ///Get Campaign Mission
  ///@param campaign_id
  ///@param campaign_mission_id
  @GET(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-missions/{campaign_mission_id}',
  )
  Future<chopper.Response<CampaignMission>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdGet({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_mission_id') required String? campaignMissionId,
  });

  ///Update Campaign Mission
  ///@param campaign_id
  ///@param campaign_mission_id
  Future<chopper.Response<CampaignMission>>
  apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdPut({
    required String? campaignId,
    required String? campaignMissionId,
    required CreateOrUpdateCampaignMission? body,
  }) {
    generatedMapping.putIfAbsent(
      CampaignMission,
      () => CampaignMission.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdPut(
      campaignId: campaignId,
      campaignMissionId: campaignMissionId,
      body: body,
    );
  }

  ///Update Campaign Mission
  ///@param campaign_id
  ///@param campaign_mission_id
  @PUT(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-missions/{campaign_mission_id}',
    optionalBody: true,
  )
  Future<chopper.Response<CampaignMission>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdPut({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_mission_id') required String? campaignMissionId,
    @Body() required CreateOrUpdateCampaignMission? body,
  });

  ///Delete Campaign Mission
  ///@param campaign_id
  ///@param campaign_mission_id
  Future<chopper.Response<CampaignMission>>
  apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdDelete({
    required String? campaignId,
    required String? campaignMissionId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignMission,
      () => CampaignMission.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdDelete(
      campaignId: campaignId,
      campaignMissionId: campaignMissionId,
    );
  }

  ///Delete Campaign Mission
  ///@param campaign_id
  ///@param campaign_mission_id
  @DELETE(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-missions/{campaign_mission_id}',
  )
  Future<chopper.Response<CampaignMission>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignMissionsCampaignMissionIdDelete({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_mission_id') required String? campaignMissionId,
  });

  ///Get Campaign Tickets
  ///@param campaign_id
  Future<chopper.Response<List<CampaignTicket>>>
  apiV1BackOfficeCampaignsCampaignIdCampaignTicketsGet({
    required String? campaignId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignTicket,
      () => CampaignTicket.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsGet(
      campaignId: campaignId,
    );
  }

  ///Get Campaign Tickets
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-tickets')
  Future<chopper.Response<List<CampaignTicket>>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Create Campaign Ticket
  ///@param campaign_id
  Future<chopper.Response<CampaignTicket>>
  apiV1BackOfficeCampaignsCampaignIdCampaignTicketsPost({
    required String? campaignId,
    required CreateOrUpdateCampaignTicket? body,
  }) {
    generatedMapping.putIfAbsent(
      CampaignTicket,
      () => CampaignTicket.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsPost(
      campaignId: campaignId,
      body: body,
    );
  }

  ///Create Campaign Ticket
  ///@param campaign_id
  @POST(
    path: '/api/v1/back-office/campaigns/{campaign_id}/campaign-tickets',
    optionalBody: true,
  )
  Future<chopper.Response<CampaignTicket>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsPost({
    @Path('campaign_id') required String? campaignId,
    @Body() required CreateOrUpdateCampaignTicket? body,
  });

  ///Update Campaign Ticket
  ///@param campaign_id
  ///@param campaign_ticket_id
  Future<chopper.Response<CampaignTicket>>
  apiV1BackOfficeCampaignsCampaignIdCampaignTicketsCampaignTicketIdPut({
    required String? campaignId,
    required String? campaignTicketId,
    required CreateOrUpdateCampaignTicket? body,
  }) {
    generatedMapping.putIfAbsent(
      CampaignTicket,
      () => CampaignTicket.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsCampaignTicketIdPut(
      campaignId: campaignId,
      campaignTicketId: campaignTicketId,
      body: body,
    );
  }

  ///Update Campaign Ticket
  ///@param campaign_id
  ///@param campaign_ticket_id
  @PUT(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-tickets/{campaign_ticket_id}',
    optionalBody: true,
  )
  Future<chopper.Response<CampaignTicket>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsCampaignTicketIdPut({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_ticket_id') required String? campaignTicketId,
    @Body() required CreateOrUpdateCampaignTicket? body,
  });

  ///Delete Campaign Ticket
  ///@param campaign_id
  ///@param campaign_ticket_id
  Future<chopper.Response<CampaignTicket>>
  apiV1BackOfficeCampaignsCampaignIdCampaignTicketsCampaignTicketIdDelete({
    required String? campaignId,
    required String? campaignTicketId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignTicket,
      () => CampaignTicket.fromJsonFactory,
    );

    return _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsCampaignTicketIdDelete(
      campaignId: campaignId,
      campaignTicketId: campaignTicketId,
    );
  }

  ///Delete Campaign Ticket
  ///@param campaign_id
  ///@param campaign_ticket_id
  @DELETE(
    path:
        '/api/v1/back-office/campaigns/{campaign_id}/campaign-tickets/{campaign_ticket_id}',
  )
  Future<chopper.Response<CampaignTicket>>
  _apiV1BackOfficeCampaignsCampaignIdCampaignTicketsCampaignTicketIdDelete({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_ticket_id') required String? campaignTicketId,
  });

  ///Get Campaign Dashboard
  ///@param campaign_id
  Future<chopper.Response> apiV1BackOfficeCampaignsCampaignIdDashboardGet({
    required String? campaignId,
  }) {
    return _apiV1BackOfficeCampaignsCampaignIdDashboardGet(
      campaignId: campaignId,
    );
  }

  ///Get Campaign Dashboard
  ///@param campaign_id
  @GET(path: '/api/v1/back-office/campaigns/{campaign_id}/dashboard')
  Future<chopper.Response> _apiV1BackOfficeCampaignsCampaignIdDashboardGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Published Gashapon Machines
  ///@param challenge_id
  ///@param name
  ///@param status
  ///@param point_type
  ///@param order_by
  Future<chopper.Response<List<GashaponMachinePublicView>>>
  apiV1GashaponMachinesGet({
    String? challengeId,
    String? name,
    String? status,
    String? pointType,
    String? orderBy,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachinePublicView,
      () => GashaponMachinePublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGet(
      challengeId: challengeId,
      name: name,
      status: status,
      pointType: pointType,
      orderBy: orderBy,
    );
  }

  ///Get Published Gashapon Machines
  ///@param challenge_id
  ///@param name
  ///@param status
  ///@param point_type
  ///@param order_by
  @GET(path: '/api/v1/gashapon-machines')
  Future<chopper.Response<List<GashaponMachinePublicView>>>
  _apiV1GashaponMachinesGet({
    @Query('challenge_id') String? challengeId,
    @Query('name') String? name,
    @Query('status') String? status,
    @Query('point_type') String? pointType,
    @Query('order_by') String? orderBy,
  });

  ///Get Published Gashapon Machine By Id
  ///@param gashapon_machine_id
  Future<chopper.Response<GashaponMachinePublicView>>
  apiV1GashaponMachinesGashaponMachineIdGet({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponMachinePublicView,
      () => GashaponMachinePublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGashaponMachineIdGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Published Gashapon Machine By Id
  ///@param gashapon_machine_id
  @GET(path: '/api/v1/gashapon-machines/{gashapon_machine_id}')
  Future<chopper.Response<GashaponMachinePublicView>>
  _apiV1GashaponMachinesGashaponMachineIdGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Get Published Gashapon Machine Image
  ///@param gashapon_machine_id
  Future<chopper.Response>
  apiV1GashaponMachinesGashaponMachineIdGashaponMachineImageGet({
    required String? gashaponMachineId,
  }) {
    return _apiV1GashaponMachinesGashaponMachineIdGashaponMachineImageGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Published Gashapon Machine Image
  ///@param gashapon_machine_id
  @GET(
    path:
        '/api/v1/gashapon-machines/{gashapon_machine_id}/gashapon-machine-image',
  )
  Future<chopper.Response>
  _apiV1GashaponMachinesGashaponMachineIdGashaponMachineImageGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Get Gashapon Machine Rewards
  ///@param gashapon_machine_id
  Future<chopper.Response<List<GashaponRewardWithChancePercentagePublicView>>>
  apiV1GashaponMachinesGashaponMachineIdRewardsGet({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponRewardWithChancePercentagePublicView,
      () => GashaponRewardWithChancePercentagePublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGashaponMachineIdRewardsGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Gashapon Machine Rewards
  ///@param gashapon_machine_id
  @GET(path: '/api/v1/gashapon-machines/{gashapon_machine_id}/rewards')
  Future<chopper.Response<List<GashaponRewardWithChancePercentagePublicView>>>
  _apiV1GashaponMachinesGashaponMachineIdRewardsGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Purchase Gashapon Machine
  ///@param gashapon_machine_id
  Future<chopper.Response<UserGashaponRewardPublicView>>
  apiV1GashaponMachinesGashaponMachineIdPurchasePost({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponRewardPublicView,
      () => UserGashaponRewardPublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGashaponMachineIdPurchasePost(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Purchase Gashapon Machine
  ///@param gashapon_machine_id
  @POST(
    path: '/api/v1/gashapon-machines/{gashapon_machine_id}/purchase',
    optionalBody: true,
  )
  Future<chopper.Response<UserGashaponRewardPublicView>>
  _apiV1GashaponMachinesGashaponMachineIdPurchasePost({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Roll Gashapon Machine
  ///@param gashapon_machine_id
  Future<chopper.Response<UserGashaponRewardPublicView>>
  apiV1GashaponMachinesGashaponMachineIdRollPost({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponRewardPublicView,
      () => UserGashaponRewardPublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGashaponMachineIdRollPost(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Roll Gashapon Machine
  ///@param gashapon_machine_id
  @POST(
    path: '/api/v1/gashapon-machines/{gashapon_machine_id}/roll',
    optionalBody: true,
  )
  Future<chopper.Response<UserGashaponRewardPublicView>>
  _apiV1GashaponMachinesGashaponMachineIdRollPost({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Get Published Shops
  ///@param name
  ///@param status
  ///@param category
  Future<chopper.Response<List<ShopPublicView>>> apiV1ShopsGet({
    String? name,
    String? status,
    String? category,
  }) {
    generatedMapping.putIfAbsent(
      ShopPublicView,
      () => ShopPublicView.fromJsonFactory,
    );

    return _apiV1ShopsGet(name: name, status: status, category: category);
  }

  ///Get Published Shops
  ///@param name
  ///@param status
  ///@param category
  @GET(path: '/api/v1/shops')
  Future<chopper.Response<List<ShopPublicView>>> _apiV1ShopsGet({
    @Query('name') String? name,
    @Query('status') String? status,
    @Query('category') String? category,
  });

  ///Get Published Shop By Id
  ///@param shop_id
  Future<chopper.Response<ShopPublicView>> apiV1ShopsShopIdGet({
    required String? shopId,
  }) {
    generatedMapping.putIfAbsent(
      ShopPublicView,
      () => ShopPublicView.fromJsonFactory,
    );

    return _apiV1ShopsShopIdGet(shopId: shopId);
  }

  ///Get Published Shop By Id
  ///@param shop_id
  @GET(path: '/api/v1/shops/{shop_id}')
  Future<chopper.Response<ShopPublicView>> _apiV1ShopsShopIdGet({
    @Path('shop_id') required String? shopId,
  });

  ///Get Published Shop Image
  ///@param shop_id
  Future<chopper.Response> apiV1ShopsShopIdShopImageGet({
    required String? shopId,
  }) {
    return _apiV1ShopsShopIdShopImageGet(shopId: shopId);
  }

  ///Get Published Shop Image
  ///@param shop_id
  @GET(path: '/api/v1/shops/{shop_id}/shop-image')
  Future<chopper.Response> _apiV1ShopsShopIdShopImageGet({
    @Path('shop_id') required String? shopId,
  });

  ///Get Published Shop Item Catalog
  ///@param shop_id
  Future<chopper.Response> apiV1ShopsShopIdShopItemCatalogGet({
    required String? shopId,
  }) {
    return _apiV1ShopsShopIdShopItemCatalogGet(shopId: shopId);
  }

  ///Get Published Shop Item Catalog
  ///@param shop_id
  @GET(path: '/api/v1/shops/{shop_id}/shop-item-catalog')
  Future<chopper.Response> _apiV1ShopsShopIdShopItemCatalogGet({
    @Path('shop_id') required String? shopId,
  });

  ///Get Published Shop Items By Shop
  ///@param shop_id
  Future<chopper.Response<List<ShopItemPublicView>>>
  apiV1ShopsShopIdShopItemsGet({required String? shopId}) {
    generatedMapping.putIfAbsent(
      ShopItemPublicView,
      () => ShopItemPublicView.fromJsonFactory,
    );

    return _apiV1ShopsShopIdShopItemsGet(shopId: shopId);
  }

  ///Get Published Shop Items By Shop
  ///@param shop_id
  @GET(path: '/api/v1/shops/{shop_id}/shop-items')
  Future<chopper.Response<List<ShopItemPublicView>>>
  _apiV1ShopsShopIdShopItemsGet({@Path('shop_id') required String? shopId});

  ///Get Step Transactions
  ///@param health_tracker_id
  ///@param started_date
  ///@param ended_date
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageStepTransaction>>
  apiV1HealthsHealthTrackerIdTransactionsGet({
    required String? healthTrackerId,
    String? startedDate,
    String? endedDate,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageStepTransaction,
      () => CustomizedPageStepTransaction.fromJsonFactory,
    );

    return _apiV1HealthsHealthTrackerIdTransactionsGet(
      healthTrackerId: healthTrackerId,
      startedDate: startedDate,
      endedDate: endedDate,
      page: page,
      size: size,
    );
  }

  ///Get Step Transactions
  ///@param health_tracker_id
  ///@param started_date
  ///@param ended_date
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/healths/{health_tracker_id}/transactions')
  Future<chopper.Response<CustomizedPageStepTransaction>>
  _apiV1HealthsHealthTrackerIdTransactionsGet({
    @Path('health_tracker_id') required String? healthTrackerId,
    @Query('started_date') String? startedDate,
    @Query('ended_date') String? endedDate,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create Step Transactions
  ///@param health_tracker_id
  Future<chopper.Response<StepTransaction>>
  apiV1HealthsHealthTrackerIdTransactionsPost({
    required String? healthTrackerId,
    required CreateStepTransaction? body,
  }) {
    generatedMapping.putIfAbsent(
      StepTransaction,
      () => StepTransaction.fromJsonFactory,
    );

    return _apiV1HealthsHealthTrackerIdTransactionsPost(
      healthTrackerId: healthTrackerId,
      body: body,
    );
  }

  ///Create Step Transactions
  ///@param health_tracker_id
  @POST(
    path: '/api/v1/healths/{health_tracker_id}/transactions',
    optionalBody: true,
  )
  Future<chopper.Response<StepTransaction>>
  _apiV1HealthsHealthTrackerIdTransactionsPost({
    @Path('health_tracker_id') required String? healthTrackerId,
    @Body() required CreateStepTransaction? body,
  });

  ///Get Daily
  ///@param health_tracker_id
  ///@param page Page number
  ///@param size
  ///@param started_date
  ///@param ended_date
  Future<chopper.Response<CustomizedPageDailyStepTransaction>>
  apiV1HealthsHealthTrackerIdTransactionsDailyGet({
    required String? healthTrackerId,
    int? page,
    int? size,
    String? startedDate,
    String? endedDate,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageDailyStepTransaction,
      () => CustomizedPageDailyStepTransaction.fromJsonFactory,
    );

    return _apiV1HealthsHealthTrackerIdTransactionsDailyGet(
      healthTrackerId: healthTrackerId,
      page: page,
      size: size,
      startedDate: startedDate,
      endedDate: endedDate,
    );
  }

  ///Get Daily
  ///@param health_tracker_id
  ///@param page Page number
  ///@param size
  ///@param started_date
  ///@param ended_date
  @GET(path: '/api/v1/healths/{health_tracker_id}/transactions/daily')
  Future<chopper.Response<CustomizedPageDailyStepTransaction>>
  _apiV1HealthsHealthTrackerIdTransactionsDailyGet({
    @Path('health_tracker_id') required String? healthTrackerId,
    @Query('page') int? page,
    @Query('size') int? size,
    @Query('started_date') String? startedDate,
    @Query('ended_date') String? endedDate,
  });

  ///Api Create Purchase
  ///@param campaign_id
  ///@param campaign_ticket_id
  ///@param X-Idempotency-Key
  Future<chopper.Response<CreatePurchaseResponse>>
  apiV1CampaignsCampaignIdTicketsCampaignTicketIdPurchasePost({
    required String? campaignId,
    required String? campaignTicketId,
    String? xIdempotencyKey,
  }) {
    generatedMapping.putIfAbsent(
      CreatePurchaseResponse,
      () => CreatePurchaseResponse.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdTicketsCampaignTicketIdPurchasePost(
      campaignId: campaignId,
      campaignTicketId: campaignTicketId,
      xIdempotencyKey: xIdempotencyKey?.toString(),
    );
  }

  ///Api Create Purchase
  ///@param campaign_id
  ///@param campaign_ticket_id
  ///@param X-Idempotency-Key
  @POST(
    path:
        '/api/v1/campaigns/{campaign_id}/tickets/{campaign_ticket_id}/purchase',
    optionalBody: true,
  )
  Future<chopper.Response<CreatePurchaseResponse>>
  _apiV1CampaignsCampaignIdTicketsCampaignTicketIdPurchasePost({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_ticket_id') required String? campaignTicketId,
    @Header('X-Idempotency-Key') String? xIdempotencyKey,
  });

  ///Api Create Stripe Payment Intent
  ///@param tx_id
  Future<chopper.Response<CreateStripePaymentIntentResponse>>
  apiV1CampaignsPaymentTransactionsTxIdStripePaymentIntentPost({
    required String? txId,
  }) {
    generatedMapping.putIfAbsent(
      CreateStripePaymentIntentResponse,
      () => CreateStripePaymentIntentResponse.fromJsonFactory,
    );

    return _apiV1CampaignsPaymentTransactionsTxIdStripePaymentIntentPost(
      txId: txId,
    );
  }

  ///Api Create Stripe Payment Intent
  ///@param tx_id
  @POST(
    path:
        '/api/v1/campaigns/payment-transactions/{tx_id}/stripe/payment-intent',
    optionalBody: true,
  )
  Future<chopper.Response<CreateStripePaymentIntentResponse>>
  _apiV1CampaignsPaymentTransactionsTxIdStripePaymentIntentPost({
    @Path('tx_id') required String? txId,
  });

  ///Api Get Purchase Status
  ///@param user_campaign_ticket_id
  Future<chopper.Response<PurchaseStatusResponse>>
  apiV1CampaignsPurchasesUserCampaignTicketIdGet({
    required String? userCampaignTicketId,
  }) {
    generatedMapping.putIfAbsent(
      PurchaseStatusResponse,
      () => PurchaseStatusResponse.fromJsonFactory,
    );

    return _apiV1CampaignsPurchasesUserCampaignTicketIdGet(
      userCampaignTicketId: userCampaignTicketId,
    );
  }

  ///Api Get Purchase Status
  ///@param user_campaign_ticket_id
  @GET(path: '/api/v1/campaigns/purchases/{user_campaign_ticket_id}')
  Future<chopper.Response<PurchaseStatusResponse>>
  _apiV1CampaignsPurchasesUserCampaignTicketIdGet({
    @Path('user_campaign_ticket_id') required String? userCampaignTicketId,
  });

  ///Api Cancel Purchase
  ///@param user_campaign_ticket_id
  Future<chopper.Response>
  apiV1CampaignsPurchasesUserCampaignTicketIdCancelPost({
    required String? userCampaignTicketId,
  }) {
    return _apiV1CampaignsPurchasesUserCampaignTicketIdCancelPost(
      userCampaignTicketId: userCampaignTicketId,
    );
  }

  ///Api Cancel Purchase
  ///@param user_campaign_ticket_id
  @POST(
    path: '/api/v1/campaigns/purchases/{user_campaign_ticket_id}/cancel',
    optionalBody: true,
  )
  Future<chopper.Response>
  _apiV1CampaignsPurchasesUserCampaignTicketIdCancelPost({
    @Path('user_campaign_ticket_id') required String? userCampaignTicketId,
  });

  ///Get Shop Item
  Future<chopper.Response<List<ShopItemPublicView>>> apiV1ShopItemsGet() {
    generatedMapping.putIfAbsent(
      ShopItemPublicView,
      () => ShopItemPublicView.fromJsonFactory,
    );

    return _apiV1ShopItemsGet();
  }

  ///Get Shop Item
  @GET(path: '/api/v1/shop-items')
  Future<chopper.Response<List<ShopItemPublicView>>> _apiV1ShopItemsGet();

  ///Get Shop Item By Id
  ///@param shop_item_id
  Future<chopper.Response<ShopItemPublicView>> apiV1ShopItemsShopItemIdGet({
    required String? shopItemId,
  }) {
    generatedMapping.putIfAbsent(
      ShopItemPublicView,
      () => ShopItemPublicView.fromJsonFactory,
    );

    return _apiV1ShopItemsShopItemIdGet(shopItemId: shopItemId);
  }

  ///Get Shop Item By Id
  ///@param shop_item_id
  @GET(path: '/api/v1/shop-items/{shop_item_id}')
  Future<chopper.Response<ShopItemPublicView>> _apiV1ShopItemsShopItemIdGet({
    @Path('shop_item_id') required String? shopItemId,
  });

  ///Get Shop Item Image
  ///@param shop_item_id
  Future<chopper.Response> apiV1ShopItemsShopItemIdItemImageGet({
    required String? shopItemId,
  }) {
    return _apiV1ShopItemsShopItemIdItemImageGet(shopItemId: shopItemId);
  }

  ///Get Shop Item Image
  ///@param shop_item_id
  @GET(path: '/api/v1/shop-items/{shop_item_id}/item-image')
  Future<chopper.Response> _apiV1ShopItemsShopItemIdItemImageGet({
    @Path('shop_item_id') required String? shopItemId,
  });

  ///Purchase Shop Item
  ///@param shop_item_id
  Future<chopper.Response<UserShopItemPublicView>>
  apiV1ShopItemsShopItemIdPurchasePost({required String? shopItemId}) {
    generatedMapping.putIfAbsent(
      UserShopItemPublicView,
      () => UserShopItemPublicView.fromJsonFactory,
    );

    return _apiV1ShopItemsShopItemIdPurchasePost(shopItemId: shopItemId);
  }

  ///Purchase Shop Item
  ///@param shop_item_id
  @POST(path: '/api/v1/shop-items/{shop_item_id}/purchase', optionalBody: true)
  Future<chopper.Response<UserShopItemPublicView>>
  _apiV1ShopItemsShopItemIdPurchasePost({
    @Path('shop_item_id') required String? shopItemId,
  });

  ///Get Term And Condition
  Future<chopper.Response<TermAndConditionPublicView>>
  apiV1TermAndConditionsGet() {
    generatedMapping.putIfAbsent(
      TermAndConditionPublicView,
      () => TermAndConditionPublicView.fromJsonFactory,
    );

    return _apiV1TermAndConditionsGet();
  }

  ///Get Term And Condition
  @GET(path: '/api/v1/term-and-conditions')
  Future<chopper.Response<TermAndConditionPublicView>>
  _apiV1TermAndConditionsGet();

  ///Get Published Campaigns
  ///@param campaign_type
  ///@param province
  Future<chopper.Response<List<CampaignPublicViewWithMeta>>> apiV1CampaignsGet({
    String? campaignType,
    String? province,
  }) {
    generatedMapping.putIfAbsent(
      CampaignPublicViewWithMeta,
      () => CampaignPublicViewWithMeta.fromJsonFactory,
    );

    return _apiV1CampaignsGet(campaignType: campaignType, province: province);
  }

  ///Get Published Campaigns
  ///@param campaign_type
  ///@param province
  @GET(path: '/api/v1/campaigns')
  Future<chopper.Response<List<CampaignPublicViewWithMeta>>>
  _apiV1CampaignsGet({
    @Query('campaign_type') String? campaignType,
    @Query('province') String? province,
  });

  ///Get Published Campaign By Id
  ///@param campaign_id
  Future<chopper.Response<CampaignPublicViewWithMeta>>
  apiV1CampaignsCampaignIdGet({required String? campaignId}) {
    generatedMapping.putIfAbsent(
      CampaignPublicViewWithMeta,
      () => CampaignPublicViewWithMeta.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdGet(campaignId: campaignId);
  }

  ///Get Published Campaign By Id
  ///@param campaign_id
  @GET(path: '/api/v1/campaigns/{campaign_id}')
  Future<chopper.Response<CampaignPublicViewWithMeta>>
  _apiV1CampaignsCampaignIdGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Image
  ///@param campaign_id
  Future<chopper.Response> apiV1CampaignsCampaignIdCampaignImageGet({
    required String? campaignId,
  }) {
    return _apiV1CampaignsCampaignIdCampaignImageGet(campaignId: campaignId);
  }

  ///Get Campaign Image
  ///@param campaign_id
  @GET(path: '/api/v1/campaigns/{campaign_id}/campaign-image')
  Future<chopper.Response> _apiV1CampaignsCampaignIdCampaignImageGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Banner Image
  ///@param campaign_id
  Future<chopper.Response> apiV1CampaignsCampaignIdBannerImageGet({
    required String? campaignId,
  }) {
    return _apiV1CampaignsCampaignIdBannerImageGet(campaignId: campaignId);
  }

  ///Get Campaign Banner Image
  ///@param campaign_id
  @GET(path: '/api/v1/campaigns/{campaign_id}/banner-image')
  Future<chopper.Response> _apiV1CampaignsCampaignIdBannerImageGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Join Free Campaign
  ///@param campaign_id
  Future<chopper.Response<UserCampaignProgressPublicView>>
  apiV1CampaignsCampaignIdJoinFreePost({required String? campaignId}) {
    generatedMapping.putIfAbsent(
      UserCampaignProgressPublicView,
      () => UserCampaignProgressPublicView.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdJoinFreePost(campaignId: campaignId);
  }

  ///Join Free Campaign
  ///@param campaign_id
  @POST(path: '/api/v1/campaigns/{campaign_id}/join-free', optionalBody: true)
  Future<chopper.Response<UserCampaignProgressPublicView>>
  _apiV1CampaignsCampaignIdJoinFreePost({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Tickets
  ///@param campaign_id
  Future<chopper.Response<List<CampaignTicketPublicView>>>
  apiV1CampaignsCampaignIdCampaignTicketsGet({required String? campaignId}) {
    generatedMapping.putIfAbsent(
      CampaignTicketPublicView,
      () => CampaignTicketPublicView.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdCampaignTicketsGet(campaignId: campaignId);
  }

  ///Get Campaign Tickets
  ///@param campaign_id
  @GET(path: '/api/v1/campaigns/{campaign_id}/campaign-tickets')
  Future<chopper.Response<List<CampaignTicketPublicView>>>
  _apiV1CampaignsCampaignIdCampaignTicketsGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Missions
  ///@param campaign_id
  Future<chopper.Response<List<CampaignMissionPublicViewWithProgress>>>
  apiV1CampaignsCampaignIdCampaignMissionsGet({required String? campaignId}) {
    generatedMapping.putIfAbsent(
      CampaignMissionPublicViewWithProgress,
      () => CampaignMissionPublicViewWithProgress.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdCampaignMissionsGet(campaignId: campaignId);
  }

  ///Get Campaign Missions
  ///@param campaign_id
  @GET(path: '/api/v1/campaigns/{campaign_id}/campaign-missions')
  Future<chopper.Response<List<CampaignMissionPublicViewWithProgress>>>
  _apiV1CampaignsCampaignIdCampaignMissionsGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Get Campaign Mission By Id
  ///@param campaign_id
  ///@param campaign_mission_id
  Future<chopper.Response<CampaignMissionPublicViewWithProgress>>
  apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdGet({
    required String? campaignId,
    required String? campaignMissionId,
  }) {
    generatedMapping.putIfAbsent(
      CampaignMissionPublicViewWithProgress,
      () => CampaignMissionPublicViewWithProgress.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdGet(
      campaignId: campaignId,
      campaignMissionId: campaignMissionId,
    );
  }

  ///Get Campaign Mission By Id
  ///@param campaign_id
  ///@param campaign_mission_id
  @GET(
    path:
        '/api/v1/campaigns/{campaign_id}/campaign-missions/{campaign_mission_id}',
  )
  Future<chopper.Response<CampaignMissionPublicViewWithProgress>>
  _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdGet({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_mission_id') required String? campaignMissionId,
  });

  ///Scan Campaign Mission Qr Code
  ///@param campaign_id
  ///@param campaign_mission_id
  Future<chopper.Response<UserCampaignMissionProgressPublicView>>
  apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdScanPost({
    required String? campaignId,
    required String? campaignMissionId,
    required ScanQrCampaignMissionBody? body,
  }) {
    generatedMapping.putIfAbsent(
      UserCampaignMissionProgressPublicView,
      () => UserCampaignMissionProgressPublicView.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdScanPost(
      campaignId: campaignId,
      campaignMissionId: campaignMissionId,
      body: body,
    );
  }

  ///Scan Campaign Mission Qr Code
  ///@param campaign_id
  ///@param campaign_mission_id
  @POST(
    path:
        '/api/v1/campaigns/{campaign_id}/campaign-missions/{campaign_mission_id}/scan',
    optionalBody: true,
  )
  Future<chopper.Response<UserCampaignMissionProgressPublicView>>
  _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdScanPost({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_mission_id') required String? campaignMissionId,
    @Body() required ScanQrCampaignMissionBody? body,
  });

  ///Submit Campaign Mission Answer
  ///@param campaign_id
  ///@param campaign_mission_id
  Future<chopper.Response<UserCampaignMissionProgressPublicView>>
  apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdSubmitAnswerPost({
    required String? campaignId,
    required String? campaignMissionId,
    required SubmitAnswerCampaignMissionBody? body,
  }) {
    generatedMapping.putIfAbsent(
      UserCampaignMissionProgressPublicView,
      () => UserCampaignMissionProgressPublicView.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdSubmitAnswerPost(
      campaignId: campaignId,
      campaignMissionId: campaignMissionId,
      body: body,
    );
  }

  ///Submit Campaign Mission Answer
  ///@param campaign_id
  ///@param campaign_mission_id
  @POST(
    path:
        '/api/v1/campaigns/{campaign_id}/campaign-missions/{campaign_mission_id}/submit-answer',
    optionalBody: true,
  )
  Future<chopper.Response<UserCampaignMissionProgressPublicView>>
  _apiV1CampaignsCampaignIdCampaignMissionsCampaignMissionIdSubmitAnswerPost({
    @Path('campaign_id') required String? campaignId,
    @Path('campaign_mission_id') required String? campaignMissionId,
    @Body() required SubmitAnswerCampaignMissionBody? body,
  });

  ///Get User Campaign Progress
  ///@param campaign_id
  Future<chopper.Response<UserCampaignProgressPublicView>>
  apiV1CampaignsCampaignIdUserCampaignProgressGet({
    required String? campaignId,
  }) {
    generatedMapping.putIfAbsent(
      UserCampaignProgressPublicView,
      () => UserCampaignProgressPublicView.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdUserCampaignProgressGet(
      campaignId: campaignId,
    );
  }

  ///Get User Campaign Progress
  ///@param campaign_id
  @GET(path: '/api/v1/campaigns/{campaign_id}/user-campaign-progress')
  Future<chopper.Response<UserCampaignProgressPublicView>>
  _apiV1CampaignsCampaignIdUserCampaignProgressGet({
    @Path('campaign_id') required String? campaignId,
  });

  ///Claim Campaign Rewards
  ///@param campaign_id
  Future<chopper.Response<List<ClaimedCampaignReward>>>
  apiV1CampaignsCampaignIdClaimRewardsPost({required String? campaignId}) {
    generatedMapping.putIfAbsent(
      ClaimedCampaignReward,
      () => ClaimedCampaignReward.fromJsonFactory,
    );

    return _apiV1CampaignsCampaignIdClaimRewardsPost(campaignId: campaignId);
  }

  ///Claim Campaign Rewards
  ///@param campaign_id
  @POST(
    path: '/api/v1/campaigns/{campaign_id}/claim-rewards',
    optionalBody: true,
  )
  Future<chopper.Response<List<ClaimedCampaignReward>>>
  _apiV1CampaignsCampaignIdClaimRewardsPost({
    @Path('campaign_id') required String? campaignId,
  });
}

@JsonSerializable(explicitToJson: true)
class AccessTokenResponse {
  const AccessTokenResponse({
    required this.accessToken,
    required this.accessTokenExpires,
    required this.refreshToken,
    required this.refreshTokenExpires,
  });

  factory AccessTokenResponse.fromJson(Map<String, dynamic> json) =>
      _$AccessTokenResponseFromJson(json);

  static const toJsonFactory = _$AccessTokenResponseToJson;
  Map<String, dynamic> toJson() => _$AccessTokenResponseToJson(this);

  @JsonKey(name: 'access_token')
  final String accessToken;
  @JsonKey(name: 'access_token_expires')
  final DateTime accessTokenExpires;
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @JsonKey(name: 'refresh_token_expires')
  final DateTime refreshTokenExpires;
  static const fromJsonFactory = _$AccessTokenResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AccessTokenResponse &&
            (identical(other.accessToken, accessToken) ||
                const DeepCollectionEquality().equals(
                  other.accessToken,
                  accessToken,
                )) &&
            (identical(other.accessTokenExpires, accessTokenExpires) ||
                const DeepCollectionEquality().equals(
                  other.accessTokenExpires,
                  accessTokenExpires,
                )) &&
            (identical(other.refreshToken, refreshToken) ||
                const DeepCollectionEquality().equals(
                  other.refreshToken,
                  refreshToken,
                )) &&
            (identical(other.refreshTokenExpires, refreshTokenExpires) ||
                const DeepCollectionEquality().equals(
                  other.refreshTokenExpires,
                  refreshTokenExpires,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accessToken) ^
      const DeepCollectionEquality().hash(accessTokenExpires) ^
      const DeepCollectionEquality().hash(refreshToken) ^
      const DeepCollectionEquality().hash(refreshTokenExpires) ^
      runtimeType.hashCode;
}

extension $AccessTokenResponseExtension on AccessTokenResponse {
  AccessTokenResponse copyWith({
    String? accessToken,
    DateTime? accessTokenExpires,
    String? refreshToken,
    DateTime? refreshTokenExpires,
  }) {
    return AccessTokenResponse(
      accessToken: accessToken ?? this.accessToken,
      accessTokenExpires: accessTokenExpires ?? this.accessTokenExpires,
      refreshToken: refreshToken ?? this.refreshToken,
      refreshTokenExpires: refreshTokenExpires ?? this.refreshTokenExpires,
    );
  }

  AccessTokenResponse copyWithWrapped({
    Wrapped<String>? accessToken,
    Wrapped<DateTime>? accessTokenExpires,
    Wrapped<String>? refreshToken,
    Wrapped<DateTime>? refreshTokenExpires,
  }) {
    return AccessTokenResponse(
      accessToken: (accessToken != null ? accessToken.value : this.accessToken),
      accessTokenExpires: (accessTokenExpires != null
          ? accessTokenExpires.value
          : this.accessTokenExpires),
      refreshToken: (refreshToken != null
          ? refreshToken.value
          : this.refreshToken),
      refreshTokenExpires: (refreshTokenExpires != null
          ? refreshTokenExpires.value
          : this.refreshTokenExpires),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Address {
  const Address({
    required this.country,
    this.city,
    this.state,
    this.zipCode,
    this.address1,
    this.address2,
  });

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  static const toJsonFactory = _$AddressToJson;
  Map<String, dynamic> toJson() => _$AddressToJson(this);

  @JsonKey(name: 'country')
  final String country;
  @JsonKey(name: 'city')
  final dynamic city;
  @JsonKey(name: 'state')
  final dynamic state;
  @JsonKey(name: 'zip_code')
  final dynamic zipCode;
  @JsonKey(name: 'address_1')
  final dynamic address1;
  @JsonKey(name: 'address_2')
  final dynamic address2;
  static const fromJsonFactory = _$AddressFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Address &&
            (identical(other.country, country) ||
                const DeepCollectionEquality().equals(
                  other.country,
                  country,
                )) &&
            (identical(other.city, city) ||
                const DeepCollectionEquality().equals(other.city, city)) &&
            (identical(other.state, state) ||
                const DeepCollectionEquality().equals(other.state, state)) &&
            (identical(other.zipCode, zipCode) ||
                const DeepCollectionEquality().equals(
                  other.zipCode,
                  zipCode,
                )) &&
            (identical(other.address1, address1) ||
                const DeepCollectionEquality().equals(
                  other.address1,
                  address1,
                )) &&
            (identical(other.address2, address2) ||
                const DeepCollectionEquality().equals(
                  other.address2,
                  address2,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(country) ^
      const DeepCollectionEquality().hash(city) ^
      const DeepCollectionEquality().hash(state) ^
      const DeepCollectionEquality().hash(zipCode) ^
      const DeepCollectionEquality().hash(address1) ^
      const DeepCollectionEquality().hash(address2) ^
      runtimeType.hashCode;
}

extension $AddressExtension on Address {
  Address copyWith({
    String? country,
    dynamic city,
    dynamic state,
    dynamic zipCode,
    dynamic address1,
    dynamic address2,
  }) {
    return Address(
      country: country ?? this.country,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      address1: address1 ?? this.address1,
      address2: address2 ?? this.address2,
    );
  }

  Address copyWithWrapped({
    Wrapped<String>? country,
    Wrapped<dynamic>? city,
    Wrapped<dynamic>? state,
    Wrapped<dynamic>? zipCode,
    Wrapped<dynamic>? address1,
    Wrapped<dynamic>? address2,
  }) {
    return Address(
      country: (country != null ? country.value : this.country),
      city: (city != null ? city.value : this.city),
      state: (state != null ? state.value : this.state),
      zipCode: (zipCode != null ? zipCode.value : this.zipCode),
      address1: (address1 != null ? address1.value : this.address1),
      address2: (address2 != null ? address2.value : this.address2),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class AppleMobileSignIn {
  const AppleMobileSignIn({
    required this.identityToken,
    this.authorizationCode,
    this.appleUserId,
    this.email,
    this.fullName,
  });

  factory AppleMobileSignIn.fromJson(Map<String, dynamic> json) =>
      _$AppleMobileSignInFromJson(json);

  static const toJsonFactory = _$AppleMobileSignInToJson;
  Map<String, dynamic> toJson() => _$AppleMobileSignInToJson(this);

  @JsonKey(name: 'identity_token')
  final String identityToken;
  @JsonKey(name: 'authorization_code')
  final dynamic authorizationCode;
  @JsonKey(name: 'apple_user_id')
  final dynamic appleUserId;
  @JsonKey(name: 'email')
  final dynamic email;
  @JsonKey(name: 'full_name')
  final dynamic fullName;
  static const fromJsonFactory = _$AppleMobileSignInFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AppleMobileSignIn &&
            (identical(other.identityToken, identityToken) ||
                const DeepCollectionEquality().equals(
                  other.identityToken,
                  identityToken,
                )) &&
            (identical(other.authorizationCode, authorizationCode) ||
                const DeepCollectionEquality().equals(
                  other.authorizationCode,
                  authorizationCode,
                )) &&
            (identical(other.appleUserId, appleUserId) ||
                const DeepCollectionEquality().equals(
                  other.appleUserId,
                  appleUserId,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.fullName, fullName) ||
                const DeepCollectionEquality().equals(
                  other.fullName,
                  fullName,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(identityToken) ^
      const DeepCollectionEquality().hash(authorizationCode) ^
      const DeepCollectionEquality().hash(appleUserId) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(fullName) ^
      runtimeType.hashCode;
}

extension $AppleMobileSignInExtension on AppleMobileSignIn {
  AppleMobileSignIn copyWith({
    String? identityToken,
    dynamic authorizationCode,
    dynamic appleUserId,
    dynamic email,
    dynamic fullName,
  }) {
    return AppleMobileSignIn(
      identityToken: identityToken ?? this.identityToken,
      authorizationCode: authorizationCode ?? this.authorizationCode,
      appleUserId: appleUserId ?? this.appleUserId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
    );
  }

  AppleMobileSignIn copyWithWrapped({
    Wrapped<String>? identityToken,
    Wrapped<dynamic>? authorizationCode,
    Wrapped<dynamic>? appleUserId,
    Wrapped<dynamic>? email,
    Wrapped<dynamic>? fullName,
  }) {
    return AppleMobileSignIn(
      identityToken: (identityToken != null
          ? identityToken.value
          : this.identityToken),
      authorizationCode: (authorizationCode != null
          ? authorizationCode.value
          : this.authorizationCode),
      appleUserId: (appleUserId != null ? appleUserId.value : this.appleUserId),
      email: (email != null ? email.value : this.email),
      fullName: (fullName != null ? fullName.value : this.fullName),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BackOfficeUser {
  const BackOfficeUser({
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.countryCode,
    required this.roles,
    required this.username,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.isActive,
    required this.isPasswordSetup,
    required this.lastLoginDate,
  });

  factory BackOfficeUser.fromJson(Map<String, dynamic> json) =>
      _$BackOfficeUserFromJson(json);

  static const toJsonFactory = _$BackOfficeUserToJson;
  Map<String, dynamic> toJson() => _$BackOfficeUserToJson(this);

  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'email')
  final dynamic email;
  @JsonKey(name: 'phone')
  final dynamic phone;
  @JsonKey(name: 'country_code')
  final dynamic countryCode;
  @JsonKey(
    name: 'roles',
    toJson: backOfficeUserRolesListToJson,
    fromJson: backOfficeUserRolesListFromJson,
  )
  final List<enums.BackOfficeUserRoles> roles;
  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'is_password_setup')
  final bool isPasswordSetup;
  @JsonKey(name: 'last_login_date')
  final DateTime lastLoginDate;
  static const fromJsonFactory = _$BackOfficeUserFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackOfficeUser &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.roles, roles) ||
                const DeepCollectionEquality().equals(other.roles, roles)) &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.isActive, isActive) ||
                const DeepCollectionEquality().equals(
                  other.isActive,
                  isActive,
                )) &&
            (identical(other.isPasswordSetup, isPasswordSetup) ||
                const DeepCollectionEquality().equals(
                  other.isPasswordSetup,
                  isPasswordSetup,
                )) &&
            (identical(other.lastLoginDate, lastLoginDate) ||
                const DeepCollectionEquality().equals(
                  other.lastLoginDate,
                  lastLoginDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(roles) ^
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(isActive) ^
      const DeepCollectionEquality().hash(isPasswordSetup) ^
      const DeepCollectionEquality().hash(lastLoginDate) ^
      runtimeType.hashCode;
}

extension $BackOfficeUserExtension on BackOfficeUser {
  BackOfficeUser copyWith({
    dynamic firstName,
    dynamic lastName,
    dynamic email,
    dynamic phone,
    dynamic countryCode,
    List<enums.BackOfficeUserRoles>? roles,
    String? username,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    bool? isActive,
    bool? isPasswordSetup,
    DateTime? lastLoginDate,
  }) {
    return BackOfficeUser(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      roles: roles ?? this.roles,
      username: username ?? this.username,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      isActive: isActive ?? this.isActive,
      isPasswordSetup: isPasswordSetup ?? this.isPasswordSetup,
      lastLoginDate: lastLoginDate ?? this.lastLoginDate,
    );
  }

  BackOfficeUser copyWithWrapped({
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<dynamic>? email,
    Wrapped<dynamic>? phone,
    Wrapped<dynamic>? countryCode,
    Wrapped<List<enums.BackOfficeUserRoles>>? roles,
    Wrapped<String>? username,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<bool>? isActive,
    Wrapped<bool>? isPasswordSetup,
    Wrapped<DateTime>? lastLoginDate,
  }) {
    return BackOfficeUser(
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      email: (email != null ? email.value : this.email),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      roles: (roles != null ? roles.value : this.roles),
      username: (username != null ? username.value : this.username),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      isActive: (isActive != null ? isActive.value : this.isActive),
      isPasswordSetup: (isPasswordSetup != null
          ? isPasswordSetup.value
          : this.isPasswordSetup),
      lastLoginDate: (lastLoginDate != null
          ? lastLoginDate.value
          : this.lastLoginDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BackOfficeUserListItem {
  const BackOfficeUserListItem({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.username,
    this.firstName,
    this.lastName,
  });

  factory BackOfficeUserListItem.fromJson(Map<String, dynamic> json) =>
      _$BackOfficeUserListItemFromJson(json);

  static const toJsonFactory = _$BackOfficeUserListItemToJson;
  Map<String, dynamic> toJson() => _$BackOfficeUserListItemToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  static const fromJsonFactory = _$BackOfficeUserListItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackOfficeUserListItem &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      runtimeType.hashCode;
}

extension $BackOfficeUserListItemExtension on BackOfficeUserListItem {
  BackOfficeUserListItem copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? username,
    dynamic firstName,
    dynamic lastName,
  }) {
    return BackOfficeUserListItem(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      username: username ?? this.username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
    );
  }

  BackOfficeUserListItem copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? username,
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
  }) {
    return BackOfficeUserListItem(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      username: (username != null ? username.value : this.username),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BackOfficeUserSetupPassword {
  const BackOfficeUserSetupPassword({
    required this.password,
    required this.confirmPassword,
  });

  factory BackOfficeUserSetupPassword.fromJson(Map<String, dynamic> json) =>
      _$BackOfficeUserSetupPasswordFromJson(json);

  static const toJsonFactory = _$BackOfficeUserSetupPasswordToJson;
  Map<String, dynamic> toJson() => _$BackOfficeUserSetupPasswordToJson(this);

  @JsonKey(name: 'password')
  final String password;
  @JsonKey(name: 'confirm_password')
  final String confirmPassword;
  static const fromJsonFactory = _$BackOfficeUserSetupPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackOfficeUserSetupPassword &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )) &&
            (identical(other.confirmPassword, confirmPassword) ||
                const DeepCollectionEquality().equals(
                  other.confirmPassword,
                  confirmPassword,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(confirmPassword) ^
      runtimeType.hashCode;
}

extension $BackOfficeUserSetupPasswordExtension on BackOfficeUserSetupPassword {
  BackOfficeUserSetupPassword copyWith({
    String? password,
    String? confirmPassword,
  }) {
    return BackOfficeUserSetupPassword(
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
    );
  }

  BackOfficeUserSetupPassword copyWithWrapped({
    Wrapped<String>? password,
    Wrapped<String>? confirmPassword,
  }) {
    return BackOfficeUserSetupPassword(
      password: (password != null ? password.value : this.password),
      confirmPassword: (confirmPassword != null
          ? confirmPassword.value
          : this.confirmPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BackOfficeUserSignIn {
  const BackOfficeUserSignIn({required this.username, required this.password});

  factory BackOfficeUserSignIn.fromJson(Map<String, dynamic> json) =>
      _$BackOfficeUserSignInFromJson(json);

  static const toJsonFactory = _$BackOfficeUserSignInToJson;
  Map<String, dynamic> toJson() => _$BackOfficeUserSignInToJson(this);

  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'password')
  final String password;
  static const fromJsonFactory = _$BackOfficeUserSignInFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackOfficeUserSignIn &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(password) ^
      runtimeType.hashCode;
}

extension $BackOfficeUserSignInExtension on BackOfficeUserSignIn {
  BackOfficeUserSignIn copyWith({String? username, String? password}) {
    return BackOfficeUserSignIn(
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  BackOfficeUserSignIn copyWithWrapped({
    Wrapped<String>? username,
    Wrapped<String>? password,
  }) {
    return BackOfficeUserSignIn(
      username: (username != null ? username.value : this.username),
      password: (password != null ? password.value : this.password),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BackOfficeUserSignInResponse {
  const BackOfficeUserSignInResponse({
    required this.accessToken,
    required this.accessTokenExpires,
    required this.refreshToken,
    required this.refreshTokenExpires,
    required this.userInfo,
  });

  factory BackOfficeUserSignInResponse.fromJson(Map<String, dynamic> json) =>
      _$BackOfficeUserSignInResponseFromJson(json);

  static const toJsonFactory = _$BackOfficeUserSignInResponseToJson;
  Map<String, dynamic> toJson() => _$BackOfficeUserSignInResponseToJson(this);

  @JsonKey(name: 'access_token')
  final String accessToken;
  @JsonKey(name: 'access_token_expires')
  final DateTime accessTokenExpires;
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @JsonKey(name: 'refresh_token_expires')
  final DateTime refreshTokenExpires;
  @JsonKey(name: 'user_info')
  final BackOfficeUser userInfo;
  static const fromJsonFactory = _$BackOfficeUserSignInResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackOfficeUserSignInResponse &&
            (identical(other.accessToken, accessToken) ||
                const DeepCollectionEquality().equals(
                  other.accessToken,
                  accessToken,
                )) &&
            (identical(other.accessTokenExpires, accessTokenExpires) ||
                const DeepCollectionEquality().equals(
                  other.accessTokenExpires,
                  accessTokenExpires,
                )) &&
            (identical(other.refreshToken, refreshToken) ||
                const DeepCollectionEquality().equals(
                  other.refreshToken,
                  refreshToken,
                )) &&
            (identical(other.refreshTokenExpires, refreshTokenExpires) ||
                const DeepCollectionEquality().equals(
                  other.refreshTokenExpires,
                  refreshTokenExpires,
                )) &&
            (identical(other.userInfo, userInfo) ||
                const DeepCollectionEquality().equals(
                  other.userInfo,
                  userInfo,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accessToken) ^
      const DeepCollectionEquality().hash(accessTokenExpires) ^
      const DeepCollectionEquality().hash(refreshToken) ^
      const DeepCollectionEquality().hash(refreshTokenExpires) ^
      const DeepCollectionEquality().hash(userInfo) ^
      runtimeType.hashCode;
}

extension $BackOfficeUserSignInResponseExtension
    on BackOfficeUserSignInResponse {
  BackOfficeUserSignInResponse copyWith({
    String? accessToken,
    DateTime? accessTokenExpires,
    String? refreshToken,
    DateTime? refreshTokenExpires,
    BackOfficeUser? userInfo,
  }) {
    return BackOfficeUserSignInResponse(
      accessToken: accessToken ?? this.accessToken,
      accessTokenExpires: accessTokenExpires ?? this.accessTokenExpires,
      refreshToken: refreshToken ?? this.refreshToken,
      refreshTokenExpires: refreshTokenExpires ?? this.refreshTokenExpires,
      userInfo: userInfo ?? this.userInfo,
    );
  }

  BackOfficeUserSignInResponse copyWithWrapped({
    Wrapped<String>? accessToken,
    Wrapped<DateTime>? accessTokenExpires,
    Wrapped<String>? refreshToken,
    Wrapped<DateTime>? refreshTokenExpires,
    Wrapped<BackOfficeUser>? userInfo,
  }) {
    return BackOfficeUserSignInResponse(
      accessToken: (accessToken != null ? accessToken.value : this.accessToken),
      accessTokenExpires: (accessTokenExpires != null
          ? accessTokenExpires.value
          : this.accessTokenExpires),
      refreshToken: (refreshToken != null
          ? refreshToken.value
          : this.refreshToken),
      refreshTokenExpires: (refreshTokenExpires != null
          ? refreshTokenExpires.value
          : this.refreshTokenExpires),
      userInfo: (userInfo != null ? userInfo.value : this.userInfo),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BackOfficeUserSignUp {
  const BackOfficeUserSignUp({
    required this.username,
    required this.password,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });

  factory BackOfficeUserSignUp.fromJson(Map<String, dynamic> json) =>
      _$BackOfficeUserSignUpFromJson(json);

  static const toJsonFactory = _$BackOfficeUserSignUpToJson;
  Map<String, dynamic> toJson() => _$BackOfficeUserSignUpToJson(this);

  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'password')
  final String password;
  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'email')
  final dynamic email;
  @JsonKey(name: 'phone')
  final dynamic phone;
  static const fromJsonFactory = _$BackOfficeUserSignUpFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BackOfficeUserSignUp &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(phone) ^
      runtimeType.hashCode;
}

extension $BackOfficeUserSignUpExtension on BackOfficeUserSignUp {
  BackOfficeUserSignUp copyWith({
    String? username,
    String? password,
    dynamic firstName,
    dynamic lastName,
    dynamic email,
    dynamic phone,
  }) {
    return BackOfficeUserSignUp(
      username: username ?? this.username,
      password: password ?? this.password,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  BackOfficeUserSignUp copyWithWrapped({
    Wrapped<String>? username,
    Wrapped<String>? password,
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<dynamic>? email,
    Wrapped<dynamic>? phone,
  }) {
    return BackOfficeUserSignUp(
      username: (username != null ? username.value : this.username),
      password: (password != null ? password.value : this.password),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      email: (email != null ? email.value : this.email),
      phone: (phone != null ? phone.value : this.phone),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Banner {
  const Banner({
    required this.name,
    required this.url,
    required this.position,
    required this.startedDate,
    required this.endedDate,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory Banner.fromJson(Map<String, dynamic> json) => _$BannerFromJson(json);

  static const toJsonFactory = _$BannerToJson;
  Map<String, dynamic> toJson() => _$BannerToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'url')
  final String url;
  @JsonKey(
    name: 'position',
    toJson: bannerPositionToJson,
    fromJson: bannerPositionFromJson,
  )
  final enums.BannerPosition position;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(
    name: 'status',
    toJson: bannerStatusToJson,
    fromJson: bannerStatusFromJson,
  )
  final enums.BannerStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$BannerFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Banner &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.url, url) ||
                const DeepCollectionEquality().equals(other.url, url)) &&
            (identical(other.position, position) ||
                const DeepCollectionEquality().equals(
                  other.position,
                  position,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(url) ^
      const DeepCollectionEquality().hash(position) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $BannerExtension on Banner {
  Banner copyWith({
    String? name,
    String? url,
    enums.BannerPosition? position,
    DateTime? startedDate,
    DateTime? endedDate,
    enums.BannerStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return Banner(
      name: name ?? this.name,
      url: url ?? this.url,
      position: position ?? this.position,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  Banner copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? url,
    Wrapped<enums.BannerPosition>? position,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<enums.BannerStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return Banner(
      name: (name != null ? name.value : this.name),
      url: (url != null ? url.value : this.url),
      position: (position != null ? position.value : this.position),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateBannerApiV1BackOfficeBannersPost {
  const BodyCreateBannerApiV1BackOfficeBannersPost({
    required this.bannerData,
    required this.bannerImage,
  });

  factory BodyCreateBannerApiV1BackOfficeBannersPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateBannerApiV1BackOfficeBannersPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateBannerApiV1BackOfficeBannersPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateBannerApiV1BackOfficeBannersPostToJson(this);

  @JsonKey(name: 'banner_data')
  final String bannerData;
  @JsonKey(name: 'banner_image')
  final String bannerImage;
  static const fromJsonFactory =
      _$BodyCreateBannerApiV1BackOfficeBannersPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateBannerApiV1BackOfficeBannersPost &&
            (identical(other.bannerData, bannerData) ||
                const DeepCollectionEquality().equals(
                  other.bannerData,
                  bannerData,
                )) &&
            (identical(other.bannerImage, bannerImage) ||
                const DeepCollectionEquality().equals(
                  other.bannerImage,
                  bannerImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(bannerData) ^
      const DeepCollectionEquality().hash(bannerImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateBannerApiV1BackOfficeBannersPostExtension
    on BodyCreateBannerApiV1BackOfficeBannersPost {
  BodyCreateBannerApiV1BackOfficeBannersPost copyWith({
    String? bannerData,
    String? bannerImage,
  }) {
    return BodyCreateBannerApiV1BackOfficeBannersPost(
      bannerData: bannerData ?? this.bannerData,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  BodyCreateBannerApiV1BackOfficeBannersPost copyWithWrapped({
    Wrapped<String>? bannerData,
    Wrapped<String>? bannerImage,
  }) {
    return BodyCreateBannerApiV1BackOfficeBannersPost(
      bannerData: (bannerData != null ? bannerData.value : this.bannerData),
      bannerImage: (bannerImage != null ? bannerImage.value : this.bannerImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateCampaignApiV1BackOfficeCampaignsPost {
  const BodyCreateCampaignApiV1BackOfficeCampaignsPost({
    required this.campaignData,
    required this.campaignImage,
    this.bannerImage,
  });

  factory BodyCreateCampaignApiV1BackOfficeCampaignsPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateCampaignApiV1BackOfficeCampaignsPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateCampaignApiV1BackOfficeCampaignsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateCampaignApiV1BackOfficeCampaignsPostToJson(this);

  @JsonKey(name: 'campaign_data')
  final String campaignData;
  @JsonKey(name: 'campaign_image')
  final String campaignImage;
  @JsonKey(name: 'banner_image')
  final String? bannerImage;
  static const fromJsonFactory =
      _$BodyCreateCampaignApiV1BackOfficeCampaignsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateCampaignApiV1BackOfficeCampaignsPost &&
            (identical(other.campaignData, campaignData) ||
                const DeepCollectionEquality().equals(
                  other.campaignData,
                  campaignData,
                )) &&
            (identical(other.campaignImage, campaignImage) ||
                const DeepCollectionEquality().equals(
                  other.campaignImage,
                  campaignImage,
                )) &&
            (identical(other.bannerImage, bannerImage) ||
                const DeepCollectionEquality().equals(
                  other.bannerImage,
                  bannerImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(campaignData) ^
      const DeepCollectionEquality().hash(campaignImage) ^
      const DeepCollectionEquality().hash(bannerImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateCampaignApiV1BackOfficeCampaignsPostExtension
    on BodyCreateCampaignApiV1BackOfficeCampaignsPost {
  BodyCreateCampaignApiV1BackOfficeCampaignsPost copyWith({
    String? campaignData,
    String? campaignImage,
    String? bannerImage,
  }) {
    return BodyCreateCampaignApiV1BackOfficeCampaignsPost(
      campaignData: campaignData ?? this.campaignData,
      campaignImage: campaignImage ?? this.campaignImage,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  BodyCreateCampaignApiV1BackOfficeCampaignsPost copyWithWrapped({
    Wrapped<String>? campaignData,
    Wrapped<String>? campaignImage,
    Wrapped<String?>? bannerImage,
  }) {
    return BodyCreateCampaignApiV1BackOfficeCampaignsPost(
      campaignData: (campaignData != null
          ? campaignData.value
          : this.campaignData),
      campaignImage: (campaignImage != null
          ? campaignImage.value
          : this.campaignImage),
      bannerImage: (bannerImage != null ? bannerImage.value : this.bannerImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateChallengeApiV1BackOfficeChallengesPost {
  const BodyCreateChallengeApiV1BackOfficeChallengesPost({
    required this.challengeData,
    required this.challengeImage,
    required this.bannerImage,
  });

  factory BodyCreateChallengeApiV1BackOfficeChallengesPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateChallengeApiV1BackOfficeChallengesPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateChallengeApiV1BackOfficeChallengesPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateChallengeApiV1BackOfficeChallengesPostToJson(this);

  @JsonKey(name: 'challenge_data')
  final String challengeData;
  @JsonKey(name: 'challenge_image')
  final String challengeImage;
  @JsonKey(name: 'banner_image')
  final String bannerImage;
  static const fromJsonFactory =
      _$BodyCreateChallengeApiV1BackOfficeChallengesPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateChallengeApiV1BackOfficeChallengesPost &&
            (identical(other.challengeData, challengeData) ||
                const DeepCollectionEquality().equals(
                  other.challengeData,
                  challengeData,
                )) &&
            (identical(other.challengeImage, challengeImage) ||
                const DeepCollectionEquality().equals(
                  other.challengeImage,
                  challengeImage,
                )) &&
            (identical(other.bannerImage, bannerImage) ||
                const DeepCollectionEquality().equals(
                  other.bannerImage,
                  bannerImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(challengeData) ^
      const DeepCollectionEquality().hash(challengeImage) ^
      const DeepCollectionEquality().hash(bannerImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateChallengeApiV1BackOfficeChallengesPostExtension
    on BodyCreateChallengeApiV1BackOfficeChallengesPost {
  BodyCreateChallengeApiV1BackOfficeChallengesPost copyWith({
    String? challengeData,
    String? challengeImage,
    String? bannerImage,
  }) {
    return BodyCreateChallengeApiV1BackOfficeChallengesPost(
      challengeData: challengeData ?? this.challengeData,
      challengeImage: challengeImage ?? this.challengeImage,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  BodyCreateChallengeApiV1BackOfficeChallengesPost copyWithWrapped({
    Wrapped<String>? challengeData,
    Wrapped<String>? challengeImage,
    Wrapped<String>? bannerImage,
  }) {
    return BodyCreateChallengeApiV1BackOfficeChallengesPost(
      challengeData: (challengeData != null
          ? challengeData.value
          : this.challengeData),
      challengeImage: (challengeImage != null
          ? challengeImage.value
          : this.challengeImage),
      bannerImage: (bannerImage != null ? bannerImage.value : this.bannerImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost {
  const BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost({
    required this.teamData,
    required this.teamImage,
  });

  factory BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostFromJson(
        json,
      );

  static const toJsonFactory =
      _$BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostToJson(
        this,
      );

  @JsonKey(name: 'team_data')
  final String teamData;
  @JsonKey(name: 'team_image')
  final String teamImage;
  static const fromJsonFactory =
      _$BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost &&
            (identical(other.teamData, teamData) ||
                const DeepCollectionEquality().equals(
                  other.teamData,
                  teamData,
                )) &&
            (identical(other.teamImage, teamImage) ||
                const DeepCollectionEquality().equals(
                  other.teamImage,
                  teamImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(teamData) ^
      const DeepCollectionEquality().hash(teamImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostExtension
    on BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost {
  BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
  copyWith({String? teamData, String? teamImage}) {
    return BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost(
      teamData: teamData ?? this.teamData,
      teamImage: teamImage ?? this.teamImage,
    );
  }

  BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
  copyWithWrapped({Wrapped<String>? teamData, Wrapped<String>? teamImage}) {
    return BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost(
      teamData: (teamData != null ? teamData.value : this.teamData),
      teamImage: (teamImage != null ? teamImage.value : this.teamImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost {
  const BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost({
    required this.gashaponItemData,
    this.gashaponItemImage,
  });

  factory BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostToJson(this);

  @JsonKey(name: 'gashapon_item_data')
  final String gashaponItemData;
  @JsonKey(name: 'gashapon_item_image')
  final String? gashaponItemImage;
  static const fromJsonFactory =
      _$BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost &&
            (identical(other.gashaponItemData, gashaponItemData) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItemData,
                  gashaponItemData,
                )) &&
            (identical(other.gashaponItemImage, gashaponItemImage) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItemImage,
                  gashaponItemImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponItemData) ^
      const DeepCollectionEquality().hash(gashaponItemImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostExtension
    on BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost {
  BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost copyWith({
    String? gashaponItemData,
    String? gashaponItemImage,
  }) {
    return BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost(
      gashaponItemData: gashaponItemData ?? this.gashaponItemData,
      gashaponItemImage: gashaponItemImage ?? this.gashaponItemImage,
    );
  }

  BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost copyWithWrapped({
    Wrapped<String>? gashaponItemData,
    Wrapped<String?>? gashaponItemImage,
  }) {
    return BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost(
      gashaponItemData: (gashaponItemData != null
          ? gashaponItemData.value
          : this.gashaponItemData),
      gashaponItemImage: (gashaponItemImage != null
          ? gashaponItemImage.value
          : this.gashaponItemImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost {
  const BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost({
    required this.gashaponMachineData,
    this.gashaponMachineImage,
  });

  factory BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostFromJson(
    json,
  );

  static const toJsonFactory =
      _$BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostToJson(
        this,
      );

  @JsonKey(name: 'gashapon_machine_data')
  final String gashaponMachineData;
  @JsonKey(name: 'gashapon_machine_image')
  final String? gashaponMachineImage;
  static const fromJsonFactory =
      _$BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost &&
            (identical(other.gashaponMachineData, gashaponMachineData) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachineData,
                  gashaponMachineData,
                )) &&
            (identical(other.gashaponMachineImage, gashaponMachineImage) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachineImage,
                  gashaponMachineImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponMachineData) ^
      const DeepCollectionEquality().hash(gashaponMachineImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostExtension
    on BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost {
  BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost copyWith({
    String? gashaponMachineData,
    String? gashaponMachineImage,
  }) {
    return BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost(
      gashaponMachineData: gashaponMachineData ?? this.gashaponMachineData,
      gashaponMachineImage: gashaponMachineImage ?? this.gashaponMachineImage,
    );
  }

  BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost copyWithWrapped({
    Wrapped<String>? gashaponMachineData,
    Wrapped<String?>? gashaponMachineImage,
  }) {
    return BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost(
      gashaponMachineData: (gashaponMachineData != null
          ? gashaponMachineData.value
          : this.gashaponMachineData),
      gashaponMachineImage: (gashaponMachineImage != null
          ? gashaponMachineImage.value
          : this.gashaponMachineImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateIntroductionApiV1BackOfficeIntroductionsPost {
  const BodyCreateIntroductionApiV1BackOfficeIntroductionsPost({
    required this.introductionData,
    required this.introductionFile,
  });

  factory BodyCreateIntroductionApiV1BackOfficeIntroductionsPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateIntroductionApiV1BackOfficeIntroductionsPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateIntroductionApiV1BackOfficeIntroductionsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateIntroductionApiV1BackOfficeIntroductionsPostToJson(this);

  @JsonKey(name: 'introduction_data')
  final String introductionData;
  @JsonKey(name: 'introduction_file')
  final String introductionFile;
  static const fromJsonFactory =
      _$BodyCreateIntroductionApiV1BackOfficeIntroductionsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateIntroductionApiV1BackOfficeIntroductionsPost &&
            (identical(other.introductionData, introductionData) ||
                const DeepCollectionEquality().equals(
                  other.introductionData,
                  introductionData,
                )) &&
            (identical(other.introductionFile, introductionFile) ||
                const DeepCollectionEquality().equals(
                  other.introductionFile,
                  introductionFile,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(introductionData) ^
      const DeepCollectionEquality().hash(introductionFile) ^
      runtimeType.hashCode;
}

extension $BodyCreateIntroductionApiV1BackOfficeIntroductionsPostExtension
    on BodyCreateIntroductionApiV1BackOfficeIntroductionsPost {
  BodyCreateIntroductionApiV1BackOfficeIntroductionsPost copyWith({
    String? introductionData,
    String? introductionFile,
  }) {
    return BodyCreateIntroductionApiV1BackOfficeIntroductionsPost(
      introductionData: introductionData ?? this.introductionData,
      introductionFile: introductionFile ?? this.introductionFile,
    );
  }

  BodyCreateIntroductionApiV1BackOfficeIntroductionsPost copyWithWrapped({
    Wrapped<String>? introductionData,
    Wrapped<String>? introductionFile,
  }) {
    return BodyCreateIntroductionApiV1BackOfficeIntroductionsPost(
      introductionData: (introductionData != null
          ? introductionData.value
          : this.introductionData),
      introductionFile: (introductionFile != null
          ? introductionFile.value
          : this.introductionFile),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateProfileImageApiV1UsersProfileImagePost {
  const BodyCreateProfileImageApiV1UsersProfileImagePost({
    required this.profileImage,
  });

  factory BodyCreateProfileImageApiV1UsersProfileImagePost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateProfileImageApiV1UsersProfileImagePostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateProfileImageApiV1UsersProfileImagePostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateProfileImageApiV1UsersProfileImagePostToJson(this);

  @JsonKey(name: 'profile_image')
  final String profileImage;
  static const fromJsonFactory =
      _$BodyCreateProfileImageApiV1UsersProfileImagePostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateProfileImageApiV1UsersProfileImagePost &&
            (identical(other.profileImage, profileImage) ||
                const DeepCollectionEquality().equals(
                  other.profileImage,
                  profileImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(profileImage) ^ runtimeType.hashCode;
}

extension $BodyCreateProfileImageApiV1UsersProfileImagePostExtension
    on BodyCreateProfileImageApiV1UsersProfileImagePost {
  BodyCreateProfileImageApiV1UsersProfileImagePost copyWith({
    String? profileImage,
  }) {
    return BodyCreateProfileImageApiV1UsersProfileImagePost(
      profileImage: profileImage ?? this.profileImage,
    );
  }

  BodyCreateProfileImageApiV1UsersProfileImagePost copyWithWrapped({
    Wrapped<String>? profileImage,
  }) {
    return BodyCreateProfileImageApiV1UsersProfileImagePost(
      profileImage: (profileImage != null
          ? profileImage.value
          : this.profileImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateQrLocationApiV1BackOfficeQrLocationsPost {
  const BodyCreateQrLocationApiV1BackOfficeQrLocationsPost({
    required this.qrLocationData,
    this.locationImage,
  });

  factory BodyCreateQrLocationApiV1BackOfficeQrLocationsPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateQrLocationApiV1BackOfficeQrLocationsPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateQrLocationApiV1BackOfficeQrLocationsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateQrLocationApiV1BackOfficeQrLocationsPostToJson(this);

  @JsonKey(name: 'qr_location_data')
  final String qrLocationData;
  @JsonKey(name: 'location_image')
  final String? locationImage;
  static const fromJsonFactory =
      _$BodyCreateQrLocationApiV1BackOfficeQrLocationsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateQrLocationApiV1BackOfficeQrLocationsPost &&
            (identical(other.qrLocationData, qrLocationData) ||
                const DeepCollectionEquality().equals(
                  other.qrLocationData,
                  qrLocationData,
                )) &&
            (identical(other.locationImage, locationImage) ||
                const DeepCollectionEquality().equals(
                  other.locationImage,
                  locationImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(qrLocationData) ^
      const DeepCollectionEquality().hash(locationImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateQrLocationApiV1BackOfficeQrLocationsPostExtension
    on BodyCreateQrLocationApiV1BackOfficeQrLocationsPost {
  BodyCreateQrLocationApiV1BackOfficeQrLocationsPost copyWith({
    String? qrLocationData,
    String? locationImage,
  }) {
    return BodyCreateQrLocationApiV1BackOfficeQrLocationsPost(
      qrLocationData: qrLocationData ?? this.qrLocationData,
      locationImage: locationImage ?? this.locationImage,
    );
  }

  BodyCreateQrLocationApiV1BackOfficeQrLocationsPost copyWithWrapped({
    Wrapped<String>? qrLocationData,
    Wrapped<String?>? locationImage,
  }) {
    return BodyCreateQrLocationApiV1BackOfficeQrLocationsPost(
      qrLocationData: (qrLocationData != null
          ? qrLocationData.value
          : this.qrLocationData),
      locationImage: (locationImage != null
          ? locationImage.value
          : this.locationImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateShopApiV1BackOfficeShopsPost {
  const BodyCreateShopApiV1BackOfficeShopsPost({
    required this.shopData,
    this.shopImage,
    this.shopItemCatalog,
  });

  factory BodyCreateShopApiV1BackOfficeShopsPost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyCreateShopApiV1BackOfficeShopsPostFromJson(json);

  static const toJsonFactory = _$BodyCreateShopApiV1BackOfficeShopsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateShopApiV1BackOfficeShopsPostToJson(this);

  @JsonKey(name: 'shop_data')
  final String shopData;
  @JsonKey(name: 'shop_image')
  final String? shopImage;
  @JsonKey(name: 'shop_item_catalog')
  final String? shopItemCatalog;
  static const fromJsonFactory =
      _$BodyCreateShopApiV1BackOfficeShopsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateShopApiV1BackOfficeShopsPost &&
            (identical(other.shopData, shopData) ||
                const DeepCollectionEquality().equals(
                  other.shopData,
                  shopData,
                )) &&
            (identical(other.shopImage, shopImage) ||
                const DeepCollectionEquality().equals(
                  other.shopImage,
                  shopImage,
                )) &&
            (identical(other.shopItemCatalog, shopItemCatalog) ||
                const DeepCollectionEquality().equals(
                  other.shopItemCatalog,
                  shopItemCatalog,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(shopData) ^
      const DeepCollectionEquality().hash(shopImage) ^
      const DeepCollectionEquality().hash(shopItemCatalog) ^
      runtimeType.hashCode;
}

extension $BodyCreateShopApiV1BackOfficeShopsPostExtension
    on BodyCreateShopApiV1BackOfficeShopsPost {
  BodyCreateShopApiV1BackOfficeShopsPost copyWith({
    String? shopData,
    String? shopImage,
    String? shopItemCatalog,
  }) {
    return BodyCreateShopApiV1BackOfficeShopsPost(
      shopData: shopData ?? this.shopData,
      shopImage: shopImage ?? this.shopImage,
      shopItemCatalog: shopItemCatalog ?? this.shopItemCatalog,
    );
  }

  BodyCreateShopApiV1BackOfficeShopsPost copyWithWrapped({
    Wrapped<String>? shopData,
    Wrapped<String?>? shopImage,
    Wrapped<String?>? shopItemCatalog,
  }) {
    return BodyCreateShopApiV1BackOfficeShopsPost(
      shopData: (shopData != null ? shopData.value : this.shopData),
      shopImage: (shopImage != null ? shopImage.value : this.shopImage),
      shopItemCatalog: (shopItemCatalog != null
          ? shopItemCatalog.value
          : this.shopItemCatalog),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost {
  const BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost({
    required this.shopItemData,
    required this.shopItemImage,
  });

  factory BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostFromJson(json);

  static const toJsonFactory =
      _$BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostToJson(this);

  @JsonKey(name: 'shop_item_data')
  final String shopItemData;
  @JsonKey(name: 'shop_item_image')
  final String shopItemImage;
  static const fromJsonFactory =
      _$BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost &&
            (identical(other.shopItemData, shopItemData) ||
                const DeepCollectionEquality().equals(
                  other.shopItemData,
                  shopItemData,
                )) &&
            (identical(other.shopItemImage, shopItemImage) ||
                const DeepCollectionEquality().equals(
                  other.shopItemImage,
                  shopItemImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(shopItemData) ^
      const DeepCollectionEquality().hash(shopItemImage) ^
      runtimeType.hashCode;
}

extension $BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostExtension
    on BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost {
  BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost copyWith({
    String? shopItemData,
    String? shopItemImage,
  }) {
    return BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost(
      shopItemData: shopItemData ?? this.shopItemData,
      shopItemImage: shopItemImage ?? this.shopItemImage,
    );
  }

  BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost copyWithWrapped({
    Wrapped<String>? shopItemData,
    Wrapped<String>? shopItemImage,
  }) {
    return BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost(
      shopItemData: (shopItemData != null
          ? shopItemData.value
          : this.shopItemData),
      shopItemImage: (shopItemImage != null
          ? shopItemImage.value
          : this.shopItemImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut {
  const BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut({
    required this.bannerData,
    this.bannerImage,
  });

  factory BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutFromJson(json);

  static const toJsonFactory =
      _$BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutToJson(this);

  @JsonKey(name: 'banner_data')
  final String bannerData;
  @JsonKey(name: 'banner_image')
  final String? bannerImage;
  static const fromJsonFactory =
      _$BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut &&
            (identical(other.bannerData, bannerData) ||
                const DeepCollectionEquality().equals(
                  other.bannerData,
                  bannerData,
                )) &&
            (identical(other.bannerImage, bannerImage) ||
                const DeepCollectionEquality().equals(
                  other.bannerImage,
                  bannerImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(bannerData) ^
      const DeepCollectionEquality().hash(bannerImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutExtension
    on BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut {
  BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut copyWith({
    String? bannerData,
    String? bannerImage,
  }) {
    return BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut(
      bannerData: bannerData ?? this.bannerData,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut copyWithWrapped({
    Wrapped<String>? bannerData,
    Wrapped<String?>? bannerImage,
  }) {
    return BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut(
      bannerData: (bannerData != null ? bannerData.value : this.bannerData),
      bannerImage: (bannerImage != null ? bannerImage.value : this.bannerImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut {
  const BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut({
    required this.campaignData,
    this.campaignImage,
    this.bannerImage,
  });

  factory BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutFromJson(json);

  static const toJsonFactory =
      _$BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutToJson(this);

  @JsonKey(name: 'campaign_data')
  final String campaignData;
  @JsonKey(name: 'campaign_image')
  final String? campaignImage;
  @JsonKey(name: 'banner_image')
  final String? bannerImage;
  static const fromJsonFactory =
      _$BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut &&
            (identical(other.campaignData, campaignData) ||
                const DeepCollectionEquality().equals(
                  other.campaignData,
                  campaignData,
                )) &&
            (identical(other.campaignImage, campaignImage) ||
                const DeepCollectionEquality().equals(
                  other.campaignImage,
                  campaignImage,
                )) &&
            (identical(other.bannerImage, bannerImage) ||
                const DeepCollectionEquality().equals(
                  other.bannerImage,
                  bannerImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(campaignData) ^
      const DeepCollectionEquality().hash(campaignImage) ^
      const DeepCollectionEquality().hash(bannerImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutExtension
    on BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut {
  BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut copyWith({
    String? campaignData,
    String? campaignImage,
    String? bannerImage,
  }) {
    return BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut(
      campaignData: campaignData ?? this.campaignData,
      campaignImage: campaignImage ?? this.campaignImage,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut copyWithWrapped({
    Wrapped<String>? campaignData,
    Wrapped<String?>? campaignImage,
    Wrapped<String?>? bannerImage,
  }) {
    return BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut(
      campaignData: (campaignData != null
          ? campaignData.value
          : this.campaignData),
      campaignImage: (campaignImage != null
          ? campaignImage.value
          : this.campaignImage),
      bannerImage: (bannerImage != null ? bannerImage.value : this.bannerImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut {
  const BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut({
    required this.challengeData,
    this.challengeImage,
    this.bannerImage,
  });

  factory BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutFromJson(
    json,
  );

  static const toJsonFactory =
      _$BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutToJson(this);

  @JsonKey(name: 'challenge_data')
  final String challengeData;
  @JsonKey(name: 'challenge_image')
  final String? challengeImage;
  @JsonKey(name: 'banner_image')
  final String? bannerImage;
  static const fromJsonFactory =
      _$BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut &&
            (identical(other.challengeData, challengeData) ||
                const DeepCollectionEquality().equals(
                  other.challengeData,
                  challengeData,
                )) &&
            (identical(other.challengeImage, challengeImage) ||
                const DeepCollectionEquality().equals(
                  other.challengeImage,
                  challengeImage,
                )) &&
            (identical(other.bannerImage, bannerImage) ||
                const DeepCollectionEquality().equals(
                  other.bannerImage,
                  bannerImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(challengeData) ^
      const DeepCollectionEquality().hash(challengeImage) ^
      const DeepCollectionEquality().hash(bannerImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutExtension
    on BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut {
  BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut copyWith({
    String? challengeData,
    String? challengeImage,
    String? bannerImage,
  }) {
    return BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut(
      challengeData: challengeData ?? this.challengeData,
      challengeImage: challengeImage ?? this.challengeImage,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut copyWithWrapped({
    Wrapped<String>? challengeData,
    Wrapped<String?>? challengeImage,
    Wrapped<String?>? bannerImage,
  }) {
    return BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut(
      challengeData: (challengeData != null
          ? challengeData.value
          : this.challengeData),
      challengeImage: (challengeImage != null
          ? challengeImage.value
          : this.challengeImage),
      bannerImage: (bannerImage != null ? bannerImage.value : this.bannerImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut {
  const BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut({
    required this.teamData,
    this.teamImage,
  });

  factory BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutFromJson(
        json,
      );

  static const toJsonFactory =
      _$BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutToJson(
        this,
      );

  @JsonKey(name: 'team_data')
  final String teamData;
  @JsonKey(name: 'team_image')
  final String? teamImage;
  static const fromJsonFactory =
      _$BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut &&
            (identical(other.teamData, teamData) ||
                const DeepCollectionEquality().equals(
                  other.teamData,
                  teamData,
                )) &&
            (identical(other.teamImage, teamImage) ||
                const DeepCollectionEquality().equals(
                  other.teamImage,
                  teamImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(teamData) ^
      const DeepCollectionEquality().hash(teamImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutExtension
    on BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut {
  BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
  copyWith({String? teamData, String? teamImage}) {
    return BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut(
      teamData: teamData ?? this.teamData,
      teamImage: teamImage ?? this.teamImage,
    );
  }

  BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
  copyWithWrapped({Wrapped<String>? teamData, Wrapped<String?>? teamImage}) {
    return BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut(
      teamData: (teamData != null ? teamData.value : this.teamData),
      teamImage: (teamImage != null ? teamImage.value : this.teamImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut {
  const BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut({
    required this.gashaponItemData,
    this.gashaponItemImage,
  });

  factory BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutFromJson(
        json,
      );

  static const toJsonFactory =
      _$BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutToJson(
        this,
      );

  @JsonKey(name: 'gashapon_item_data')
  final String gashaponItemData;
  @JsonKey(name: 'gashapon_item_image')
  final String? gashaponItemImage;
  static const fromJsonFactory =
      _$BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut &&
            (identical(other.gashaponItemData, gashaponItemData) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItemData,
                  gashaponItemData,
                )) &&
            (identical(other.gashaponItemImage, gashaponItemImage) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItemImage,
                  gashaponItemImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponItemData) ^
      const DeepCollectionEquality().hash(gashaponItemImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutExtension
    on BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut {
  BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut copyWith({
    String? gashaponItemData,
    String? gashaponItemImage,
  }) {
    return BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut(
      gashaponItemData: gashaponItemData ?? this.gashaponItemData,
      gashaponItemImage: gashaponItemImage ?? this.gashaponItemImage,
    );
  }

  BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut
  copyWithWrapped({
    Wrapped<String>? gashaponItemData,
    Wrapped<String?>? gashaponItemImage,
  }) {
    return BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut(
      gashaponItemData: (gashaponItemData != null
          ? gashaponItemData.value
          : this.gashaponItemData),
      gashaponItemImage: (gashaponItemImage != null
          ? gashaponItemImage.value
          : this.gashaponItemImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut {
  const BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut({
    required this.gashaponMachineData,
    this.gashaponMachineImage,
  });

  factory BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutFromJson(
        json,
      );

  static const toJsonFactory =
      _$BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutToJson(
        this,
      );

  @JsonKey(name: 'gashapon_machine_data')
  final String gashaponMachineData;
  @JsonKey(name: 'gashapon_machine_image')
  final String? gashaponMachineImage;
  static const fromJsonFactory =
      _$BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut &&
            (identical(other.gashaponMachineData, gashaponMachineData) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachineData,
                  gashaponMachineData,
                )) &&
            (identical(other.gashaponMachineImage, gashaponMachineImage) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachineImage,
                  gashaponMachineImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponMachineData) ^
      const DeepCollectionEquality().hash(gashaponMachineImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutExtension
    on BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut {
  BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
  copyWith({String? gashaponMachineData, String? gashaponMachineImage}) {
    return BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut(
      gashaponMachineData: gashaponMachineData ?? this.gashaponMachineData,
      gashaponMachineImage: gashaponMachineImage ?? this.gashaponMachineImage,
    );
  }

  BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
  copyWithWrapped({
    Wrapped<String>? gashaponMachineData,
    Wrapped<String?>? gashaponMachineImage,
  }) {
    return BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut(
      gashaponMachineData: (gashaponMachineData != null
          ? gashaponMachineData.value
          : this.gashaponMachineData),
      gashaponMachineImage: (gashaponMachineImage != null
          ? gashaponMachineImage.value
          : this.gashaponMachineImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut {
  const BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut({
    required this.introductionData,
    this.introductionFile,
  });

  factory BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutFromJson(
        json,
      );

  static const toJsonFactory =
      _$BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutToJson(
        this,
      );

  @JsonKey(name: 'introduction_data')
  final String introductionData;
  @JsonKey(name: 'introduction_file')
  final String? introductionFile;
  static const fromJsonFactory =
      _$BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut &&
            (identical(other.introductionData, introductionData) ||
                const DeepCollectionEquality().equals(
                  other.introductionData,
                  introductionData,
                )) &&
            (identical(other.introductionFile, introductionFile) ||
                const DeepCollectionEquality().equals(
                  other.introductionFile,
                  introductionFile,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(introductionData) ^
      const DeepCollectionEquality().hash(introductionFile) ^
      runtimeType.hashCode;
}

extension $BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutExtension
    on BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut {
  BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut copyWith({
    String? introductionData,
    String? introductionFile,
  }) {
    return BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut(
      introductionData: introductionData ?? this.introductionData,
      introductionFile: introductionFile ?? this.introductionFile,
    );
  }

  BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut
  copyWithWrapped({
    Wrapped<String>? introductionData,
    Wrapped<String?>? introductionFile,
  }) {
    return BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut(
      introductionData: (introductionData != null
          ? introductionData.value
          : this.introductionData),
      introductionFile: (introductionFile != null
          ? introductionFile.value
          : this.introductionFile),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut {
  const BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut({
    required this.qrLocationData,
    this.locationImage,
  });

  factory BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutFromJson(
    json,
  );

  static const toJsonFactory =
      _$BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutToJson(
        this,
      );

  @JsonKey(name: 'qr_location_data')
  final String qrLocationData;
  @JsonKey(name: 'location_image')
  final String? locationImage;
  static const fromJsonFactory =
      _$BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut &&
            (identical(other.qrLocationData, qrLocationData) ||
                const DeepCollectionEquality().equals(
                  other.qrLocationData,
                  qrLocationData,
                )) &&
            (identical(other.locationImage, locationImage) ||
                const DeepCollectionEquality().equals(
                  other.locationImage,
                  locationImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(qrLocationData) ^
      const DeepCollectionEquality().hash(locationImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutExtension
    on BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut {
  BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut copyWith({
    String? qrLocationData,
    String? locationImage,
  }) {
    return BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut(
      qrLocationData: qrLocationData ?? this.qrLocationData,
      locationImage: locationImage ?? this.locationImage,
    );
  }

  BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut
  copyWithWrapped({
    Wrapped<String>? qrLocationData,
    Wrapped<String?>? locationImage,
  }) {
    return BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut(
      qrLocationData: (qrLocationData != null
          ? qrLocationData.value
          : this.qrLocationData),
      locationImage: (locationImage != null
          ? locationImage.value
          : this.locationImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateShopApiV1BackOfficeShopsShopIdPut {
  const BodyUpdateShopApiV1BackOfficeShopsShopIdPut({
    required this.shopData,
    this.shopImage,
    this.shopItemCatalog,
  });

  factory BodyUpdateShopApiV1BackOfficeShopsShopIdPut.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUpdateShopApiV1BackOfficeShopsShopIdPutFromJson(json);

  static const toJsonFactory =
      _$BodyUpdateShopApiV1BackOfficeShopsShopIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateShopApiV1BackOfficeShopsShopIdPutToJson(this);

  @JsonKey(name: 'shop_data')
  final String shopData;
  @JsonKey(name: 'shop_image')
  final String? shopImage;
  @JsonKey(name: 'shop_item_catalog')
  final String? shopItemCatalog;
  static const fromJsonFactory =
      _$BodyUpdateShopApiV1BackOfficeShopsShopIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyUpdateShopApiV1BackOfficeShopsShopIdPut &&
            (identical(other.shopData, shopData) ||
                const DeepCollectionEquality().equals(
                  other.shopData,
                  shopData,
                )) &&
            (identical(other.shopImage, shopImage) ||
                const DeepCollectionEquality().equals(
                  other.shopImage,
                  shopImage,
                )) &&
            (identical(other.shopItemCatalog, shopItemCatalog) ||
                const DeepCollectionEquality().equals(
                  other.shopItemCatalog,
                  shopItemCatalog,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(shopData) ^
      const DeepCollectionEquality().hash(shopImage) ^
      const DeepCollectionEquality().hash(shopItemCatalog) ^
      runtimeType.hashCode;
}

extension $BodyUpdateShopApiV1BackOfficeShopsShopIdPutExtension
    on BodyUpdateShopApiV1BackOfficeShopsShopIdPut {
  BodyUpdateShopApiV1BackOfficeShopsShopIdPut copyWith({
    String? shopData,
    String? shopImage,
    String? shopItemCatalog,
  }) {
    return BodyUpdateShopApiV1BackOfficeShopsShopIdPut(
      shopData: shopData ?? this.shopData,
      shopImage: shopImage ?? this.shopImage,
      shopItemCatalog: shopItemCatalog ?? this.shopItemCatalog,
    );
  }

  BodyUpdateShopApiV1BackOfficeShopsShopIdPut copyWithWrapped({
    Wrapped<String>? shopData,
    Wrapped<String?>? shopImage,
    Wrapped<String?>? shopItemCatalog,
  }) {
    return BodyUpdateShopApiV1BackOfficeShopsShopIdPut(
      shopData: (shopData != null ? shopData.value : this.shopData),
      shopImage: (shopImage != null ? shopImage.value : this.shopImage),
      shopItemCatalog: (shopItemCatalog != null
          ? shopItemCatalog.value
          : this.shopItemCatalog),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut {
  const BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut({
    required this.shopItemData,
    this.shopItemImage,
  });

  factory BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutFromJson(json);

  static const toJsonFactory =
      _$BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutToJson(this);

  @JsonKey(name: 'shop_item_data')
  final String shopItemData;
  @JsonKey(name: 'shop_item_image')
  final String? shopItemImage;
  static const fromJsonFactory =
      _$BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut &&
            (identical(other.shopItemData, shopItemData) ||
                const DeepCollectionEquality().equals(
                  other.shopItemData,
                  shopItemData,
                )) &&
            (identical(other.shopItemImage, shopItemImage) ||
                const DeepCollectionEquality().equals(
                  other.shopItemImage,
                  shopItemImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(shopItemData) ^
      const DeepCollectionEquality().hash(shopItemImage) ^
      runtimeType.hashCode;
}

extension $BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutExtension
    on BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut {
  BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut copyWith({
    String? shopItemData,
    String? shopItemImage,
  }) {
    return BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut(
      shopItemData: shopItemData ?? this.shopItemData,
      shopItemImage: shopItemImage ?? this.shopItemImage,
    );
  }

  BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut copyWithWrapped({
    Wrapped<String>? shopItemData,
    Wrapped<String?>? shopItemImage,
  }) {
    return BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut(
      shopItemData: (shopItemData != null
          ? shopItemData.value
          : this.shopItemData),
      shopItemImage: (shopItemImage != null
          ? shopItemImage.value
          : this.shopItemImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost {
  const BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost({
    required this.popupImage,
  });

  factory BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost.fromJson(
    Map<String, dynamic> json,
  ) => _$BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostFromJson(
    json,
  );

  static const toJsonFactory =
      _$BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostToJson;
  Map<String, dynamic> toJson() =>
      _$BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostToJson(
        this,
      );

  @JsonKey(name: 'popup_image')
  final String popupImage;
  static const fromJsonFactory =
      _$BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other
                is BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost &&
            (identical(other.popupImage, popupImage) ||
                const DeepCollectionEquality().equals(
                  other.popupImage,
                  popupImage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(popupImage) ^ runtimeType.hashCode;
}

extension $BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostExtension
    on BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost {
  BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost copyWith({
    String? popupImage,
  }) {
    return BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost(
      popupImage: popupImage ?? this.popupImage,
    );
  }

  BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost
  copyWithWrapped({Wrapped<String>? popupImage}) {
    return BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost(
      popupImage: (popupImage != null ? popupImage.value : this.popupImage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Campaign {
  const Campaign({
    required this.name,
    required this.description,
    required this.campaignType,
    required this.location,
    required this.registrationStartedDate,
    required this.registrationEndedDate,
    required this.campaignStartedDate,
    required this.campaignEndedDate,
    required this.maximumParticipants,
    required this.completeCondition,
    this.minimumCompletedMissions,
    this.campaignRewards,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) =>
      _$CampaignFromJson(json);

  static const toJsonFactory = _$CampaignToJson;
  Map<String, dynamic> toJson() => _$CampaignToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'campaign_type',
    toJson: campaignCampaignTypeToJson,
    fromJson: campaignCampaignTypeFromJson,
  )
  final enums.CampaignCampaignType campaignType;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'registration_started_date')
  final DateTime registrationStartedDate;
  @JsonKey(name: 'registration_ended_date')
  final DateTime registrationEndedDate;
  @JsonKey(name: 'campaign_started_date')
  final DateTime campaignStartedDate;
  @JsonKey(name: 'campaign_ended_date')
  final DateTime campaignEndedDate;
  @JsonKey(name: 'maximum_participants')
  final int maximumParticipants;
  @JsonKey(
    name: 'complete_condition',
    toJson: campaignCompleteConditionToJson,
    fromJson: campaignCompleteConditionFromJson,
  )
  final enums.CampaignCompleteCondition completeCondition;
  @JsonKey(name: 'minimum_completed_missions')
  final dynamic minimumCompletedMissions;
  @JsonKey(name: 'campaign_rewards', defaultValue: <CampaignReward>[])
  final List<CampaignReward>? campaignRewards;
  @JsonKey(
    name: 'status',
    toJson: campaignStatusToJson,
    fromJson: campaignStatusFromJson,
  )
  final enums.CampaignStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$CampaignFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Campaign &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.campaignType, campaignType) ||
                const DeepCollectionEquality().equals(
                  other.campaignType,
                  campaignType,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(
                  other.registrationStartedDate,
                  registrationStartedDate,
                ) ||
                const DeepCollectionEquality().equals(
                  other.registrationStartedDate,
                  registrationStartedDate,
                )) &&
            (identical(other.registrationEndedDate, registrationEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.registrationEndedDate,
                  registrationEndedDate,
                )) &&
            (identical(other.campaignStartedDate, campaignStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.campaignStartedDate,
                  campaignStartedDate,
                )) &&
            (identical(other.campaignEndedDate, campaignEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.campaignEndedDate,
                  campaignEndedDate,
                )) &&
            (identical(other.maximumParticipants, maximumParticipants) ||
                const DeepCollectionEquality().equals(
                  other.maximumParticipants,
                  maximumParticipants,
                )) &&
            (identical(other.completeCondition, completeCondition) ||
                const DeepCollectionEquality().equals(
                  other.completeCondition,
                  completeCondition,
                )) &&
            (identical(
                  other.minimumCompletedMissions,
                  minimumCompletedMissions,
                ) ||
                const DeepCollectionEquality().equals(
                  other.minimumCompletedMissions,
                  minimumCompletedMissions,
                )) &&
            (identical(other.campaignRewards, campaignRewards) ||
                const DeepCollectionEquality().equals(
                  other.campaignRewards,
                  campaignRewards,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(campaignType) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(registrationStartedDate) ^
      const DeepCollectionEquality().hash(registrationEndedDate) ^
      const DeepCollectionEquality().hash(campaignStartedDate) ^
      const DeepCollectionEquality().hash(campaignEndedDate) ^
      const DeepCollectionEquality().hash(maximumParticipants) ^
      const DeepCollectionEquality().hash(completeCondition) ^
      const DeepCollectionEquality().hash(minimumCompletedMissions) ^
      const DeepCollectionEquality().hash(campaignRewards) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $CampaignExtension on Campaign {
  Campaign copyWith({
    Object? name,
    Object? description,
    enums.CampaignCampaignType? campaignType,
    Location? location,
    DateTime? registrationStartedDate,
    DateTime? registrationEndedDate,
    DateTime? campaignStartedDate,
    DateTime? campaignEndedDate,
    int? maximumParticipants,
    enums.CampaignCompleteCondition? completeCondition,
    dynamic minimumCompletedMissions,
    List<CampaignReward>? campaignRewards,
    enums.CampaignStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return Campaign(
      name: name ?? this.name,
      description: description ?? this.description,
      campaignType: campaignType ?? this.campaignType,
      location: location ?? this.location,
      registrationStartedDate:
          registrationStartedDate ?? this.registrationStartedDate,
      registrationEndedDate:
          registrationEndedDate ?? this.registrationEndedDate,
      campaignStartedDate: campaignStartedDate ?? this.campaignStartedDate,
      campaignEndedDate: campaignEndedDate ?? this.campaignEndedDate,
      maximumParticipants: maximumParticipants ?? this.maximumParticipants,
      completeCondition: completeCondition ?? this.completeCondition,
      minimumCompletedMissions:
          minimumCompletedMissions ?? this.minimumCompletedMissions,
      campaignRewards: campaignRewards ?? this.campaignRewards,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  Campaign copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.CampaignCampaignType>? campaignType,
    Wrapped<Location>? location,
    Wrapped<DateTime>? registrationStartedDate,
    Wrapped<DateTime>? registrationEndedDate,
    Wrapped<DateTime>? campaignStartedDate,
    Wrapped<DateTime>? campaignEndedDate,
    Wrapped<int>? maximumParticipants,
    Wrapped<enums.CampaignCompleteCondition>? completeCondition,
    Wrapped<dynamic>? minimumCompletedMissions,
    Wrapped<List<CampaignReward>?>? campaignRewards,
    Wrapped<enums.CampaignStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return Campaign(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      campaignType: (campaignType != null
          ? campaignType.value
          : this.campaignType),
      location: (location != null ? location.value : this.location),
      registrationStartedDate: (registrationStartedDate != null
          ? registrationStartedDate.value
          : this.registrationStartedDate),
      registrationEndedDate: (registrationEndedDate != null
          ? registrationEndedDate.value
          : this.registrationEndedDate),
      campaignStartedDate: (campaignStartedDate != null
          ? campaignStartedDate.value
          : this.campaignStartedDate),
      campaignEndedDate: (campaignEndedDate != null
          ? campaignEndedDate.value
          : this.campaignEndedDate),
      maximumParticipants: (maximumParticipants != null
          ? maximumParticipants.value
          : this.maximumParticipants),
      completeCondition: (completeCondition != null
          ? completeCondition.value
          : this.completeCondition),
      minimumCompletedMissions: (minimumCompletedMissions != null
          ? minimumCompletedMissions.value
          : this.minimumCompletedMissions),
      campaignRewards: (campaignRewards != null
          ? campaignRewards.value
          : this.campaignRewards),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignMission {
  const CampaignMission({
    required this.name,
    required this.description,
    required this.missionType,
    this.isRequired,
    this.qrLocation,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.campaign,
    required this.order,
  });

  factory CampaignMission.fromJson(Map<String, dynamic> json) =>
      _$CampaignMissionFromJson(json);

  static const toJsonFactory = _$CampaignMissionToJson;
  Map<String, dynamic> toJson() => _$CampaignMissionToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'mission_type',
    toJson: campaignMissionMissionTypeToJson,
    fromJson: campaignMissionMissionTypeFromJson,
  )
  final enums.CampaignMissionMissionType missionType;
  @JsonKey(name: 'is_required', defaultValue: false)
  final bool? isRequired;
  @JsonKey(name: 'qr_location')
  final dynamic qrLocation;
  @JsonKey(
    name: 'status',
    toJson: campaignMissionStatusToJson,
    fromJson: campaignMissionStatusFromJson,
  )
  final enums.CampaignMissionStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'campaign')
  final Campaign campaign;
  @JsonKey(name: 'order')
  final int order;
  static const fromJsonFactory = _$CampaignMissionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignMission &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.missionType, missionType) ||
                const DeepCollectionEquality().equals(
                  other.missionType,
                  missionType,
                )) &&
            (identical(other.isRequired, isRequired) ||
                const DeepCollectionEquality().equals(
                  other.isRequired,
                  isRequired,
                )) &&
            (identical(other.qrLocation, qrLocation) ||
                const DeepCollectionEquality().equals(
                  other.qrLocation,
                  qrLocation,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.campaign, campaign) ||
                const DeepCollectionEquality().equals(
                  other.campaign,
                  campaign,
                )) &&
            (identical(other.order, order) ||
                const DeepCollectionEquality().equals(other.order, order)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(missionType) ^
      const DeepCollectionEquality().hash(isRequired) ^
      const DeepCollectionEquality().hash(qrLocation) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(campaign) ^
      const DeepCollectionEquality().hash(order) ^
      runtimeType.hashCode;
}

extension $CampaignMissionExtension on CampaignMission {
  CampaignMission copyWith({
    Object? name,
    Object? description,
    enums.CampaignMissionMissionType? missionType,
    bool? isRequired,
    dynamic qrLocation,
    enums.CampaignMissionStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    Campaign? campaign,
    int? order,
  }) {
    return CampaignMission(
      name: name ?? this.name,
      description: description ?? this.description,
      missionType: missionType ?? this.missionType,
      isRequired: isRequired ?? this.isRequired,
      qrLocation: qrLocation ?? this.qrLocation,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      campaign: campaign ?? this.campaign,
      order: order ?? this.order,
    );
  }

  CampaignMission copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.CampaignMissionMissionType>? missionType,
    Wrapped<bool?>? isRequired,
    Wrapped<dynamic>? qrLocation,
    Wrapped<enums.CampaignMissionStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<Campaign>? campaign,
    Wrapped<int>? order,
  }) {
    return CampaignMission(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      missionType: (missionType != null ? missionType.value : this.missionType),
      isRequired: (isRequired != null ? isRequired.value : this.isRequired),
      qrLocation: (qrLocation != null ? qrLocation.value : this.qrLocation),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      campaign: (campaign != null ? campaign.value : this.campaign),
      order: (order != null ? order.value : this.order),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignMissionPublicViewWithProgress {
  const CampaignMissionPublicViewWithProgress({
    required this.name,
    required this.description,
    required this.missionType,
    this.isRequired,
    this.qrLocation,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.order,
    this.isCompleted,
    this.completedDate,
    this.answer,
  });

  factory CampaignMissionPublicViewWithProgress.fromJson(
    Map<String, dynamic> json,
  ) => _$CampaignMissionPublicViewWithProgressFromJson(json);

  static const toJsonFactory = _$CampaignMissionPublicViewWithProgressToJson;
  Map<String, dynamic> toJson() =>
      _$CampaignMissionPublicViewWithProgressToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'mission_type',
    toJson: campaignMissionPublicViewWithProgressMissionTypeToJson,
    fromJson: campaignMissionPublicViewWithProgressMissionTypeFromJson,
  )
  final enums.CampaignMissionPublicViewWithProgressMissionType missionType;
  @JsonKey(name: 'is_required', defaultValue: false)
  final bool? isRequired;
  @JsonKey(name: 'qr_location')
  final dynamic qrLocation;
  @JsonKey(
    name: 'status',
    toJson: campaignMissionPublicViewWithProgressStatusToJson,
    fromJson: campaignMissionPublicViewWithProgressStatusFromJson,
  )
  final enums.CampaignMissionPublicViewWithProgressStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'order')
  final int order;
  @JsonKey(name: 'is_completed', defaultValue: false)
  final bool? isCompleted;
  @JsonKey(name: 'completed_date')
  final dynamic completedDate;
  @JsonKey(name: 'answer')
  final dynamic answer;
  static const fromJsonFactory =
      _$CampaignMissionPublicViewWithProgressFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignMissionPublicViewWithProgress &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.missionType, missionType) ||
                const DeepCollectionEquality().equals(
                  other.missionType,
                  missionType,
                )) &&
            (identical(other.isRequired, isRequired) ||
                const DeepCollectionEquality().equals(
                  other.isRequired,
                  isRequired,
                )) &&
            (identical(other.qrLocation, qrLocation) ||
                const DeepCollectionEquality().equals(
                  other.qrLocation,
                  qrLocation,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.order, order) ||
                const DeepCollectionEquality().equals(other.order, order)) &&
            (identical(other.isCompleted, isCompleted) ||
                const DeepCollectionEquality().equals(
                  other.isCompleted,
                  isCompleted,
                )) &&
            (identical(other.completedDate, completedDate) ||
                const DeepCollectionEquality().equals(
                  other.completedDate,
                  completedDate,
                )) &&
            (identical(other.answer, answer) ||
                const DeepCollectionEquality().equals(other.answer, answer)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(missionType) ^
      const DeepCollectionEquality().hash(isRequired) ^
      const DeepCollectionEquality().hash(qrLocation) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(order) ^
      const DeepCollectionEquality().hash(isCompleted) ^
      const DeepCollectionEquality().hash(completedDate) ^
      const DeepCollectionEquality().hash(answer) ^
      runtimeType.hashCode;
}

extension $CampaignMissionPublicViewWithProgressExtension
    on CampaignMissionPublicViewWithProgress {
  CampaignMissionPublicViewWithProgress copyWith({
    Object? name,
    Object? description,
    enums.CampaignMissionPublicViewWithProgressMissionType? missionType,
    bool? isRequired,
    dynamic qrLocation,
    enums.CampaignMissionPublicViewWithProgressStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    int? order,
    bool? isCompleted,
    dynamic completedDate,
    dynamic answer,
  }) {
    return CampaignMissionPublicViewWithProgress(
      name: name ?? this.name,
      description: description ?? this.description,
      missionType: missionType ?? this.missionType,
      isRequired: isRequired ?? this.isRequired,
      qrLocation: qrLocation ?? this.qrLocation,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      order: order ?? this.order,
      isCompleted: isCompleted ?? this.isCompleted,
      completedDate: completedDate ?? this.completedDate,
      answer: answer ?? this.answer,
    );
  }

  CampaignMissionPublicViewWithProgress copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.CampaignMissionPublicViewWithProgressMissionType>?
    missionType,
    Wrapped<bool?>? isRequired,
    Wrapped<dynamic>? qrLocation,
    Wrapped<enums.CampaignMissionPublicViewWithProgressStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<int>? order,
    Wrapped<bool?>? isCompleted,
    Wrapped<dynamic>? completedDate,
    Wrapped<dynamic>? answer,
  }) {
    return CampaignMissionPublicViewWithProgress(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      missionType: (missionType != null ? missionType.value : this.missionType),
      isRequired: (isRequired != null ? isRequired.value : this.isRequired),
      qrLocation: (qrLocation != null ? qrLocation.value : this.qrLocation),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      order: (order != null ? order.value : this.order),
      isCompleted: (isCompleted != null ? isCompleted.value : this.isCompleted),
      completedDate: (completedDate != null
          ? completedDate.value
          : this.completedDate),
      answer: (answer != null ? answer.value : this.answer),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignPublicView {
  const CampaignPublicView({
    required this.name,
    required this.description,
    required this.campaignType,
    required this.location,
    required this.registrationStartedDate,
    required this.registrationEndedDate,
    required this.campaignStartedDate,
    required this.campaignEndedDate,
    required this.maximumParticipants,
    required this.completeCondition,
    this.minimumCompletedMissions,
    this.campaignRewards,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.campaignStatus,
  });

  factory CampaignPublicView.fromJson(Map<String, dynamic> json) =>
      _$CampaignPublicViewFromJson(json);

  static const toJsonFactory = _$CampaignPublicViewToJson;
  Map<String, dynamic> toJson() => _$CampaignPublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'campaign_type',
    toJson: campaignPublicViewCampaignTypeToJson,
    fromJson: campaignPublicViewCampaignTypeFromJson,
  )
  final enums.CampaignPublicViewCampaignType campaignType;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'registration_started_date')
  final DateTime registrationStartedDate;
  @JsonKey(name: 'registration_ended_date')
  final DateTime registrationEndedDate;
  @JsonKey(name: 'campaign_started_date')
  final DateTime campaignStartedDate;
  @JsonKey(name: 'campaign_ended_date')
  final DateTime campaignEndedDate;
  @JsonKey(name: 'maximum_participants')
  final int maximumParticipants;
  @JsonKey(
    name: 'complete_condition',
    toJson: campaignPublicViewCompleteConditionToJson,
    fromJson: campaignPublicViewCompleteConditionFromJson,
  )
  final enums.CampaignPublicViewCompleteCondition completeCondition;
  @JsonKey(name: 'minimum_completed_missions')
  final dynamic minimumCompletedMissions;
  @JsonKey(name: 'campaign_rewards', defaultValue: <CampaignRewardPublicView>[])
  final List<CampaignRewardPublicView>? campaignRewards;
  @JsonKey(
    name: 'status',
    toJson: campaignPublicViewStatusToJson,
    fromJson: campaignPublicViewStatusFromJson,
  )
  final enums.CampaignPublicViewStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'campaign_status')
  final dynamic campaignStatus;
  static const fromJsonFactory = _$CampaignPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.campaignType, campaignType) ||
                const DeepCollectionEquality().equals(
                  other.campaignType,
                  campaignType,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(
                  other.registrationStartedDate,
                  registrationStartedDate,
                ) ||
                const DeepCollectionEquality().equals(
                  other.registrationStartedDate,
                  registrationStartedDate,
                )) &&
            (identical(other.registrationEndedDate, registrationEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.registrationEndedDate,
                  registrationEndedDate,
                )) &&
            (identical(other.campaignStartedDate, campaignStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.campaignStartedDate,
                  campaignStartedDate,
                )) &&
            (identical(other.campaignEndedDate, campaignEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.campaignEndedDate,
                  campaignEndedDate,
                )) &&
            (identical(other.maximumParticipants, maximumParticipants) ||
                const DeepCollectionEquality().equals(
                  other.maximumParticipants,
                  maximumParticipants,
                )) &&
            (identical(other.completeCondition, completeCondition) ||
                const DeepCollectionEquality().equals(
                  other.completeCondition,
                  completeCondition,
                )) &&
            (identical(
                  other.minimumCompletedMissions,
                  minimumCompletedMissions,
                ) ||
                const DeepCollectionEquality().equals(
                  other.minimumCompletedMissions,
                  minimumCompletedMissions,
                )) &&
            (identical(other.campaignRewards, campaignRewards) ||
                const DeepCollectionEquality().equals(
                  other.campaignRewards,
                  campaignRewards,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.campaignStatus, campaignStatus) ||
                const DeepCollectionEquality().equals(
                  other.campaignStatus,
                  campaignStatus,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(campaignType) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(registrationStartedDate) ^
      const DeepCollectionEquality().hash(registrationEndedDate) ^
      const DeepCollectionEquality().hash(campaignStartedDate) ^
      const DeepCollectionEquality().hash(campaignEndedDate) ^
      const DeepCollectionEquality().hash(maximumParticipants) ^
      const DeepCollectionEquality().hash(completeCondition) ^
      const DeepCollectionEquality().hash(minimumCompletedMissions) ^
      const DeepCollectionEquality().hash(campaignRewards) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(campaignStatus) ^
      runtimeType.hashCode;
}

extension $CampaignPublicViewExtension on CampaignPublicView {
  CampaignPublicView copyWith({
    Object? name,
    Object? description,
    enums.CampaignPublicViewCampaignType? campaignType,
    Location? location,
    DateTime? registrationStartedDate,
    DateTime? registrationEndedDate,
    DateTime? campaignStartedDate,
    DateTime? campaignEndedDate,
    int? maximumParticipants,
    enums.CampaignPublicViewCompleteCondition? completeCondition,
    dynamic minimumCompletedMissions,
    List<CampaignRewardPublicView>? campaignRewards,
    enums.CampaignPublicViewStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic campaignStatus,
  }) {
    return CampaignPublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      campaignType: campaignType ?? this.campaignType,
      location: location ?? this.location,
      registrationStartedDate:
          registrationStartedDate ?? this.registrationStartedDate,
      registrationEndedDate:
          registrationEndedDate ?? this.registrationEndedDate,
      campaignStartedDate: campaignStartedDate ?? this.campaignStartedDate,
      campaignEndedDate: campaignEndedDate ?? this.campaignEndedDate,
      maximumParticipants: maximumParticipants ?? this.maximumParticipants,
      completeCondition: completeCondition ?? this.completeCondition,
      minimumCompletedMissions:
          minimumCompletedMissions ?? this.minimumCompletedMissions,
      campaignRewards: campaignRewards ?? this.campaignRewards,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      campaignStatus: campaignStatus ?? this.campaignStatus,
    );
  }

  CampaignPublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.CampaignPublicViewCampaignType>? campaignType,
    Wrapped<Location>? location,
    Wrapped<DateTime>? registrationStartedDate,
    Wrapped<DateTime>? registrationEndedDate,
    Wrapped<DateTime>? campaignStartedDate,
    Wrapped<DateTime>? campaignEndedDate,
    Wrapped<int>? maximumParticipants,
    Wrapped<enums.CampaignPublicViewCompleteCondition>? completeCondition,
    Wrapped<dynamic>? minimumCompletedMissions,
    Wrapped<List<CampaignRewardPublicView>?>? campaignRewards,
    Wrapped<enums.CampaignPublicViewStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? campaignStatus,
  }) {
    return CampaignPublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      campaignType: (campaignType != null
          ? campaignType.value
          : this.campaignType),
      location: (location != null ? location.value : this.location),
      registrationStartedDate: (registrationStartedDate != null
          ? registrationStartedDate.value
          : this.registrationStartedDate),
      registrationEndedDate: (registrationEndedDate != null
          ? registrationEndedDate.value
          : this.registrationEndedDate),
      campaignStartedDate: (campaignStartedDate != null
          ? campaignStartedDate.value
          : this.campaignStartedDate),
      campaignEndedDate: (campaignEndedDate != null
          ? campaignEndedDate.value
          : this.campaignEndedDate),
      maximumParticipants: (maximumParticipants != null
          ? maximumParticipants.value
          : this.maximumParticipants),
      completeCondition: (completeCondition != null
          ? completeCondition.value
          : this.completeCondition),
      minimumCompletedMissions: (minimumCompletedMissions != null
          ? minimumCompletedMissions.value
          : this.minimumCompletedMissions),
      campaignRewards: (campaignRewards != null
          ? campaignRewards.value
          : this.campaignRewards),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      campaignStatus: (campaignStatus != null
          ? campaignStatus.value
          : this.campaignStatus),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignPublicViewWithMeta {
  const CampaignPublicViewWithMeta({
    required this.name,
    required this.description,
    required this.campaignType,
    required this.location,
    required this.registrationStartedDate,
    required this.registrationEndedDate,
    required this.campaignStartedDate,
    required this.campaignEndedDate,
    required this.maximumParticipants,
    required this.completeCondition,
    this.minimumCompletedMissions,
    this.campaignRewards,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.campaignStatus,
    this.startingPrice,
    this.participantsCount,
  });

  factory CampaignPublicViewWithMeta.fromJson(Map<String, dynamic> json) =>
      _$CampaignPublicViewWithMetaFromJson(json);

  static const toJsonFactory = _$CampaignPublicViewWithMetaToJson;
  Map<String, dynamic> toJson() => _$CampaignPublicViewWithMetaToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'campaign_type',
    toJson: campaignPublicViewWithMetaCampaignTypeToJson,
    fromJson: campaignPublicViewWithMetaCampaignTypeFromJson,
  )
  final enums.CampaignPublicViewWithMetaCampaignType campaignType;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'registration_started_date')
  final DateTime registrationStartedDate;
  @JsonKey(name: 'registration_ended_date')
  final DateTime registrationEndedDate;
  @JsonKey(name: 'campaign_started_date')
  final DateTime campaignStartedDate;
  @JsonKey(name: 'campaign_ended_date')
  final DateTime campaignEndedDate;
  @JsonKey(name: 'maximum_participants')
  final int maximumParticipants;
  @JsonKey(
    name: 'complete_condition',
    toJson: campaignPublicViewWithMetaCompleteConditionToJson,
    fromJson: campaignPublicViewWithMetaCompleteConditionFromJson,
  )
  final enums.CampaignPublicViewWithMetaCompleteCondition completeCondition;
  @JsonKey(name: 'minimum_completed_missions')
  final dynamic minimumCompletedMissions;
  @JsonKey(name: 'campaign_rewards', defaultValue: <CampaignRewardPublicView>[])
  final List<CampaignRewardPublicView>? campaignRewards;
  @JsonKey(
    name: 'status',
    toJson: campaignPublicViewWithMetaStatusToJson,
    fromJson: campaignPublicViewWithMetaStatusFromJson,
  )
  final enums.CampaignPublicViewWithMetaStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'campaign_status')
  final dynamic campaignStatus;
  @JsonKey(name: 'starting_price')
  final dynamic startingPrice;
  @JsonKey(name: 'participants_count')
  final dynamic participantsCount;
  static const fromJsonFactory = _$CampaignPublicViewWithMetaFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignPublicViewWithMeta &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.campaignType, campaignType) ||
                const DeepCollectionEquality().equals(
                  other.campaignType,
                  campaignType,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(
                  other.registrationStartedDate,
                  registrationStartedDate,
                ) ||
                const DeepCollectionEquality().equals(
                  other.registrationStartedDate,
                  registrationStartedDate,
                )) &&
            (identical(other.registrationEndedDate, registrationEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.registrationEndedDate,
                  registrationEndedDate,
                )) &&
            (identical(other.campaignStartedDate, campaignStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.campaignStartedDate,
                  campaignStartedDate,
                )) &&
            (identical(other.campaignEndedDate, campaignEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.campaignEndedDate,
                  campaignEndedDate,
                )) &&
            (identical(other.maximumParticipants, maximumParticipants) ||
                const DeepCollectionEquality().equals(
                  other.maximumParticipants,
                  maximumParticipants,
                )) &&
            (identical(other.completeCondition, completeCondition) ||
                const DeepCollectionEquality().equals(
                  other.completeCondition,
                  completeCondition,
                )) &&
            (identical(
                  other.minimumCompletedMissions,
                  minimumCompletedMissions,
                ) ||
                const DeepCollectionEquality().equals(
                  other.minimumCompletedMissions,
                  minimumCompletedMissions,
                )) &&
            (identical(other.campaignRewards, campaignRewards) ||
                const DeepCollectionEquality().equals(
                  other.campaignRewards,
                  campaignRewards,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.campaignStatus, campaignStatus) ||
                const DeepCollectionEquality().equals(
                  other.campaignStatus,
                  campaignStatus,
                )) &&
            (identical(other.startingPrice, startingPrice) ||
                const DeepCollectionEquality().equals(
                  other.startingPrice,
                  startingPrice,
                )) &&
            (identical(other.participantsCount, participantsCount) ||
                const DeepCollectionEquality().equals(
                  other.participantsCount,
                  participantsCount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(campaignType) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(registrationStartedDate) ^
      const DeepCollectionEquality().hash(registrationEndedDate) ^
      const DeepCollectionEquality().hash(campaignStartedDate) ^
      const DeepCollectionEquality().hash(campaignEndedDate) ^
      const DeepCollectionEquality().hash(maximumParticipants) ^
      const DeepCollectionEquality().hash(completeCondition) ^
      const DeepCollectionEquality().hash(minimumCompletedMissions) ^
      const DeepCollectionEquality().hash(campaignRewards) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(campaignStatus) ^
      const DeepCollectionEquality().hash(startingPrice) ^
      const DeepCollectionEquality().hash(participantsCount) ^
      runtimeType.hashCode;
}

extension $CampaignPublicViewWithMetaExtension on CampaignPublicViewWithMeta {
  CampaignPublicViewWithMeta copyWith({
    Object? name,
    Object? description,
    enums.CampaignPublicViewWithMetaCampaignType? campaignType,
    Location? location,
    DateTime? registrationStartedDate,
    DateTime? registrationEndedDate,
    DateTime? campaignStartedDate,
    DateTime? campaignEndedDate,
    int? maximumParticipants,
    enums.CampaignPublicViewWithMetaCompleteCondition? completeCondition,
    dynamic minimumCompletedMissions,
    List<CampaignRewardPublicView>? campaignRewards,
    enums.CampaignPublicViewWithMetaStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic campaignStatus,
    dynamic startingPrice,
    dynamic participantsCount,
  }) {
    return CampaignPublicViewWithMeta(
      name: name ?? this.name,
      description: description ?? this.description,
      campaignType: campaignType ?? this.campaignType,
      location: location ?? this.location,
      registrationStartedDate:
          registrationStartedDate ?? this.registrationStartedDate,
      registrationEndedDate:
          registrationEndedDate ?? this.registrationEndedDate,
      campaignStartedDate: campaignStartedDate ?? this.campaignStartedDate,
      campaignEndedDate: campaignEndedDate ?? this.campaignEndedDate,
      maximumParticipants: maximumParticipants ?? this.maximumParticipants,
      completeCondition: completeCondition ?? this.completeCondition,
      minimumCompletedMissions:
          minimumCompletedMissions ?? this.minimumCompletedMissions,
      campaignRewards: campaignRewards ?? this.campaignRewards,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      campaignStatus: campaignStatus ?? this.campaignStatus,
      startingPrice: startingPrice ?? this.startingPrice,
      participantsCount: participantsCount ?? this.participantsCount,
    );
  }

  CampaignPublicViewWithMeta copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.CampaignPublicViewWithMetaCampaignType>? campaignType,
    Wrapped<Location>? location,
    Wrapped<DateTime>? registrationStartedDate,
    Wrapped<DateTime>? registrationEndedDate,
    Wrapped<DateTime>? campaignStartedDate,
    Wrapped<DateTime>? campaignEndedDate,
    Wrapped<int>? maximumParticipants,
    Wrapped<enums.CampaignPublicViewWithMetaCompleteCondition>?
    completeCondition,
    Wrapped<dynamic>? minimumCompletedMissions,
    Wrapped<List<CampaignRewardPublicView>?>? campaignRewards,
    Wrapped<enums.CampaignPublicViewWithMetaStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? campaignStatus,
    Wrapped<dynamic>? startingPrice,
    Wrapped<dynamic>? participantsCount,
  }) {
    return CampaignPublicViewWithMeta(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      campaignType: (campaignType != null
          ? campaignType.value
          : this.campaignType),
      location: (location != null ? location.value : this.location),
      registrationStartedDate: (registrationStartedDate != null
          ? registrationStartedDate.value
          : this.registrationStartedDate),
      registrationEndedDate: (registrationEndedDate != null
          ? registrationEndedDate.value
          : this.registrationEndedDate),
      campaignStartedDate: (campaignStartedDate != null
          ? campaignStartedDate.value
          : this.campaignStartedDate),
      campaignEndedDate: (campaignEndedDate != null
          ? campaignEndedDate.value
          : this.campaignEndedDate),
      maximumParticipants: (maximumParticipants != null
          ? maximumParticipants.value
          : this.maximumParticipants),
      completeCondition: (completeCondition != null
          ? completeCondition.value
          : this.completeCondition),
      minimumCompletedMissions: (minimumCompletedMissions != null
          ? minimumCompletedMissions.value
          : this.minimumCompletedMissions),
      campaignRewards: (campaignRewards != null
          ? campaignRewards.value
          : this.campaignRewards),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      campaignStatus: (campaignStatus != null
          ? campaignStatus.value
          : this.campaignStatus),
      startingPrice: (startingPrice != null
          ? startingPrice.value
          : this.startingPrice),
      participantsCount: (participantsCount != null
          ? participantsCount.value
          : this.participantsCount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignReward {
  const CampaignReward({
    required this.gashaponMachine,
    required this.gashaponMachineRolls,
  });

  factory CampaignReward.fromJson(Map<String, dynamic> json) =>
      _$CampaignRewardFromJson(json);

  static const toJsonFactory = _$CampaignRewardToJson;
  Map<String, dynamic> toJson() => _$CampaignRewardToJson(this);

  @JsonKey(name: 'gashapon_machine')
  final GashaponMachine gashaponMachine;
  @JsonKey(name: 'gashapon_machine_rolls')
  final int gashaponMachineRolls;
  static const fromJsonFactory = _$CampaignRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignReward &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )) &&
            (identical(other.gashaponMachineRolls, gashaponMachineRolls) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachineRolls,
                  gashaponMachineRolls,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponMachine) ^
      const DeepCollectionEquality().hash(gashaponMachineRolls) ^
      runtimeType.hashCode;
}

extension $CampaignRewardExtension on CampaignReward {
  CampaignReward copyWith({
    GashaponMachine? gashaponMachine,
    int? gashaponMachineRolls,
  }) {
    return CampaignReward(
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
      gashaponMachineRolls: gashaponMachineRolls ?? this.gashaponMachineRolls,
    );
  }

  CampaignReward copyWithWrapped({
    Wrapped<GashaponMachine>? gashaponMachine,
    Wrapped<int>? gashaponMachineRolls,
  }) {
    return CampaignReward(
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
      gashaponMachineRolls: (gashaponMachineRolls != null
          ? gashaponMachineRolls.value
          : this.gashaponMachineRolls),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignRewardPublicView {
  const CampaignRewardPublicView({
    required this.gashaponMachine,
    required this.gashaponMachineRolls,
  });

  factory CampaignRewardPublicView.fromJson(Map<String, dynamic> json) =>
      _$CampaignRewardPublicViewFromJson(json);

  static const toJsonFactory = _$CampaignRewardPublicViewToJson;
  Map<String, dynamic> toJson() => _$CampaignRewardPublicViewToJson(this);

  @JsonKey(name: 'gashapon_machine')
  final GashaponMachinePublicView gashaponMachine;
  @JsonKey(name: 'gashapon_machine_rolls')
  final int gashaponMachineRolls;
  static const fromJsonFactory = _$CampaignRewardPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignRewardPublicView &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )) &&
            (identical(other.gashaponMachineRolls, gashaponMachineRolls) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachineRolls,
                  gashaponMachineRolls,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponMachine) ^
      const DeepCollectionEquality().hash(gashaponMachineRolls) ^
      runtimeType.hashCode;
}

extension $CampaignRewardPublicViewExtension on CampaignRewardPublicView {
  CampaignRewardPublicView copyWith({
    GashaponMachinePublicView? gashaponMachine,
    int? gashaponMachineRolls,
  }) {
    return CampaignRewardPublicView(
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
      gashaponMachineRolls: gashaponMachineRolls ?? this.gashaponMachineRolls,
    );
  }

  CampaignRewardPublicView copyWithWrapped({
    Wrapped<GashaponMachinePublicView>? gashaponMachine,
    Wrapped<int>? gashaponMachineRolls,
  }) {
    return CampaignRewardPublicView(
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
      gashaponMachineRolls: (gashaponMachineRolls != null
          ? gashaponMachineRolls.value
          : this.gashaponMachineRolls),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignTicket {
  const CampaignTicket({
    required this.name,
    required this.description,
    required this.saleStartedDate,
    required this.saleEndedDate,
    required this.salePrice,
    this.pointDiscount,
    this.carbonPointDiscount,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory CampaignTicket.fromJson(Map<String, dynamic> json) =>
      _$CampaignTicketFromJson(json);

  static const toJsonFactory = _$CampaignTicketToJson;
  Map<String, dynamic> toJson() => _$CampaignTicketToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'sale_started_date')
  final DateTime saleStartedDate;
  @JsonKey(name: 'sale_ended_date')
  final DateTime saleEndedDate;
  @JsonKey(name: 'sale_price')
  final int salePrice;
  @JsonKey(name: 'point_discount')
  final CampaignTicketPointDiscount? pointDiscount;
  @JsonKey(name: 'carbon_point_discount')
  final CampaignTicketCarbonPointDiscount? carbonPointDiscount;
  @JsonKey(
    name: 'status',
    toJson: campaignTicketStatusToJson,
    fromJson: campaignTicketStatusFromJson,
  )
  final enums.CampaignTicketStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$CampaignTicketFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignTicket &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.saleStartedDate, saleStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.saleStartedDate,
                  saleStartedDate,
                )) &&
            (identical(other.saleEndedDate, saleEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.saleEndedDate,
                  saleEndedDate,
                )) &&
            (identical(other.salePrice, salePrice) ||
                const DeepCollectionEquality().equals(
                  other.salePrice,
                  salePrice,
                )) &&
            (identical(other.pointDiscount, pointDiscount) ||
                const DeepCollectionEquality().equals(
                  other.pointDiscount,
                  pointDiscount,
                )) &&
            (identical(other.carbonPointDiscount, carbonPointDiscount) ||
                const DeepCollectionEquality().equals(
                  other.carbonPointDiscount,
                  carbonPointDiscount,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(saleStartedDate) ^
      const DeepCollectionEquality().hash(saleEndedDate) ^
      const DeepCollectionEquality().hash(salePrice) ^
      const DeepCollectionEquality().hash(pointDiscount) ^
      const DeepCollectionEquality().hash(carbonPointDiscount) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $CampaignTicketExtension on CampaignTicket {
  CampaignTicket copyWith({
    Object? name,
    Object? description,
    DateTime? saleStartedDate,
    DateTime? saleEndedDate,
    int? salePrice,
    CampaignTicketPointDiscount? pointDiscount,
    CampaignTicketCarbonPointDiscount? carbonPointDiscount,
    enums.CampaignTicketStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return CampaignTicket(
      name: name ?? this.name,
      description: description ?? this.description,
      saleStartedDate: saleStartedDate ?? this.saleStartedDate,
      saleEndedDate: saleEndedDate ?? this.saleEndedDate,
      salePrice: salePrice ?? this.salePrice,
      pointDiscount: pointDiscount ?? this.pointDiscount,
      carbonPointDiscount: carbonPointDiscount ?? this.carbonPointDiscount,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  CampaignTicket copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<DateTime>? saleStartedDate,
    Wrapped<DateTime>? saleEndedDate,
    Wrapped<int>? salePrice,
    Wrapped<CampaignTicketPointDiscount?>? pointDiscount,
    Wrapped<CampaignTicketCarbonPointDiscount?>? carbonPointDiscount,
    Wrapped<enums.CampaignTicketStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return CampaignTicket(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      saleStartedDate: (saleStartedDate != null
          ? saleStartedDate.value
          : this.saleStartedDate),
      saleEndedDate: (saleEndedDate != null
          ? saleEndedDate.value
          : this.saleEndedDate),
      salePrice: (salePrice != null ? salePrice.value : this.salePrice),
      pointDiscount: (pointDiscount != null
          ? pointDiscount.value
          : this.pointDiscount),
      carbonPointDiscount: (carbonPointDiscount != null
          ? carbonPointDiscount.value
          : this.carbonPointDiscount),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignTicketCarbonPointDiscount {
  const CampaignTicketCarbonPointDiscount({
    this.enabled,
    this.requiredCarbonPoint,
    this.discountAmount,
  });

  factory CampaignTicketCarbonPointDiscount.fromJson(
    Map<String, dynamic> json,
  ) => _$CampaignTicketCarbonPointDiscountFromJson(json);

  static const toJsonFactory = _$CampaignTicketCarbonPointDiscountToJson;
  Map<String, dynamic> toJson() =>
      _$CampaignTicketCarbonPointDiscountToJson(this);

  @JsonKey(name: 'enabled', defaultValue: false)
  final bool? enabled;
  @JsonKey(name: 'required_carbon_point')
  final double? requiredCarbonPoint;
  @JsonKey(name: 'discount_amount')
  final int? discountAmount;
  static const fromJsonFactory = _$CampaignTicketCarbonPointDiscountFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignTicketCarbonPointDiscount &&
            (identical(other.enabled, enabled) ||
                const DeepCollectionEquality().equals(
                  other.enabled,
                  enabled,
                )) &&
            (identical(other.requiredCarbonPoint, requiredCarbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.requiredCarbonPoint,
                  requiredCarbonPoint,
                )) &&
            (identical(other.discountAmount, discountAmount) ||
                const DeepCollectionEquality().equals(
                  other.discountAmount,
                  discountAmount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(requiredCarbonPoint) ^
      const DeepCollectionEquality().hash(discountAmount) ^
      runtimeType.hashCode;
}

extension $CampaignTicketCarbonPointDiscountExtension
    on CampaignTicketCarbonPointDiscount {
  CampaignTicketCarbonPointDiscount copyWith({
    bool? enabled,
    double? requiredCarbonPoint,
    int? discountAmount,
  }) {
    return CampaignTicketCarbonPointDiscount(
      enabled: enabled ?? this.enabled,
      requiredCarbonPoint: requiredCarbonPoint ?? this.requiredCarbonPoint,
      discountAmount: discountAmount ?? this.discountAmount,
    );
  }

  CampaignTicketCarbonPointDiscount copyWithWrapped({
    Wrapped<bool?>? enabled,
    Wrapped<double?>? requiredCarbonPoint,
    Wrapped<int?>? discountAmount,
  }) {
    return CampaignTicketCarbonPointDiscount(
      enabled: (enabled != null ? enabled.value : this.enabled),
      requiredCarbonPoint: (requiredCarbonPoint != null
          ? requiredCarbonPoint.value
          : this.requiredCarbonPoint),
      discountAmount: (discountAmount != null
          ? discountAmount.value
          : this.discountAmount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignTicketPointDiscount {
  const CampaignTicketPointDiscount({
    this.enabled,
    this.requiredPoint,
    this.discountAmount,
  });

  factory CampaignTicketPointDiscount.fromJson(Map<String, dynamic> json) =>
      _$CampaignTicketPointDiscountFromJson(json);

  static const toJsonFactory = _$CampaignTicketPointDiscountToJson;
  Map<String, dynamic> toJson() => _$CampaignTicketPointDiscountToJson(this);

  @JsonKey(name: 'enabled', defaultValue: false)
  final bool? enabled;
  @JsonKey(name: 'required_point')
  final int? requiredPoint;
  @JsonKey(name: 'discount_amount')
  final int? discountAmount;
  static const fromJsonFactory = _$CampaignTicketPointDiscountFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignTicketPointDiscount &&
            (identical(other.enabled, enabled) ||
                const DeepCollectionEquality().equals(
                  other.enabled,
                  enabled,
                )) &&
            (identical(other.requiredPoint, requiredPoint) ||
                const DeepCollectionEquality().equals(
                  other.requiredPoint,
                  requiredPoint,
                )) &&
            (identical(other.discountAmount, discountAmount) ||
                const DeepCollectionEquality().equals(
                  other.discountAmount,
                  discountAmount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(enabled) ^
      const DeepCollectionEquality().hash(requiredPoint) ^
      const DeepCollectionEquality().hash(discountAmount) ^
      runtimeType.hashCode;
}

extension $CampaignTicketPointDiscountExtension on CampaignTicketPointDiscount {
  CampaignTicketPointDiscount copyWith({
    bool? enabled,
    int? requiredPoint,
    int? discountAmount,
  }) {
    return CampaignTicketPointDiscount(
      enabled: enabled ?? this.enabled,
      requiredPoint: requiredPoint ?? this.requiredPoint,
      discountAmount: discountAmount ?? this.discountAmount,
    );
  }

  CampaignTicketPointDiscount copyWithWrapped({
    Wrapped<bool?>? enabled,
    Wrapped<int?>? requiredPoint,
    Wrapped<int?>? discountAmount,
  }) {
    return CampaignTicketPointDiscount(
      enabled: (enabled != null ? enabled.value : this.enabled),
      requiredPoint: (requiredPoint != null
          ? requiredPoint.value
          : this.requiredPoint),
      discountAmount: (discountAmount != null
          ? discountAmount.value
          : this.discountAmount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignTicketPublicView {
  const CampaignTicketPublicView({
    required this.name,
    required this.description,
    required this.saleStartedDate,
    required this.saleEndedDate,
    required this.salePrice,
    this.pointDiscount,
    this.carbonPointDiscount,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory CampaignTicketPublicView.fromJson(Map<String, dynamic> json) =>
      _$CampaignTicketPublicViewFromJson(json);

  static const toJsonFactory = _$CampaignTicketPublicViewToJson;
  Map<String, dynamic> toJson() => _$CampaignTicketPublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'sale_started_date')
  final DateTime saleStartedDate;
  @JsonKey(name: 'sale_ended_date')
  final DateTime saleEndedDate;
  @JsonKey(name: 'sale_price')
  final int salePrice;
  @JsonKey(name: 'point_discount')
  final CampaignTicketPointDiscount? pointDiscount;
  @JsonKey(name: 'carbon_point_discount')
  final CampaignTicketCarbonPointDiscount? carbonPointDiscount;
  @JsonKey(
    name: 'status',
    toJson: campaignTicketPublicViewStatusToJson,
    fromJson: campaignTicketPublicViewStatusFromJson,
  )
  final enums.CampaignTicketPublicViewStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$CampaignTicketPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignTicketPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.saleStartedDate, saleStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.saleStartedDate,
                  saleStartedDate,
                )) &&
            (identical(other.saleEndedDate, saleEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.saleEndedDate,
                  saleEndedDate,
                )) &&
            (identical(other.salePrice, salePrice) ||
                const DeepCollectionEquality().equals(
                  other.salePrice,
                  salePrice,
                )) &&
            (identical(other.pointDiscount, pointDiscount) ||
                const DeepCollectionEquality().equals(
                  other.pointDiscount,
                  pointDiscount,
                )) &&
            (identical(other.carbonPointDiscount, carbonPointDiscount) ||
                const DeepCollectionEquality().equals(
                  other.carbonPointDiscount,
                  carbonPointDiscount,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(saleStartedDate) ^
      const DeepCollectionEquality().hash(saleEndedDate) ^
      const DeepCollectionEquality().hash(salePrice) ^
      const DeepCollectionEquality().hash(pointDiscount) ^
      const DeepCollectionEquality().hash(carbonPointDiscount) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $CampaignTicketPublicViewExtension on CampaignTicketPublicView {
  CampaignTicketPublicView copyWith({
    Object? name,
    Object? description,
    DateTime? saleStartedDate,
    DateTime? saleEndedDate,
    int? salePrice,
    CampaignTicketPointDiscount? pointDiscount,
    CampaignTicketCarbonPointDiscount? carbonPointDiscount,
    enums.CampaignTicketPublicViewStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return CampaignTicketPublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      saleStartedDate: saleStartedDate ?? this.saleStartedDate,
      saleEndedDate: saleEndedDate ?? this.saleEndedDate,
      salePrice: salePrice ?? this.salePrice,
      pointDiscount: pointDiscount ?? this.pointDiscount,
      carbonPointDiscount: carbonPointDiscount ?? this.carbonPointDiscount,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  CampaignTicketPublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<DateTime>? saleStartedDate,
    Wrapped<DateTime>? saleEndedDate,
    Wrapped<int>? salePrice,
    Wrapped<CampaignTicketPointDiscount?>? pointDiscount,
    Wrapped<CampaignTicketCarbonPointDiscount?>? carbonPointDiscount,
    Wrapped<enums.CampaignTicketPublicViewStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return CampaignTicketPublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      saleStartedDate: (saleStartedDate != null
          ? saleStartedDate.value
          : this.saleStartedDate),
      saleEndedDate: (saleEndedDate != null
          ? saleEndedDate.value
          : this.saleEndedDate),
      salePrice: (salePrice != null ? salePrice.value : this.salePrice),
      pointDiscount: (pointDiscount != null
          ? pointDiscount.value
          : this.pointDiscount),
      carbonPointDiscount: (carbonPointDiscount != null
          ? carbonPointDiscount.value
          : this.carbonPointDiscount),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CampaignUserRole {
  const CampaignUserRole({
    required this.roles,
    required this.backOfficeUser,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.campaign,
  });

  factory CampaignUserRole.fromJson(Map<String, dynamic> json) =>
      _$CampaignUserRoleFromJson(json);

  static const toJsonFactory = _$CampaignUserRoleToJson;
  Map<String, dynamic> toJson() => _$CampaignUserRoleToJson(this);

  @JsonKey(
    name: 'roles',
    toJson: campaignUserRoleRolesListToJson,
    fromJson: campaignUserRoleRolesListFromJson,
  )
  final List<enums.CampaignUserRoleRoles> roles;
  @JsonKey(name: 'back_office_user')
  final BackOfficeUser backOfficeUser;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'campaign')
  final Campaign campaign;
  static const fromJsonFactory = _$CampaignUserRoleFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CampaignUserRole &&
            (identical(other.roles, roles) ||
                const DeepCollectionEquality().equals(other.roles, roles)) &&
            (identical(other.backOfficeUser, backOfficeUser) ||
                const DeepCollectionEquality().equals(
                  other.backOfficeUser,
                  backOfficeUser,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.campaign, campaign) ||
                const DeepCollectionEquality().equals(
                  other.campaign,
                  campaign,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(roles) ^
      const DeepCollectionEquality().hash(backOfficeUser) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(campaign) ^
      runtimeType.hashCode;
}

extension $CampaignUserRoleExtension on CampaignUserRole {
  CampaignUserRole copyWith({
    List<enums.CampaignUserRoleRoles>? roles,
    BackOfficeUser? backOfficeUser,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    Campaign? campaign,
  }) {
    return CampaignUserRole(
      roles: roles ?? this.roles,
      backOfficeUser: backOfficeUser ?? this.backOfficeUser,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      campaign: campaign ?? this.campaign,
    );
  }

  CampaignUserRole copyWithWrapped({
    Wrapped<List<enums.CampaignUserRoleRoles>>? roles,
    Wrapped<BackOfficeUser>? backOfficeUser,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<Campaign>? campaign,
  }) {
    return CampaignUserRole(
      roles: (roles != null ? roles.value : this.roles),
      backOfficeUser: (backOfficeUser != null
          ? backOfficeUser.value
          : this.backOfficeUser),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      campaign: (campaign != null ? campaign.value : this.campaign),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Challenge {
  const Challenge({
    required this.name,
    required this.description,
    required this.slug,
    required this.additionalRewardInfo,
    required this.registrationStartedDate,
    required this.registrationEndedDate,
    required this.challengeStartedDate,
    required this.challengeEndedDate,
    required this.status,
    required this.location,
    required this.rewardTiers,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory Challenge.fromJson(Map<String, dynamic> json) =>
      _$ChallengeFromJson(json);

  static const toJsonFactory = _$ChallengeToJson;
  Map<String, dynamic> toJson() => _$ChallengeToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'slug')
  final String slug;
  @JsonKey(name: 'additional_reward_info')
  final Map<String, dynamic> additionalRewardInfo;
  @JsonKey(name: 'registration_started_date')
  final DateTime registrationStartedDate;
  @JsonKey(name: 'registration_ended_date')
  final DateTime registrationEndedDate;
  @JsonKey(name: 'challenge_started_date')
  final DateTime challengeStartedDate;
  @JsonKey(name: 'challenge_ended_date')
  final DateTime challengeEndedDate;
  @JsonKey(
    name: 'status',
    toJson: challengeStatusToJson,
    fromJson: challengeStatusFromJson,
  )
  final enums.ChallengeStatus status;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'reward_tiers', defaultValue: <RewardTier>[])
  final List<RewardTier> rewardTiers;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$ChallengeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Challenge &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.slug, slug) ||
                const DeepCollectionEquality().equals(other.slug, slug)) &&
            (identical(other.additionalRewardInfo, additionalRewardInfo) ||
                const DeepCollectionEquality().equals(
                  other.additionalRewardInfo,
                  additionalRewardInfo,
                )) &&
            (identical(
                  other.registrationStartedDate,
                  registrationStartedDate,
                ) ||
                const DeepCollectionEquality().equals(
                  other.registrationStartedDate,
                  registrationStartedDate,
                )) &&
            (identical(other.registrationEndedDate, registrationEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.registrationEndedDate,
                  registrationEndedDate,
                )) &&
            (identical(other.challengeStartedDate, challengeStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.challengeStartedDate,
                  challengeStartedDate,
                )) &&
            (identical(other.challengeEndedDate, challengeEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.challengeEndedDate,
                  challengeEndedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.rewardTiers, rewardTiers) ||
                const DeepCollectionEquality().equals(
                  other.rewardTiers,
                  rewardTiers,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(slug) ^
      const DeepCollectionEquality().hash(additionalRewardInfo) ^
      const DeepCollectionEquality().hash(registrationStartedDate) ^
      const DeepCollectionEquality().hash(registrationEndedDate) ^
      const DeepCollectionEquality().hash(challengeStartedDate) ^
      const DeepCollectionEquality().hash(challengeEndedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(rewardTiers) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $ChallengeExtension on Challenge {
  Challenge copyWith({
    Object? name,
    Object? description,
    String? slug,
    Map<String, dynamic>? additionalRewardInfo,
    DateTime? registrationStartedDate,
    DateTime? registrationEndedDate,
    DateTime? challengeStartedDate,
    DateTime? challengeEndedDate,
    enums.ChallengeStatus? status,
    Location? location,
    List<RewardTier>? rewardTiers,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return Challenge(
      name: name ?? this.name,
      description: description ?? this.description,
      slug: slug ?? this.slug,
      additionalRewardInfo: additionalRewardInfo ?? this.additionalRewardInfo,
      registrationStartedDate:
          registrationStartedDate ?? this.registrationStartedDate,
      registrationEndedDate:
          registrationEndedDate ?? this.registrationEndedDate,
      challengeStartedDate: challengeStartedDate ?? this.challengeStartedDate,
      challengeEndedDate: challengeEndedDate ?? this.challengeEndedDate,
      status: status ?? this.status,
      location: location ?? this.location,
      rewardTiers: rewardTiers ?? this.rewardTiers,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  Challenge copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<String>? slug,
    Wrapped<Map<String, dynamic>>? additionalRewardInfo,
    Wrapped<DateTime>? registrationStartedDate,
    Wrapped<DateTime>? registrationEndedDate,
    Wrapped<DateTime>? challengeStartedDate,
    Wrapped<DateTime>? challengeEndedDate,
    Wrapped<enums.ChallengeStatus>? status,
    Wrapped<Location>? location,
    Wrapped<List<RewardTier>>? rewardTiers,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return Challenge(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      slug: (slug != null ? slug.value : this.slug),
      additionalRewardInfo: (additionalRewardInfo != null
          ? additionalRewardInfo.value
          : this.additionalRewardInfo),
      registrationStartedDate: (registrationStartedDate != null
          ? registrationStartedDate.value
          : this.registrationStartedDate),
      registrationEndedDate: (registrationEndedDate != null
          ? registrationEndedDate.value
          : this.registrationEndedDate),
      challengeStartedDate: (challengeStartedDate != null
          ? challengeStartedDate.value
          : this.challengeStartedDate),
      challengeEndedDate: (challengeEndedDate != null
          ? challengeEndedDate.value
          : this.challengeEndedDate),
      status: (status != null ? status.value : this.status),
      location: (location != null ? location.value : this.location),
      rewardTiers: (rewardTiers != null ? rewardTiers.value : this.rewardTiers),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChallengePublicView {
  const ChallengePublicView({
    required this.name,
    required this.description,
    required this.slug,
    required this.additionalRewardInfo,
    required this.registrationStartedDate,
    required this.registrationEndedDate,
    required this.challengeStartedDate,
    required this.challengeEndedDate,
    required this.status,
    required this.location,
    required this.rewardTiers,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.challengeStatus,
  });

  factory ChallengePublicView.fromJson(Map<String, dynamic> json) =>
      _$ChallengePublicViewFromJson(json);

  static const toJsonFactory = _$ChallengePublicViewToJson;
  Map<String, dynamic> toJson() => _$ChallengePublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'slug')
  final String slug;
  @JsonKey(name: 'additional_reward_info')
  final Map<String, dynamic> additionalRewardInfo;
  @JsonKey(name: 'registration_started_date')
  final DateTime registrationStartedDate;
  @JsonKey(name: 'registration_ended_date')
  final DateTime registrationEndedDate;
  @JsonKey(name: 'challenge_started_date')
  final DateTime challengeStartedDate;
  @JsonKey(name: 'challenge_ended_date')
  final DateTime challengeEndedDate;
  @JsonKey(
    name: 'status',
    toJson: challengePublicViewStatusToJson,
    fromJson: challengePublicViewStatusFromJson,
  )
  final enums.ChallengePublicViewStatus status;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'reward_tiers', defaultValue: <RewardTier>[])
  final List<RewardTier> rewardTiers;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'challenge_status')
  final dynamic challengeStatus;
  static const fromJsonFactory = _$ChallengePublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChallengePublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.slug, slug) ||
                const DeepCollectionEquality().equals(other.slug, slug)) &&
            (identical(other.additionalRewardInfo, additionalRewardInfo) ||
                const DeepCollectionEquality().equals(
                  other.additionalRewardInfo,
                  additionalRewardInfo,
                )) &&
            (identical(
                  other.registrationStartedDate,
                  registrationStartedDate,
                ) ||
                const DeepCollectionEquality().equals(
                  other.registrationStartedDate,
                  registrationStartedDate,
                )) &&
            (identical(other.registrationEndedDate, registrationEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.registrationEndedDate,
                  registrationEndedDate,
                )) &&
            (identical(other.challengeStartedDate, challengeStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.challengeStartedDate,
                  challengeStartedDate,
                )) &&
            (identical(other.challengeEndedDate, challengeEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.challengeEndedDate,
                  challengeEndedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.rewardTiers, rewardTiers) ||
                const DeepCollectionEquality().equals(
                  other.rewardTiers,
                  rewardTiers,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.challengeStatus, challengeStatus) ||
                const DeepCollectionEquality().equals(
                  other.challengeStatus,
                  challengeStatus,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(slug) ^
      const DeepCollectionEquality().hash(additionalRewardInfo) ^
      const DeepCollectionEquality().hash(registrationStartedDate) ^
      const DeepCollectionEquality().hash(registrationEndedDate) ^
      const DeepCollectionEquality().hash(challengeStartedDate) ^
      const DeepCollectionEquality().hash(challengeEndedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(rewardTiers) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(challengeStatus) ^
      runtimeType.hashCode;
}

extension $ChallengePublicViewExtension on ChallengePublicView {
  ChallengePublicView copyWith({
    Object? name,
    Object? description,
    String? slug,
    Map<String, dynamic>? additionalRewardInfo,
    DateTime? registrationStartedDate,
    DateTime? registrationEndedDate,
    DateTime? challengeStartedDate,
    DateTime? challengeEndedDate,
    enums.ChallengePublicViewStatus? status,
    Location? location,
    List<RewardTier>? rewardTiers,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic challengeStatus,
  }) {
    return ChallengePublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      slug: slug ?? this.slug,
      additionalRewardInfo: additionalRewardInfo ?? this.additionalRewardInfo,
      registrationStartedDate:
          registrationStartedDate ?? this.registrationStartedDate,
      registrationEndedDate:
          registrationEndedDate ?? this.registrationEndedDate,
      challengeStartedDate: challengeStartedDate ?? this.challengeStartedDate,
      challengeEndedDate: challengeEndedDate ?? this.challengeEndedDate,
      status: status ?? this.status,
      location: location ?? this.location,
      rewardTiers: rewardTiers ?? this.rewardTiers,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      challengeStatus: challengeStatus ?? this.challengeStatus,
    );
  }

  ChallengePublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<String>? slug,
    Wrapped<Map<String, dynamic>>? additionalRewardInfo,
    Wrapped<DateTime>? registrationStartedDate,
    Wrapped<DateTime>? registrationEndedDate,
    Wrapped<DateTime>? challengeStartedDate,
    Wrapped<DateTime>? challengeEndedDate,
    Wrapped<enums.ChallengePublicViewStatus>? status,
    Wrapped<Location>? location,
    Wrapped<List<RewardTier>>? rewardTiers,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? challengeStatus,
  }) {
    return ChallengePublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      slug: (slug != null ? slug.value : this.slug),
      additionalRewardInfo: (additionalRewardInfo != null
          ? additionalRewardInfo.value
          : this.additionalRewardInfo),
      registrationStartedDate: (registrationStartedDate != null
          ? registrationStartedDate.value
          : this.registrationStartedDate),
      registrationEndedDate: (registrationEndedDate != null
          ? registrationEndedDate.value
          : this.registrationEndedDate),
      challengeStartedDate: (challengeStartedDate != null
          ? challengeStartedDate.value
          : this.challengeStartedDate),
      challengeEndedDate: (challengeEndedDate != null
          ? challengeEndedDate.value
          : this.challengeEndedDate),
      status: (status != null ? status.value : this.status),
      location: (location != null ? location.value : this.location),
      rewardTiers: (rewardTiers != null ? rewardTiers.value : this.rewardTiers),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      challengeStatus: (challengeStatus != null
          ? challengeStatus.value
          : this.challengeStatus),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChallengeTeam {
  const ChallengeTeam({
    required this.name,
    required this.memberLimit,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.challenge,
    required this.createdBy,
    required this.updatedBy,
  });

  factory ChallengeTeam.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTeamFromJson(json);

  static const toJsonFactory = _$ChallengeTeamToJson;
  Map<String, dynamic> toJson() => _$ChallengeTeamToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'member_limit')
  final int memberLimit;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'challenge')
  final Challenge challenge;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$ChallengeTeamFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChallengeTeam &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.memberLimit, memberLimit) ||
                const DeepCollectionEquality().equals(
                  other.memberLimit,
                  memberLimit,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(
                  other.challenge,
                  challenge,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(memberLimit) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $ChallengeTeamExtension on ChallengeTeam {
  ChallengeTeam copyWith({
    String? name,
    int? memberLimit,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    Challenge? challenge,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return ChallengeTeam(
      name: name ?? this.name,
      memberLimit: memberLimit ?? this.memberLimit,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      challenge: challenge ?? this.challenge,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  ChallengeTeam copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<int>? memberLimit,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<Challenge>? challenge,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return ChallengeTeam(
      name: (name != null ? name.value : this.name),
      memberLimit: (memberLimit != null ? memberLimit.value : this.memberLimit),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      challenge: (challenge != null ? challenge.value : this.challenge),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChallengeTeamMember {
  const ChallengeTeamMember({
    required this.id,
    required this.user,
    required this.team,
    required this.joinedDate,
    this.leftDate,
  });

  factory ChallengeTeamMember.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTeamMemberFromJson(json);

  static const toJsonFactory = _$ChallengeTeamMemberToJson;
  Map<String, dynamic> toJson() => _$ChallengeTeamMemberToJson(this);

  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'user')
  final UserPublicView user;
  @JsonKey(name: 'team')
  final ChallengeTeam team;
  @JsonKey(name: 'joined_date')
  final DateTime joinedDate;
  @JsonKey(name: 'left_date')
  final dynamic leftDate;
  static const fromJsonFactory = _$ChallengeTeamMemberFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChallengeTeamMember &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.team, team) ||
                const DeepCollectionEquality().equals(other.team, team)) &&
            (identical(other.joinedDate, joinedDate) ||
                const DeepCollectionEquality().equals(
                  other.joinedDate,
                  joinedDate,
                )) &&
            (identical(other.leftDate, leftDate) ||
                const DeepCollectionEquality().equals(
                  other.leftDate,
                  leftDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(team) ^
      const DeepCollectionEquality().hash(joinedDate) ^
      const DeepCollectionEquality().hash(leftDate) ^
      runtimeType.hashCode;
}

extension $ChallengeTeamMemberExtension on ChallengeTeamMember {
  ChallengeTeamMember copyWith({
    String? id,
    UserPublicView? user,
    ChallengeTeam? team,
    DateTime? joinedDate,
    dynamic leftDate,
  }) {
    return ChallengeTeamMember(
      id: id ?? this.id,
      user: user ?? this.user,
      team: team ?? this.team,
      joinedDate: joinedDate ?? this.joinedDate,
      leftDate: leftDate ?? this.leftDate,
    );
  }

  ChallengeTeamMember copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<UserPublicView>? user,
    Wrapped<ChallengeTeam>? team,
    Wrapped<DateTime>? joinedDate,
    Wrapped<dynamic>? leftDate,
  }) {
    return ChallengeTeamMember(
      id: (id != null ? id.value : this.id),
      user: (user != null ? user.value : this.user),
      team: (team != null ? team.value : this.team),
      joinedDate: (joinedDate != null ? joinedDate.value : this.joinedDate),
      leftDate: (leftDate != null ? leftDate.value : this.leftDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChallengeTeamProgressPublicView {
  const ChallengeTeamProgressPublicView({
    required this.team,
    this.totalSteps,
    this.totalMembers,
    this.topMembers,
  });

  factory ChallengeTeamProgressPublicView.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTeamProgressPublicViewFromJson(json);

  static const toJsonFactory = _$ChallengeTeamProgressPublicViewToJson;
  Map<String, dynamic> toJson() =>
      _$ChallengeTeamProgressPublicViewToJson(this);

  @JsonKey(name: 'team')
  final TeamPublicView team;
  @JsonKey(name: 'total_steps')
  final dynamic totalSteps;
  @JsonKey(name: 'total_members')
  final dynamic totalMembers;
  @JsonKey(
    name: 'top_members',
    defaultValue: <UserChallengeProgressPublicView>[],
  )
  final List<UserChallengeProgressPublicView>? topMembers;
  static const fromJsonFactory = _$ChallengeTeamProgressPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChallengeTeamProgressPublicView &&
            (identical(other.team, team) ||
                const DeepCollectionEquality().equals(other.team, team)) &&
            (identical(other.totalSteps, totalSteps) ||
                const DeepCollectionEquality().equals(
                  other.totalSteps,
                  totalSteps,
                )) &&
            (identical(other.totalMembers, totalMembers) ||
                const DeepCollectionEquality().equals(
                  other.totalMembers,
                  totalMembers,
                )) &&
            (identical(other.topMembers, topMembers) ||
                const DeepCollectionEquality().equals(
                  other.topMembers,
                  topMembers,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(team) ^
      const DeepCollectionEquality().hash(totalSteps) ^
      const DeepCollectionEquality().hash(totalMembers) ^
      const DeepCollectionEquality().hash(topMembers) ^
      runtimeType.hashCode;
}

extension $ChallengeTeamProgressPublicViewExtension
    on ChallengeTeamProgressPublicView {
  ChallengeTeamProgressPublicView copyWith({
    TeamPublicView? team,
    dynamic totalSteps,
    dynamic totalMembers,
    List<UserChallengeProgressPublicView>? topMembers,
  }) {
    return ChallengeTeamProgressPublicView(
      team: team ?? this.team,
      totalSteps: totalSteps ?? this.totalSteps,
      totalMembers: totalMembers ?? this.totalMembers,
      topMembers: topMembers ?? this.topMembers,
    );
  }

  ChallengeTeamProgressPublicView copyWithWrapped({
    Wrapped<TeamPublicView>? team,
    Wrapped<dynamic>? totalSteps,
    Wrapped<dynamic>? totalMembers,
    Wrapped<List<UserChallengeProgressPublicView>?>? topMembers,
  }) {
    return ChallengeTeamProgressPublicView(
      team: (team != null ? team.value : this.team),
      totalSteps: (totalSteps != null ? totalSteps.value : this.totalSteps),
      totalMembers: (totalMembers != null
          ? totalMembers.value
          : this.totalMembers),
      topMembers: (topMembers != null ? topMembers.value : this.topMembers),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChallengeTeamPublicView {
  const ChallengeTeamPublicView({
    required this.name,
    required this.memberLimit,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory ChallengeTeamPublicView.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTeamPublicViewFromJson(json);

  static const toJsonFactory = _$ChallengeTeamPublicViewToJson;
  Map<String, dynamic> toJson() => _$ChallengeTeamPublicViewToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'member_limit')
  final int memberLimit;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$ChallengeTeamPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChallengeTeamPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.memberLimit, memberLimit) ||
                const DeepCollectionEquality().equals(
                  other.memberLimit,
                  memberLimit,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(memberLimit) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $ChallengeTeamPublicViewExtension on ChallengeTeamPublicView {
  ChallengeTeamPublicView copyWith({
    String? name,
    int? memberLimit,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return ChallengeTeamPublicView(
      name: name ?? this.name,
      memberLimit: memberLimit ?? this.memberLimit,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  ChallengeTeamPublicView copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<int>? memberLimit,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return ChallengeTeamPublicView(
      name: (name != null ? name.value : this.name),
      memberLimit: (memberLimit != null ? memberLimit.value : this.memberLimit),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChallengeWithJoinedTeam {
  const ChallengeWithJoinedTeam({
    required this.name,
    required this.description,
    required this.slug,
    required this.additionalRewardInfo,
    required this.registrationStartedDate,
    required this.registrationEndedDate,
    required this.challengeStartedDate,
    required this.challengeEndedDate,
    required this.status,
    required this.location,
    required this.rewardTiers,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.challengeStatus,
    this.joinedTeam,
    this.joinedDate,
  });

  factory ChallengeWithJoinedTeam.fromJson(Map<String, dynamic> json) =>
      _$ChallengeWithJoinedTeamFromJson(json);

  static const toJsonFactory = _$ChallengeWithJoinedTeamToJson;
  Map<String, dynamic> toJson() => _$ChallengeWithJoinedTeamToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'slug')
  final String slug;
  @JsonKey(name: 'additional_reward_info')
  final Map<String, dynamic> additionalRewardInfo;
  @JsonKey(name: 'registration_started_date')
  final DateTime registrationStartedDate;
  @JsonKey(name: 'registration_ended_date')
  final DateTime registrationEndedDate;
  @JsonKey(name: 'challenge_started_date')
  final DateTime challengeStartedDate;
  @JsonKey(name: 'challenge_ended_date')
  final DateTime challengeEndedDate;
  @JsonKey(
    name: 'status',
    toJson: challengeWithJoinedTeamStatusToJson,
    fromJson: challengeWithJoinedTeamStatusFromJson,
  )
  final enums.ChallengeWithJoinedTeamStatus status;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'reward_tiers', defaultValue: <RewardTier>[])
  final List<RewardTier> rewardTiers;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'challenge_status')
  final dynamic challengeStatus;
  @JsonKey(name: 'joined_team')
  final dynamic joinedTeam;
  @JsonKey(name: 'joined_date')
  final dynamic joinedDate;
  static const fromJsonFactory = _$ChallengeWithJoinedTeamFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChallengeWithJoinedTeam &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.slug, slug) ||
                const DeepCollectionEquality().equals(other.slug, slug)) &&
            (identical(other.additionalRewardInfo, additionalRewardInfo) ||
                const DeepCollectionEquality().equals(
                  other.additionalRewardInfo,
                  additionalRewardInfo,
                )) &&
            (identical(
                  other.registrationStartedDate,
                  registrationStartedDate,
                ) ||
                const DeepCollectionEquality().equals(
                  other.registrationStartedDate,
                  registrationStartedDate,
                )) &&
            (identical(other.registrationEndedDate, registrationEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.registrationEndedDate,
                  registrationEndedDate,
                )) &&
            (identical(other.challengeStartedDate, challengeStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.challengeStartedDate,
                  challengeStartedDate,
                )) &&
            (identical(other.challengeEndedDate, challengeEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.challengeEndedDate,
                  challengeEndedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.rewardTiers, rewardTiers) ||
                const DeepCollectionEquality().equals(
                  other.rewardTiers,
                  rewardTiers,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.challengeStatus, challengeStatus) ||
                const DeepCollectionEquality().equals(
                  other.challengeStatus,
                  challengeStatus,
                )) &&
            (identical(other.joinedTeam, joinedTeam) ||
                const DeepCollectionEquality().equals(
                  other.joinedTeam,
                  joinedTeam,
                )) &&
            (identical(other.joinedDate, joinedDate) ||
                const DeepCollectionEquality().equals(
                  other.joinedDate,
                  joinedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(slug) ^
      const DeepCollectionEquality().hash(additionalRewardInfo) ^
      const DeepCollectionEquality().hash(registrationStartedDate) ^
      const DeepCollectionEquality().hash(registrationEndedDate) ^
      const DeepCollectionEquality().hash(challengeStartedDate) ^
      const DeepCollectionEquality().hash(challengeEndedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(rewardTiers) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(challengeStatus) ^
      const DeepCollectionEquality().hash(joinedTeam) ^
      const DeepCollectionEquality().hash(joinedDate) ^
      runtimeType.hashCode;
}

extension $ChallengeWithJoinedTeamExtension on ChallengeWithJoinedTeam {
  ChallengeWithJoinedTeam copyWith({
    Object? name,
    Object? description,
    String? slug,
    Map<String, dynamic>? additionalRewardInfo,
    DateTime? registrationStartedDate,
    DateTime? registrationEndedDate,
    DateTime? challengeStartedDate,
    DateTime? challengeEndedDate,
    enums.ChallengeWithJoinedTeamStatus? status,
    Location? location,
    List<RewardTier>? rewardTiers,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic challengeStatus,
    dynamic joinedTeam,
    dynamic joinedDate,
  }) {
    return ChallengeWithJoinedTeam(
      name: name ?? this.name,
      description: description ?? this.description,
      slug: slug ?? this.slug,
      additionalRewardInfo: additionalRewardInfo ?? this.additionalRewardInfo,
      registrationStartedDate:
          registrationStartedDate ?? this.registrationStartedDate,
      registrationEndedDate:
          registrationEndedDate ?? this.registrationEndedDate,
      challengeStartedDate: challengeStartedDate ?? this.challengeStartedDate,
      challengeEndedDate: challengeEndedDate ?? this.challengeEndedDate,
      status: status ?? this.status,
      location: location ?? this.location,
      rewardTiers: rewardTiers ?? this.rewardTiers,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      challengeStatus: challengeStatus ?? this.challengeStatus,
      joinedTeam: joinedTeam ?? this.joinedTeam,
      joinedDate: joinedDate ?? this.joinedDate,
    );
  }

  ChallengeWithJoinedTeam copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<String>? slug,
    Wrapped<Map<String, dynamic>>? additionalRewardInfo,
    Wrapped<DateTime>? registrationStartedDate,
    Wrapped<DateTime>? registrationEndedDate,
    Wrapped<DateTime>? challengeStartedDate,
    Wrapped<DateTime>? challengeEndedDate,
    Wrapped<enums.ChallengeWithJoinedTeamStatus>? status,
    Wrapped<Location>? location,
    Wrapped<List<RewardTier>>? rewardTiers,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? challengeStatus,
    Wrapped<dynamic>? joinedTeam,
    Wrapped<dynamic>? joinedDate,
  }) {
    return ChallengeWithJoinedTeam(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      slug: (slug != null ? slug.value : this.slug),
      additionalRewardInfo: (additionalRewardInfo != null
          ? additionalRewardInfo.value
          : this.additionalRewardInfo),
      registrationStartedDate: (registrationStartedDate != null
          ? registrationStartedDate.value
          : this.registrationStartedDate),
      registrationEndedDate: (registrationEndedDate != null
          ? registrationEndedDate.value
          : this.registrationEndedDate),
      challengeStartedDate: (challengeStartedDate != null
          ? challengeStartedDate.value
          : this.challengeStartedDate),
      challengeEndedDate: (challengeEndedDate != null
          ? challengeEndedDate.value
          : this.challengeEndedDate),
      status: (status != null ? status.value : this.status),
      location: (location != null ? location.value : this.location),
      rewardTiers: (rewardTiers != null ? rewardTiers.value : this.rewardTiers),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      challengeStatus: (challengeStatus != null
          ? challengeStatus.value
          : this.challengeStatus),
      joinedTeam: (joinedTeam != null ? joinedTeam.value : this.joinedTeam),
      joinedDate: (joinedDate != null ? joinedDate.value : this.joinedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChangeBackOfficeUserPassword {
  const ChangeBackOfficeUserPassword({
    required this.currentPassword,
    required this.newPassword,
  });

  factory ChangeBackOfficeUserPassword.fromJson(Map<String, dynamic> json) =>
      _$ChangeBackOfficeUserPasswordFromJson(json);

  static const toJsonFactory = _$ChangeBackOfficeUserPasswordToJson;
  Map<String, dynamic> toJson() => _$ChangeBackOfficeUserPasswordToJson(this);

  @JsonKey(name: 'current_password')
  final String currentPassword;
  @JsonKey(name: 'new_password')
  final String newPassword;
  static const fromJsonFactory = _$ChangeBackOfficeUserPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChangeBackOfficeUserPassword &&
            (identical(other.currentPassword, currentPassword) ||
                const DeepCollectionEquality().equals(
                  other.currentPassword,
                  currentPassword,
                )) &&
            (identical(other.newPassword, newPassword) ||
                const DeepCollectionEquality().equals(
                  other.newPassword,
                  newPassword,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(currentPassword) ^
      const DeepCollectionEquality().hash(newPassword) ^
      runtimeType.hashCode;
}

extension $ChangeBackOfficeUserPasswordExtension
    on ChangeBackOfficeUserPassword {
  ChangeBackOfficeUserPassword copyWith({
    String? currentPassword,
    String? newPassword,
  }) {
    return ChangeBackOfficeUserPassword(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
    );
  }

  ChangeBackOfficeUserPassword copyWithWrapped({
    Wrapped<String>? currentPassword,
    Wrapped<String>? newPassword,
  }) {
    return ChangeBackOfficeUserPassword(
      currentPassword: (currentPassword != null
          ? currentPassword.value
          : this.currentPassword),
      newPassword: (newPassword != null ? newPassword.value : this.newPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ChangeUserPassword {
  const ChangeUserPassword({
    required this.currentPassword,
    required this.newPassword,
    required this.confirmNewPassword,
  });

  factory ChangeUserPassword.fromJson(Map<String, dynamic> json) =>
      _$ChangeUserPasswordFromJson(json);

  static const toJsonFactory = _$ChangeUserPasswordToJson;
  Map<String, dynamic> toJson() => _$ChangeUserPasswordToJson(this);

  @JsonKey(name: 'current_password')
  final String currentPassword;
  @JsonKey(name: 'new_password')
  final String newPassword;
  @JsonKey(name: 'confirm_new_password')
  final String confirmNewPassword;
  static const fromJsonFactory = _$ChangeUserPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ChangeUserPassword &&
            (identical(other.currentPassword, currentPassword) ||
                const DeepCollectionEquality().equals(
                  other.currentPassword,
                  currentPassword,
                )) &&
            (identical(other.newPassword, newPassword) ||
                const DeepCollectionEquality().equals(
                  other.newPassword,
                  newPassword,
                )) &&
            (identical(other.confirmNewPassword, confirmNewPassword) ||
                const DeepCollectionEquality().equals(
                  other.confirmNewPassword,
                  confirmNewPassword,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(currentPassword) ^
      const DeepCollectionEquality().hash(newPassword) ^
      const DeepCollectionEquality().hash(confirmNewPassword) ^
      runtimeType.hashCode;
}

extension $ChangeUserPasswordExtension on ChangeUserPassword {
  ChangeUserPassword copyWith({
    String? currentPassword,
    String? newPassword,
    String? confirmNewPassword,
  }) {
    return ChangeUserPassword(
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
      confirmNewPassword: confirmNewPassword ?? this.confirmNewPassword,
    );
  }

  ChangeUserPassword copyWithWrapped({
    Wrapped<String>? currentPassword,
    Wrapped<String>? newPassword,
    Wrapped<String>? confirmNewPassword,
  }) {
    return ChangeUserPassword(
      currentPassword: (currentPassword != null
          ? currentPassword.value
          : this.currentPassword),
      newPassword: (newPassword != null ? newPassword.value : this.newPassword),
      confirmNewPassword: (confirmNewPassword != null
          ? confirmNewPassword.value
          : this.confirmNewPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ClaimedCampaignReward {
  const ClaimedCampaignReward({
    required this.gashaponMachine,
    required this.totalRolls,
    required this.remainingRolls,
    required this.claimedDate,
  });

  factory ClaimedCampaignReward.fromJson(Map<String, dynamic> json) =>
      _$ClaimedCampaignRewardFromJson(json);

  static const toJsonFactory = _$ClaimedCampaignRewardToJson;
  Map<String, dynamic> toJson() => _$ClaimedCampaignRewardToJson(this);

  @JsonKey(name: 'gashapon_machine')
  final GashaponMachinePublicView gashaponMachine;
  @JsonKey(name: 'total_rolls')
  final int totalRolls;
  @JsonKey(name: 'remaining_rolls')
  final int remainingRolls;
  @JsonKey(name: 'claimed_date')
  final DateTime claimedDate;
  static const fromJsonFactory = _$ClaimedCampaignRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ClaimedCampaignReward &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )) &&
            (identical(other.totalRolls, totalRolls) ||
                const DeepCollectionEquality().equals(
                  other.totalRolls,
                  totalRolls,
                )) &&
            (identical(other.remainingRolls, remainingRolls) ||
                const DeepCollectionEquality().equals(
                  other.remainingRolls,
                  remainingRolls,
                )) &&
            (identical(other.claimedDate, claimedDate) ||
                const DeepCollectionEquality().equals(
                  other.claimedDate,
                  claimedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponMachine) ^
      const DeepCollectionEquality().hash(totalRolls) ^
      const DeepCollectionEquality().hash(remainingRolls) ^
      const DeepCollectionEquality().hash(claimedDate) ^
      runtimeType.hashCode;
}

extension $ClaimedCampaignRewardExtension on ClaimedCampaignReward {
  ClaimedCampaignReward copyWith({
    GashaponMachinePublicView? gashaponMachine,
    int? totalRolls,
    int? remainingRolls,
    DateTime? claimedDate,
  }) {
    return ClaimedCampaignReward(
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
      totalRolls: totalRolls ?? this.totalRolls,
      remainingRolls: remainingRolls ?? this.remainingRolls,
      claimedDate: claimedDate ?? this.claimedDate,
    );
  }

  ClaimedCampaignReward copyWithWrapped({
    Wrapped<GashaponMachinePublicView>? gashaponMachine,
    Wrapped<int>? totalRolls,
    Wrapped<int>? remainingRolls,
    Wrapped<DateTime>? claimedDate,
  }) {
    return ClaimedCampaignReward(
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
      totalRolls: (totalRolls != null ? totalRolls.value : this.totalRolls),
      remainingRolls: (remainingRolls != null
          ? remainingRolls.value
          : this.remainingRolls),
      claimedDate: (claimedDate != null ? claimedDate.value : this.claimedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateBackOfficeUserInfo {
  const CreateBackOfficeUserInfo({
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.countryCode,
    required this.roles,
    required this.username,
  });

  factory CreateBackOfficeUserInfo.fromJson(Map<String, dynamic> json) =>
      _$CreateBackOfficeUserInfoFromJson(json);

  static const toJsonFactory = _$CreateBackOfficeUserInfoToJson;
  Map<String, dynamic> toJson() => _$CreateBackOfficeUserInfoToJson(this);

  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'email')
  final dynamic email;
  @JsonKey(name: 'phone')
  final dynamic phone;
  @JsonKey(name: 'country_code')
  final dynamic countryCode;
  @JsonKey(
    name: 'roles',
    toJson: createBackOfficeUserInfoRolesListToJson,
    fromJson: createBackOfficeUserInfoRolesListFromJson,
  )
  final List<enums.CreateBackOfficeUserInfoRoles> roles;
  @JsonKey(name: 'username')
  final String username;
  static const fromJsonFactory = _$CreateBackOfficeUserInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateBackOfficeUserInfo &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.roles, roles) ||
                const DeepCollectionEquality().equals(other.roles, roles)) &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(roles) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $CreateBackOfficeUserInfoExtension on CreateBackOfficeUserInfo {
  CreateBackOfficeUserInfo copyWith({
    dynamic firstName,
    dynamic lastName,
    dynamic email,
    dynamic phone,
    dynamic countryCode,
    List<enums.CreateBackOfficeUserInfoRoles>? roles,
    String? username,
  }) {
    return CreateBackOfficeUserInfo(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      roles: roles ?? this.roles,
      username: username ?? this.username,
    );
  }

  CreateBackOfficeUserInfo copyWithWrapped({
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<dynamic>? email,
    Wrapped<dynamic>? phone,
    Wrapped<dynamic>? countryCode,
    Wrapped<List<enums.CreateBackOfficeUserInfoRoles>>? roles,
    Wrapped<String>? username,
  }) {
    return CreateBackOfficeUserInfo(
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      email: (email != null ? email.value : this.email),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      roles: (roles != null ? roles.value : this.roles),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateGashaponReward {
  const CreateGashaponReward({
    required this.gashaponItem,
    required this.amount,
    required this.stockAmount,
  });

  factory CreateGashaponReward.fromJson(Map<String, dynamic> json) =>
      _$CreateGashaponRewardFromJson(json);

  static const toJsonFactory = _$CreateGashaponRewardToJson;
  Map<String, dynamic> toJson() => _$CreateGashaponRewardToJson(this);

  @JsonKey(name: 'gashapon_item')
  final String gashaponItem;
  @JsonKey(name: 'amount')
  final int amount;
  @JsonKey(name: 'stock_amount')
  final int stockAmount;
  static const fromJsonFactory = _$CreateGashaponRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateGashaponReward &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )) &&
            (identical(other.amount, amount) ||
                const DeepCollectionEquality().equals(other.amount, amount)) &&
            (identical(other.stockAmount, stockAmount) ||
                const DeepCollectionEquality().equals(
                  other.stockAmount,
                  stockAmount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(gashaponItem) ^
      const DeepCollectionEquality().hash(amount) ^
      const DeepCollectionEquality().hash(stockAmount) ^
      runtimeType.hashCode;
}

extension $CreateGashaponRewardExtension on CreateGashaponReward {
  CreateGashaponReward copyWith({
    String? gashaponItem,
    int? amount,
    int? stockAmount,
  }) {
    return CreateGashaponReward(
      gashaponItem: gashaponItem ?? this.gashaponItem,
      amount: amount ?? this.amount,
      stockAmount: stockAmount ?? this.stockAmount,
    );
  }

  CreateGashaponReward copyWithWrapped({
    Wrapped<String>? gashaponItem,
    Wrapped<int>? amount,
    Wrapped<int>? stockAmount,
  }) {
    return CreateGashaponReward(
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
      amount: (amount != null ? amount.value : this.amount),
      stockAmount: (stockAmount != null ? stockAmount.value : this.stockAmount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateOrUpdateCampaignMission {
  const CreateOrUpdateCampaignMission({
    required this.name,
    required this.description,
    required this.missionType,
    this.isRequired,
    this.qrLocation,
    required this.status,
  });

  factory CreateOrUpdateCampaignMission.fromJson(Map<String, dynamic> json) =>
      _$CreateOrUpdateCampaignMissionFromJson(json);

  static const toJsonFactory = _$CreateOrUpdateCampaignMissionToJson;
  Map<String, dynamic> toJson() => _$CreateOrUpdateCampaignMissionToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'mission_type',
    toJson: createOrUpdateCampaignMissionMissionTypeToJson,
    fromJson: createOrUpdateCampaignMissionMissionTypeFromJson,
  )
  final enums.CreateOrUpdateCampaignMissionMissionType missionType;
  @JsonKey(name: 'is_required', defaultValue: false)
  final bool? isRequired;
  @JsonKey(name: 'qr_location')
  final dynamic qrLocation;
  @JsonKey(
    name: 'status',
    toJson: createOrUpdateCampaignMissionStatusToJson,
    fromJson: createOrUpdateCampaignMissionStatusFromJson,
  )
  final enums.CreateOrUpdateCampaignMissionStatus status;
  static const fromJsonFactory = _$CreateOrUpdateCampaignMissionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateOrUpdateCampaignMission &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.missionType, missionType) ||
                const DeepCollectionEquality().equals(
                  other.missionType,
                  missionType,
                )) &&
            (identical(other.isRequired, isRequired) ||
                const DeepCollectionEquality().equals(
                  other.isRequired,
                  isRequired,
                )) &&
            (identical(other.qrLocation, qrLocation) ||
                const DeepCollectionEquality().equals(
                  other.qrLocation,
                  qrLocation,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(missionType) ^
      const DeepCollectionEquality().hash(isRequired) ^
      const DeepCollectionEquality().hash(qrLocation) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $CreateOrUpdateCampaignMissionExtension
    on CreateOrUpdateCampaignMission {
  CreateOrUpdateCampaignMission copyWith({
    Object? name,
    Object? description,
    enums.CreateOrUpdateCampaignMissionMissionType? missionType,
    bool? isRequired,
    dynamic qrLocation,
    enums.CreateOrUpdateCampaignMissionStatus? status,
  }) {
    return CreateOrUpdateCampaignMission(
      name: name ?? this.name,
      description: description ?? this.description,
      missionType: missionType ?? this.missionType,
      isRequired: isRequired ?? this.isRequired,
      qrLocation: qrLocation ?? this.qrLocation,
      status: status ?? this.status,
    );
  }

  CreateOrUpdateCampaignMission copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.CreateOrUpdateCampaignMissionMissionType>? missionType,
    Wrapped<bool?>? isRequired,
    Wrapped<dynamic>? qrLocation,
    Wrapped<enums.CreateOrUpdateCampaignMissionStatus>? status,
  }) {
    return CreateOrUpdateCampaignMission(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      missionType: (missionType != null ? missionType.value : this.missionType),
      isRequired: (isRequired != null ? isRequired.value : this.isRequired),
      qrLocation: (qrLocation != null ? qrLocation.value : this.qrLocation),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateOrUpdateCampaignTicket {
  const CreateOrUpdateCampaignTicket({
    required this.name,
    required this.description,
    required this.saleStartedDate,
    required this.saleEndedDate,
    required this.salePrice,
    this.pointDiscount,
    this.carbonPointDiscount,
    required this.status,
  });

  factory CreateOrUpdateCampaignTicket.fromJson(Map<String, dynamic> json) =>
      _$CreateOrUpdateCampaignTicketFromJson(json);

  static const toJsonFactory = _$CreateOrUpdateCampaignTicketToJson;
  Map<String, dynamic> toJson() => _$CreateOrUpdateCampaignTicketToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'sale_started_date')
  final DateTime saleStartedDate;
  @JsonKey(name: 'sale_ended_date')
  final DateTime saleEndedDate;
  @JsonKey(name: 'sale_price')
  final int salePrice;
  @JsonKey(name: 'point_discount')
  final CampaignTicketPointDiscount? pointDiscount;
  @JsonKey(name: 'carbon_point_discount')
  final CampaignTicketCarbonPointDiscount? carbonPointDiscount;
  @JsonKey(
    name: 'status',
    toJson: createOrUpdateCampaignTicketStatusToJson,
    fromJson: createOrUpdateCampaignTicketStatusFromJson,
  )
  final enums.CreateOrUpdateCampaignTicketStatus status;
  static const fromJsonFactory = _$CreateOrUpdateCampaignTicketFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateOrUpdateCampaignTicket &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.saleStartedDate, saleStartedDate) ||
                const DeepCollectionEquality().equals(
                  other.saleStartedDate,
                  saleStartedDate,
                )) &&
            (identical(other.saleEndedDate, saleEndedDate) ||
                const DeepCollectionEquality().equals(
                  other.saleEndedDate,
                  saleEndedDate,
                )) &&
            (identical(other.salePrice, salePrice) ||
                const DeepCollectionEquality().equals(
                  other.salePrice,
                  salePrice,
                )) &&
            (identical(other.pointDiscount, pointDiscount) ||
                const DeepCollectionEquality().equals(
                  other.pointDiscount,
                  pointDiscount,
                )) &&
            (identical(other.carbonPointDiscount, carbonPointDiscount) ||
                const DeepCollectionEquality().equals(
                  other.carbonPointDiscount,
                  carbonPointDiscount,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(saleStartedDate) ^
      const DeepCollectionEquality().hash(saleEndedDate) ^
      const DeepCollectionEquality().hash(salePrice) ^
      const DeepCollectionEquality().hash(pointDiscount) ^
      const DeepCollectionEquality().hash(carbonPointDiscount) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $CreateOrUpdateCampaignTicketExtension
    on CreateOrUpdateCampaignTicket {
  CreateOrUpdateCampaignTicket copyWith({
    Object? name,
    Object? description,
    DateTime? saleStartedDate,
    DateTime? saleEndedDate,
    int? salePrice,
    CampaignTicketPointDiscount? pointDiscount,
    CampaignTicketCarbonPointDiscount? carbonPointDiscount,
    enums.CreateOrUpdateCampaignTicketStatus? status,
  }) {
    return CreateOrUpdateCampaignTicket(
      name: name ?? this.name,
      description: description ?? this.description,
      saleStartedDate: saleStartedDate ?? this.saleStartedDate,
      saleEndedDate: saleEndedDate ?? this.saleEndedDate,
      salePrice: salePrice ?? this.salePrice,
      pointDiscount: pointDiscount ?? this.pointDiscount,
      carbonPointDiscount: carbonPointDiscount ?? this.carbonPointDiscount,
      status: status ?? this.status,
    );
  }

  CreateOrUpdateCampaignTicket copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<DateTime>? saleStartedDate,
    Wrapped<DateTime>? saleEndedDate,
    Wrapped<int>? salePrice,
    Wrapped<CampaignTicketPointDiscount?>? pointDiscount,
    Wrapped<CampaignTicketCarbonPointDiscount?>? carbonPointDiscount,
    Wrapped<enums.CreateOrUpdateCampaignTicketStatus>? status,
  }) {
    return CreateOrUpdateCampaignTicket(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      saleStartedDate: (saleStartedDate != null
          ? saleStartedDate.value
          : this.saleStartedDate),
      saleEndedDate: (saleEndedDate != null
          ? saleEndedDate.value
          : this.saleEndedDate),
      salePrice: (salePrice != null ? salePrice.value : this.salePrice),
      pointDiscount: (pointDiscount != null
          ? pointDiscount.value
          : this.pointDiscount),
      carbonPointDiscount: (carbonPointDiscount != null
          ? carbonPointDiscount.value
          : this.carbonPointDiscount),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateOrUpdateCampaignUserRole {
  const CreateOrUpdateCampaignUserRole({
    required this.roles,
    required this.backOfficeUser,
  });

  factory CreateOrUpdateCampaignUserRole.fromJson(Map<String, dynamic> json) =>
      _$CreateOrUpdateCampaignUserRoleFromJson(json);

  static const toJsonFactory = _$CreateOrUpdateCampaignUserRoleToJson;
  Map<String, dynamic> toJson() => _$CreateOrUpdateCampaignUserRoleToJson(this);

  @JsonKey(
    name: 'roles',
    toJson: createOrUpdateCampaignUserRoleRolesListToJson,
    fromJson: createOrUpdateCampaignUserRoleRolesListFromJson,
  )
  final List<enums.CreateOrUpdateCampaignUserRoleRoles> roles;
  @JsonKey(name: 'back_office_user')
  final String backOfficeUser;
  static const fromJsonFactory = _$CreateOrUpdateCampaignUserRoleFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateOrUpdateCampaignUserRole &&
            (identical(other.roles, roles) ||
                const DeepCollectionEquality().equals(other.roles, roles)) &&
            (identical(other.backOfficeUser, backOfficeUser) ||
                const DeepCollectionEquality().equals(
                  other.backOfficeUser,
                  backOfficeUser,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(roles) ^
      const DeepCollectionEquality().hash(backOfficeUser) ^
      runtimeType.hashCode;
}

extension $CreateOrUpdateCampaignUserRoleExtension
    on CreateOrUpdateCampaignUserRole {
  CreateOrUpdateCampaignUserRole copyWith({
    List<enums.CreateOrUpdateCampaignUserRoleRoles>? roles,
    String? backOfficeUser,
  }) {
    return CreateOrUpdateCampaignUserRole(
      roles: roles ?? this.roles,
      backOfficeUser: backOfficeUser ?? this.backOfficeUser,
    );
  }

  CreateOrUpdateCampaignUserRole copyWithWrapped({
    Wrapped<List<enums.CreateOrUpdateCampaignUserRoleRoles>>? roles,
    Wrapped<String>? backOfficeUser,
  }) {
    return CreateOrUpdateCampaignUserRole(
      roles: (roles != null ? roles.value : this.roles),
      backOfficeUser: (backOfficeUser != null
          ? backOfficeUser.value
          : this.backOfficeUser),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateOrUpdateHighlight {
  const CreateOrUpdateHighlight({
    required this.name,
    required this.link,
    required this.highlightType,
    required this.status,
    required this.startedDate,
    required this.endedDate,
    this.challenge,
    this.campaign,
  });

  factory CreateOrUpdateHighlight.fromJson(Map<String, dynamic> json) =>
      _$CreateOrUpdateHighlightFromJson(json);

  static const toJsonFactory = _$CreateOrUpdateHighlightToJson;
  Map<String, dynamic> toJson() => _$CreateOrUpdateHighlightToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'link')
  final String link;
  @JsonKey(
    name: 'highlight_type',
    toJson: createOrUpdateHighlightHighlightTypeToJson,
    fromJson: createOrUpdateHighlightHighlightTypeFromJson,
  )
  final enums.CreateOrUpdateHighlightHighlightType highlightType;
  @JsonKey(
    name: 'status',
    toJson: createOrUpdateHighlightStatusToJson,
    fromJson: createOrUpdateHighlightStatusFromJson,
  )
  final enums.CreateOrUpdateHighlightStatus status;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(name: 'challenge')
  final dynamic challenge;
  @JsonKey(name: 'campaign')
  final dynamic campaign;
  static const fromJsonFactory = _$CreateOrUpdateHighlightFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateOrUpdateHighlight &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.link, link) ||
                const DeepCollectionEquality().equals(other.link, link)) &&
            (identical(other.highlightType, highlightType) ||
                const DeepCollectionEquality().equals(
                  other.highlightType,
                  highlightType,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(
                  other.challenge,
                  challenge,
                )) &&
            (identical(other.campaign, campaign) ||
                const DeepCollectionEquality().equals(
                  other.campaign,
                  campaign,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(link) ^
      const DeepCollectionEquality().hash(highlightType) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(campaign) ^
      runtimeType.hashCode;
}

extension $CreateOrUpdateHighlightExtension on CreateOrUpdateHighlight {
  CreateOrUpdateHighlight copyWith({
    String? name,
    String? link,
    enums.CreateOrUpdateHighlightHighlightType? highlightType,
    enums.CreateOrUpdateHighlightStatus? status,
    DateTime? startedDate,
    DateTime? endedDate,
    dynamic challenge,
    dynamic campaign,
  }) {
    return CreateOrUpdateHighlight(
      name: name ?? this.name,
      link: link ?? this.link,
      highlightType: highlightType ?? this.highlightType,
      status: status ?? this.status,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      challenge: challenge ?? this.challenge,
      campaign: campaign ?? this.campaign,
    );
  }

  CreateOrUpdateHighlight copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? link,
    Wrapped<enums.CreateOrUpdateHighlightHighlightType>? highlightType,
    Wrapped<enums.CreateOrUpdateHighlightStatus>? status,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<dynamic>? challenge,
    Wrapped<dynamic>? campaign,
  }) {
    return CreateOrUpdateHighlight(
      name: (name != null ? name.value : this.name),
      link: (link != null ? link.value : this.link),
      highlightType: (highlightType != null
          ? highlightType.value
          : this.highlightType),
      status: (status != null ? status.value : this.status),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      challenge: (challenge != null ? challenge.value : this.challenge),
      campaign: (campaign != null ? campaign.value : this.campaign),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateOrUpdateTag {
  const CreateOrUpdateTag({
    required this.name,
    required this.tagType,
    required this.status,
  });

  factory CreateOrUpdateTag.fromJson(Map<String, dynamic> json) =>
      _$CreateOrUpdateTagFromJson(json);

  static const toJsonFactory = _$CreateOrUpdateTagToJson;
  Map<String, dynamic> toJson() => _$CreateOrUpdateTagToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(
    name: 'tag_type',
    toJson: createOrUpdateTagTagTypeToJson,
    fromJson: createOrUpdateTagTagTypeFromJson,
  )
  final enums.CreateOrUpdateTagTagType tagType;
  @JsonKey(
    name: 'status',
    toJson: createOrUpdateTagStatusToJson,
    fromJson: createOrUpdateTagStatusFromJson,
  )
  final enums.CreateOrUpdateTagStatus status;
  static const fromJsonFactory = _$CreateOrUpdateTagFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateOrUpdateTag &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.tagType, tagType) ||
                const DeepCollectionEquality().equals(
                  other.tagType,
                  tagType,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(tagType) ^
      const DeepCollectionEquality().hash(status) ^
      runtimeType.hashCode;
}

extension $CreateOrUpdateTagExtension on CreateOrUpdateTag {
  CreateOrUpdateTag copyWith({
    String? name,
    enums.CreateOrUpdateTagTagType? tagType,
    enums.CreateOrUpdateTagStatus? status,
  }) {
    return CreateOrUpdateTag(
      name: name ?? this.name,
      tagType: tagType ?? this.tagType,
      status: status ?? this.status,
    );
  }

  CreateOrUpdateTag copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<enums.CreateOrUpdateTagTagType>? tagType,
    Wrapped<enums.CreateOrUpdateTagStatus>? status,
  }) {
    return CreateOrUpdateTag(
      name: (name != null ? name.value : this.name),
      tagType: (tagType != null ? tagType.value : this.tagType),
      status: (status != null ? status.value : this.status),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateOrUpdateTermAndCondition {
  const CreateOrUpdateTermAndCondition({required this.content});

  factory CreateOrUpdateTermAndCondition.fromJson(Map<String, dynamic> json) =>
      _$CreateOrUpdateTermAndConditionFromJson(json);

  static const toJsonFactory = _$CreateOrUpdateTermAndConditionToJson;
  Map<String, dynamic> toJson() => _$CreateOrUpdateTermAndConditionToJson(this);

  @JsonKey(name: 'content')
  final String content;
  static const fromJsonFactory = _$CreateOrUpdateTermAndConditionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateOrUpdateTermAndCondition &&
            (identical(other.content, content) ||
                const DeepCollectionEquality().equals(other.content, content)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(content) ^ runtimeType.hashCode;
}

extension $CreateOrUpdateTermAndConditionExtension
    on CreateOrUpdateTermAndCondition {
  CreateOrUpdateTermAndCondition copyWith({String? content}) {
    return CreateOrUpdateTermAndCondition(content: content ?? this.content);
  }

  CreateOrUpdateTermAndCondition copyWithWrapped({Wrapped<String>? content}) {
    return CreateOrUpdateTermAndCondition(
      content: (content != null ? content.value : this.content),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreatePopup {
  const CreatePopup({
    required this.name,
    required this.link,
    required this.status,
    required this.startedDate,
    required this.endedDate,
  });

  factory CreatePopup.fromJson(Map<String, dynamic> json) =>
      _$CreatePopupFromJson(json);

  static const toJsonFactory = _$CreatePopupToJson;
  Map<String, dynamic> toJson() => _$CreatePopupToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'link')
  final String link;
  @JsonKey(
    name: 'status',
    toJson: createPopupStatusToJson,
    fromJson: createPopupStatusFromJson,
  )
  final enums.CreatePopupStatus status;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  static const fromJsonFactory = _$CreatePopupFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreatePopup &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.link, link) ||
                const DeepCollectionEquality().equals(other.link, link)) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(link) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      runtimeType.hashCode;
}

extension $CreatePopupExtension on CreatePopup {
  CreatePopup copyWith({
    String? name,
    String? link,
    enums.CreatePopupStatus? status,
    DateTime? startedDate,
    DateTime? endedDate,
  }) {
    return CreatePopup(
      name: name ?? this.name,
      link: link ?? this.link,
      status: status ?? this.status,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
    );
  }

  CreatePopup copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? link,
    Wrapped<enums.CreatePopupStatus>? status,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
  }) {
    return CreatePopup(
      name: (name != null ? name.value : this.name),
      link: (link != null ? link.value : this.link),
      status: (status != null ? status.value : this.status),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreatePurchaseResponse {
  const CreatePurchaseResponse({
    required this.userCampaignTicketId,
    required this.paymentTransactionId,
    required this.status,
    required this.amount,
    required this.currency,
  });

  factory CreatePurchaseResponse.fromJson(Map<String, dynamic> json) =>
      _$CreatePurchaseResponseFromJson(json);

  static const toJsonFactory = _$CreatePurchaseResponseToJson;
  Map<String, dynamic> toJson() => _$CreatePurchaseResponseToJson(this);

  @JsonKey(name: 'user_campaign_ticket_id')
  final String userCampaignTicketId;
  @JsonKey(name: 'payment_transaction_id')
  final String paymentTransactionId;
  @JsonKey(
    name: 'status',
    toJson: createPurchaseResponseStatusToJson,
    fromJson: createPurchaseResponseStatusFromJson,
  )
  final enums.CreatePurchaseResponseStatus status;
  @JsonKey(name: 'amount')
  final int amount;
  @JsonKey(name: 'currency')
  final String currency;
  static const fromJsonFactory = _$CreatePurchaseResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreatePurchaseResponse &&
            (identical(other.userCampaignTicketId, userCampaignTicketId) ||
                const DeepCollectionEquality().equals(
                  other.userCampaignTicketId,
                  userCampaignTicketId,
                )) &&
            (identical(other.paymentTransactionId, paymentTransactionId) ||
                const DeepCollectionEquality().equals(
                  other.paymentTransactionId,
                  paymentTransactionId,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.amount, amount) ||
                const DeepCollectionEquality().equals(other.amount, amount)) &&
            (identical(other.currency, currency) ||
                const DeepCollectionEquality().equals(
                  other.currency,
                  currency,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(userCampaignTicketId) ^
      const DeepCollectionEquality().hash(paymentTransactionId) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(amount) ^
      const DeepCollectionEquality().hash(currency) ^
      runtimeType.hashCode;
}

extension $CreatePurchaseResponseExtension on CreatePurchaseResponse {
  CreatePurchaseResponse copyWith({
    String? userCampaignTicketId,
    String? paymentTransactionId,
    enums.CreatePurchaseResponseStatus? status,
    int? amount,
    String? currency,
  }) {
    return CreatePurchaseResponse(
      userCampaignTicketId: userCampaignTicketId ?? this.userCampaignTicketId,
      paymentTransactionId: paymentTransactionId ?? this.paymentTransactionId,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
    );
  }

  CreatePurchaseResponse copyWithWrapped({
    Wrapped<String>? userCampaignTicketId,
    Wrapped<String>? paymentTransactionId,
    Wrapped<enums.CreatePurchaseResponseStatus>? status,
    Wrapped<int>? amount,
    Wrapped<String>? currency,
  }) {
    return CreatePurchaseResponse(
      userCampaignTicketId: (userCampaignTicketId != null
          ? userCampaignTicketId.value
          : this.userCampaignTicketId),
      paymentTransactionId: (paymentTransactionId != null
          ? paymentTransactionId.value
          : this.paymentTransactionId),
      status: (status != null ? status.value : this.status),
      amount: (amount != null ? amount.value : this.amount),
      currency: (currency != null ? currency.value : this.currency),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateShopUserRole {
  const CreateShopUserRole({required this.role, required this.backOfficeUser});

  factory CreateShopUserRole.fromJson(Map<String, dynamic> json) =>
      _$CreateShopUserRoleFromJson(json);

  static const toJsonFactory = _$CreateShopUserRoleToJson;
  Map<String, dynamic> toJson() => _$CreateShopUserRoleToJson(this);

  @JsonKey(
    name: 'role',
    toJson: createShopUserRoleRoleToJson,
    fromJson: createShopUserRoleRoleFromJson,
  )
  final enums.CreateShopUserRoleRole role;
  @JsonKey(name: 'back_office_user')
  final String backOfficeUser;
  static const fromJsonFactory = _$CreateShopUserRoleFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateShopUserRole &&
            (identical(other.role, role) ||
                const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.backOfficeUser, backOfficeUser) ||
                const DeepCollectionEquality().equals(
                  other.backOfficeUser,
                  backOfficeUser,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(role) ^
      const DeepCollectionEquality().hash(backOfficeUser) ^
      runtimeType.hashCode;
}

extension $CreateShopUserRoleExtension on CreateShopUserRole {
  CreateShopUserRole copyWith({
    enums.CreateShopUserRoleRole? role,
    String? backOfficeUser,
  }) {
    return CreateShopUserRole(
      role: role ?? this.role,
      backOfficeUser: backOfficeUser ?? this.backOfficeUser,
    );
  }

  CreateShopUserRole copyWithWrapped({
    Wrapped<enums.CreateShopUserRoleRole>? role,
    Wrapped<String>? backOfficeUser,
  }) {
    return CreateShopUserRole(
      role: (role != null ? role.value : this.role),
      backOfficeUser: (backOfficeUser != null
          ? backOfficeUser.value
          : this.backOfficeUser),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateStepMission {
  const CreateStepMission({
    required this.type,
    required this.targetSteps,
    required this.rewardPoint,
    this.startedDate,
    this.endedDate,
  });

  factory CreateStepMission.fromJson(Map<String, dynamic> json) =>
      _$CreateStepMissionFromJson(json);

  static const toJsonFactory = _$CreateStepMissionToJson;
  Map<String, dynamic> toJson() => _$CreateStepMissionToJson(this);

  @JsonKey(name: 'type')
  final String type;
  @JsonKey(name: 'target_steps')
  final int targetSteps;
  @JsonKey(name: 'reward_point')
  final int rewardPoint;
  @JsonKey(name: 'started_date')
  final dynamic startedDate;
  @JsonKey(name: 'ended_date')
  final dynamic endedDate;
  static const fromJsonFactory = _$CreateStepMissionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateStepMission &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)) &&
            (identical(other.targetSteps, targetSteps) ||
                const DeepCollectionEquality().equals(
                  other.targetSteps,
                  targetSteps,
                )) &&
            (identical(other.rewardPoint, rewardPoint) ||
                const DeepCollectionEquality().equals(
                  other.rewardPoint,
                  rewardPoint,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(type) ^
      const DeepCollectionEquality().hash(targetSteps) ^
      const DeepCollectionEquality().hash(rewardPoint) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      runtimeType.hashCode;
}

extension $CreateStepMissionExtension on CreateStepMission {
  CreateStepMission copyWith({
    String? type,
    int? targetSteps,
    int? rewardPoint,
    dynamic startedDate,
    dynamic endedDate,
  }) {
    return CreateStepMission(
      type: type ?? this.type,
      targetSteps: targetSteps ?? this.targetSteps,
      rewardPoint: rewardPoint ?? this.rewardPoint,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
    );
  }

  CreateStepMission copyWithWrapped({
    Wrapped<String>? type,
    Wrapped<int>? targetSteps,
    Wrapped<int>? rewardPoint,
    Wrapped<dynamic>? startedDate,
    Wrapped<dynamic>? endedDate,
  }) {
    return CreateStepMission(
      type: (type != null ? type.value : this.type),
      targetSteps: (targetSteps != null ? targetSteps.value : this.targetSteps),
      rewardPoint: (rewardPoint != null ? rewardPoint.value : this.rewardPoint),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateStepTransaction {
  const CreateStepTransaction({
    required this.steps,
    required this.speed,
    required this.sourceId,
    required this.startedDate,
    required this.endedDate,
  });

  factory CreateStepTransaction.fromJson(Map<String, dynamic> json) =>
      _$CreateStepTransactionFromJson(json);

  static const toJsonFactory = _$CreateStepTransactionToJson;
  Map<String, dynamic> toJson() => _$CreateStepTransactionToJson(this);

  @JsonKey(name: 'steps')
  final int steps;
  @JsonKey(name: 'speed')
  final double speed;
  @JsonKey(name: 'source_id')
  final String sourceId;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  static const fromJsonFactory = _$CreateStepTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateStepTransaction &&
            (identical(other.steps, steps) ||
                const DeepCollectionEquality().equals(other.steps, steps)) &&
            (identical(other.speed, speed) ||
                const DeepCollectionEquality().equals(other.speed, speed)) &&
            (identical(other.sourceId, sourceId) ||
                const DeepCollectionEquality().equals(
                  other.sourceId,
                  sourceId,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(steps) ^
      const DeepCollectionEquality().hash(speed) ^
      const DeepCollectionEquality().hash(sourceId) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      runtimeType.hashCode;
}

extension $CreateStepTransactionExtension on CreateStepTransaction {
  CreateStepTransaction copyWith({
    int? steps,
    double? speed,
    String? sourceId,
    DateTime? startedDate,
    DateTime? endedDate,
  }) {
    return CreateStepTransaction(
      steps: steps ?? this.steps,
      speed: speed ?? this.speed,
      sourceId: sourceId ?? this.sourceId,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
    );
  }

  CreateStepTransaction copyWithWrapped({
    Wrapped<int>? steps,
    Wrapped<double>? speed,
    Wrapped<String>? sourceId,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
  }) {
    return CreateStepTransaction(
      steps: (steps != null ? steps.value : this.steps),
      speed: (speed != null ? speed.value : this.speed),
      sourceId: (sourceId != null ? sourceId.value : this.sourceId),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CreateStripePaymentIntentResponse {
  const CreateStripePaymentIntentResponse({
    required this.publishableKey,
    required this.customerId,
    required this.ephemeralKeySecret,
    required this.paymentIntentId,
    required this.clientSecret,
  });

  factory CreateStripePaymentIntentResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$CreateStripePaymentIntentResponseFromJson(json);

  static const toJsonFactory = _$CreateStripePaymentIntentResponseToJson;
  Map<String, dynamic> toJson() =>
      _$CreateStripePaymentIntentResponseToJson(this);

  @JsonKey(name: 'publishable_key')
  final String publishableKey;
  @JsonKey(name: 'customer_id')
  final String customerId;
  @JsonKey(name: 'ephemeral_key_secret')
  final String ephemeralKeySecret;
  @JsonKey(name: 'payment_intent_id')
  final String paymentIntentId;
  @JsonKey(name: 'client_secret')
  final String clientSecret;
  static const fromJsonFactory = _$CreateStripePaymentIntentResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CreateStripePaymentIntentResponse &&
            (identical(other.publishableKey, publishableKey) ||
                const DeepCollectionEquality().equals(
                  other.publishableKey,
                  publishableKey,
                )) &&
            (identical(other.customerId, customerId) ||
                const DeepCollectionEquality().equals(
                  other.customerId,
                  customerId,
                )) &&
            (identical(other.ephemeralKeySecret, ephemeralKeySecret) ||
                const DeepCollectionEquality().equals(
                  other.ephemeralKeySecret,
                  ephemeralKeySecret,
                )) &&
            (identical(other.paymentIntentId, paymentIntentId) ||
                const DeepCollectionEquality().equals(
                  other.paymentIntentId,
                  paymentIntentId,
                )) &&
            (identical(other.clientSecret, clientSecret) ||
                const DeepCollectionEquality().equals(
                  other.clientSecret,
                  clientSecret,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(publishableKey) ^
      const DeepCollectionEquality().hash(customerId) ^
      const DeepCollectionEquality().hash(ephemeralKeySecret) ^
      const DeepCollectionEquality().hash(paymentIntentId) ^
      const DeepCollectionEquality().hash(clientSecret) ^
      runtimeType.hashCode;
}

extension $CreateStripePaymentIntentResponseExtension
    on CreateStripePaymentIntentResponse {
  CreateStripePaymentIntentResponse copyWith({
    String? publishableKey,
    String? customerId,
    String? ephemeralKeySecret,
    String? paymentIntentId,
    String? clientSecret,
  }) {
    return CreateStripePaymentIntentResponse(
      publishableKey: publishableKey ?? this.publishableKey,
      customerId: customerId ?? this.customerId,
      ephemeralKeySecret: ephemeralKeySecret ?? this.ephemeralKeySecret,
      paymentIntentId: paymentIntentId ?? this.paymentIntentId,
      clientSecret: clientSecret ?? this.clientSecret,
    );
  }

  CreateStripePaymentIntentResponse copyWithWrapped({
    Wrapped<String>? publishableKey,
    Wrapped<String>? customerId,
    Wrapped<String>? ephemeralKeySecret,
    Wrapped<String>? paymentIntentId,
    Wrapped<String>? clientSecret,
  }) {
    return CreateStripePaymentIntentResponse(
      publishableKey: (publishableKey != null
          ? publishableKey.value
          : this.publishableKey),
      customerId: (customerId != null ? customerId.value : this.customerId),
      ephemeralKeySecret: (ephemeralKeySecret != null
          ? ephemeralKeySecret.value
          : this.ephemeralKeySecret),
      paymentIntentId: (paymentIntentId != null
          ? paymentIntentId.value
          : this.paymentIntentId),
      clientSecret: (clientSecret != null
          ? clientSecret.value
          : this.clientSecret),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageBackOfficeUser {
  const CustomizedPageBackOfficeUser({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageBackOfficeUser.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageBackOfficeUserFromJson(json);

  static const toJsonFactory = _$CustomizedPageBackOfficeUserToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageBackOfficeUserToJson(this);

  @JsonKey(name: 'items', defaultValue: <BackOfficeUser>[])
  final List<BackOfficeUser> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageBackOfficeUserFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageBackOfficeUser &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageBackOfficeUserExtension
    on CustomizedPageBackOfficeUser {
  CustomizedPageBackOfficeUser copyWith({
    List<BackOfficeUser>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageBackOfficeUser(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageBackOfficeUser copyWithWrapped({
    Wrapped<List<BackOfficeUser>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageBackOfficeUser(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageBanner {
  const CustomizedPageBanner({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageBanner.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageBannerFromJson(json);

  static const toJsonFactory = _$CustomizedPageBannerToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageBannerToJson(this);

  @JsonKey(name: 'items', defaultValue: <Banner>[])
  final List<Banner> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageBannerFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageBanner &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageBannerExtension on CustomizedPageBanner {
  CustomizedPageBanner copyWith({
    List<Banner>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageBanner(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageBanner copyWithWrapped({
    Wrapped<List<Banner>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageBanner(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageCampaign {
  const CustomizedPageCampaign({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageCampaign.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageCampaignFromJson(json);

  static const toJsonFactory = _$CustomizedPageCampaignToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageCampaignToJson(this);

  @JsonKey(name: 'items', defaultValue: <Campaign>[])
  final List<Campaign> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageCampaignFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageCampaign &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageCampaignExtension on CustomizedPageCampaign {
  CustomizedPageCampaign copyWith({
    List<Campaign>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageCampaign(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageCampaign copyWithWrapped({
    Wrapped<List<Campaign>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageCampaign(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageChallengeTeamMember {
  const CustomizedPageChallengeTeamMember({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageChallengeTeamMember.fromJson(
    Map<String, dynamic> json,
  ) => _$CustomizedPageChallengeTeamMemberFromJson(json);

  static const toJsonFactory = _$CustomizedPageChallengeTeamMemberToJson;
  Map<String, dynamic> toJson() =>
      _$CustomizedPageChallengeTeamMemberToJson(this);

  @JsonKey(name: 'items', defaultValue: <ChallengeTeamMember>[])
  final List<ChallengeTeamMember> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageChallengeTeamMemberFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageChallengeTeamMember &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageChallengeTeamMemberExtension
    on CustomizedPageChallengeTeamMember {
  CustomizedPageChallengeTeamMember copyWith({
    List<ChallengeTeamMember>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageChallengeTeamMember(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageChallengeTeamMember copyWithWrapped({
    Wrapped<List<ChallengeTeamMember>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageChallengeTeamMember(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageChallenge {
  const CustomizedPageChallenge({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageChallenge.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageChallengeFromJson(json);

  static const toJsonFactory = _$CustomizedPageChallengeToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageChallengeToJson(this);

  @JsonKey(name: 'items', defaultValue: <Challenge>[])
  final List<Challenge> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageChallengeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageChallenge &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageChallengeExtension on CustomizedPageChallenge {
  CustomizedPageChallenge copyWith({
    List<Challenge>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageChallenge(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageChallenge copyWithWrapped({
    Wrapped<List<Challenge>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageChallenge(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageDailyStepTransaction {
  const CustomizedPageDailyStepTransaction({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageDailyStepTransaction.fromJson(
    Map<String, dynamic> json,
  ) => _$CustomizedPageDailyStepTransactionFromJson(json);

  static const toJsonFactory = _$CustomizedPageDailyStepTransactionToJson;
  Map<String, dynamic> toJson() =>
      _$CustomizedPageDailyStepTransactionToJson(this);

  @JsonKey(name: 'items', defaultValue: <DailyStepTransaction>[])
  final List<DailyStepTransaction> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageDailyStepTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageDailyStepTransaction &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageDailyStepTransactionExtension
    on CustomizedPageDailyStepTransaction {
  CustomizedPageDailyStepTransaction copyWith({
    List<DailyStepTransaction>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageDailyStepTransaction(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageDailyStepTransaction copyWithWrapped({
    Wrapped<List<DailyStepTransaction>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageDailyStepTransaction(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageGashaponItem {
  const CustomizedPageGashaponItem({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageGashaponItem.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageGashaponItemFromJson(json);

  static const toJsonFactory = _$CustomizedPageGashaponItemToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageGashaponItemToJson(this);

  @JsonKey(name: 'items', defaultValue: <GashaponItem>[])
  final List<GashaponItem> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageGashaponItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageGashaponItem &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageGashaponItemExtension on CustomizedPageGashaponItem {
  CustomizedPageGashaponItem copyWith({
    List<GashaponItem>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageGashaponItem(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageGashaponItem copyWithWrapped({
    Wrapped<List<GashaponItem>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageGashaponItem(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageGashaponMachine {
  const CustomizedPageGashaponMachine({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageGashaponMachine.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageGashaponMachineFromJson(json);

  static const toJsonFactory = _$CustomizedPageGashaponMachineToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageGashaponMachineToJson(this);

  @JsonKey(name: 'items', defaultValue: <GashaponMachine>[])
  final List<GashaponMachine> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageGashaponMachineFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageGashaponMachine &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageGashaponMachineExtension
    on CustomizedPageGashaponMachine {
  CustomizedPageGashaponMachine copyWith({
    List<GashaponMachine>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageGashaponMachine(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageGashaponMachine copyWithWrapped({
    Wrapped<List<GashaponMachine>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageGashaponMachine(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageHighlight {
  const CustomizedPageHighlight({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageHighlight.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageHighlightFromJson(json);

  static const toJsonFactory = _$CustomizedPageHighlightToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageHighlightToJson(this);

  @JsonKey(name: 'items', defaultValue: <Highlight>[])
  final List<Highlight> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageHighlightFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageHighlight &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageHighlightExtension on CustomizedPageHighlight {
  CustomizedPageHighlight copyWith({
    List<Highlight>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageHighlight(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageHighlight copyWithWrapped({
    Wrapped<List<Highlight>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageHighlight(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageIntroduction {
  const CustomizedPageIntroduction({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageIntroduction.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageIntroductionFromJson(json);

  static const toJsonFactory = _$CustomizedPageIntroductionToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageIntroductionToJson(this);

  @JsonKey(name: 'items', defaultValue: <Introduction>[])
  final List<Introduction> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageIntroductionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageIntroduction &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageIntroductionExtension on CustomizedPageIntroduction {
  CustomizedPageIntroduction copyWith({
    List<Introduction>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageIntroduction(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageIntroduction copyWithWrapped({
    Wrapped<List<Introduction>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageIntroduction(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageQrLocation {
  const CustomizedPageQrLocation({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageQrLocation.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageQrLocationFromJson(json);

  static const toJsonFactory = _$CustomizedPageQrLocationToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageQrLocationToJson(this);

  @JsonKey(name: 'items', defaultValue: <QrLocation>[])
  final List<QrLocation> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageQrLocationFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageQrLocation &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageQrLocationExtension on CustomizedPageQrLocation {
  CustomizedPageQrLocation copyWith({
    List<QrLocation>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageQrLocation(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageQrLocation copyWithWrapped({
    Wrapped<List<QrLocation>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageQrLocation(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageShopItem {
  const CustomizedPageShopItem({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageShopItem.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageShopItemFromJson(json);

  static const toJsonFactory = _$CustomizedPageShopItemToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageShopItemToJson(this);

  @JsonKey(name: 'items', defaultValue: <ShopItem>[])
  final List<ShopItem> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageShopItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageShopItem &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageShopItemExtension on CustomizedPageShopItem {
  CustomizedPageShopItem copyWith({
    List<ShopItem>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageShopItem(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageShopItem copyWithWrapped({
    Wrapped<List<ShopItem>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageShopItem(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageShop {
  const CustomizedPageShop({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageShop.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageShopFromJson(json);

  static const toJsonFactory = _$CustomizedPageShopToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageShopToJson(this);

  @JsonKey(name: 'items', defaultValue: <Shop>[])
  final List<Shop> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageShopFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageShop &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageShopExtension on CustomizedPageShop {
  CustomizedPageShop copyWith({
    List<Shop>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageShop(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageShop copyWithWrapped({
    Wrapped<List<Shop>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageShop(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageStepTransaction {
  const CustomizedPageStepTransaction({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageStepTransaction.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageStepTransactionFromJson(json);

  static const toJsonFactory = _$CustomizedPageStepTransactionToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageStepTransactionToJson(this);

  @JsonKey(name: 'items', defaultValue: <StepTransaction>[])
  final List<StepTransaction> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageStepTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageStepTransaction &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageStepTransactionExtension
    on CustomizedPageStepTransaction {
  CustomizedPageStepTransaction copyWith({
    List<StepTransaction>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageStepTransaction(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageStepTransaction copyWithWrapped({
    Wrapped<List<StepTransaction>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageStepTransaction(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageTag {
  const CustomizedPageTag({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageTag.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageTagFromJson(json);

  static const toJsonFactory = _$CustomizedPageTagToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageTagToJson(this);

  @JsonKey(name: 'items', defaultValue: <Tag>[])
  final List<Tag> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageTagFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageTag &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageTagExtension on CustomizedPageTag {
  CustomizedPageTag copyWith({
    List<Tag>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageTag(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageTag copyWithWrapped({
    Wrapped<List<Tag>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageTag(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageUserGashaponRewardPublicView {
  const CustomizedPageUserGashaponRewardPublicView({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageUserGashaponRewardPublicView.fromJson(
    Map<String, dynamic> json,
  ) => _$CustomizedPageUserGashaponRewardPublicViewFromJson(json);

  static const toJsonFactory =
      _$CustomizedPageUserGashaponRewardPublicViewToJson;
  Map<String, dynamic> toJson() =>
      _$CustomizedPageUserGashaponRewardPublicViewToJson(this);

  @JsonKey(name: 'items', defaultValue: <UserGashaponRewardPublicView>[])
  final List<UserGashaponRewardPublicView> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory =
      _$CustomizedPageUserGashaponRewardPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageUserGashaponRewardPublicView &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageUserGashaponRewardPublicViewExtension
    on CustomizedPageUserGashaponRewardPublicView {
  CustomizedPageUserGashaponRewardPublicView copyWith({
    List<UserGashaponRewardPublicView>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageUserGashaponRewardPublicView(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageUserGashaponRewardPublicView copyWithWrapped({
    Wrapped<List<UserGashaponRewardPublicView>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageUserGashaponRewardPublicView(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageUserGashaponReward {
  const CustomizedPageUserGashaponReward({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageUserGashaponReward.fromJson(
    Map<String, dynamic> json,
  ) => _$CustomizedPageUserGashaponRewardFromJson(json);

  static const toJsonFactory = _$CustomizedPageUserGashaponRewardToJson;
  Map<String, dynamic> toJson() =>
      _$CustomizedPageUserGashaponRewardToJson(this);

  @JsonKey(name: 'items', defaultValue: <UserGashaponReward>[])
  final List<UserGashaponReward> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageUserGashaponRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageUserGashaponReward &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageUserGashaponRewardExtension
    on CustomizedPageUserGashaponReward {
  CustomizedPageUserGashaponReward copyWith({
    List<UserGashaponReward>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageUserGashaponReward(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageUserGashaponReward copyWithWrapped({
    Wrapped<List<UserGashaponReward>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageUserGashaponReward(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageUserShopItemPublicView {
  const CustomizedPageUserShopItemPublicView({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageUserShopItemPublicView.fromJson(
    Map<String, dynamic> json,
  ) => _$CustomizedPageUserShopItemPublicViewFromJson(json);

  static const toJsonFactory = _$CustomizedPageUserShopItemPublicViewToJson;
  Map<String, dynamic> toJson() =>
      _$CustomizedPageUserShopItemPublicViewToJson(this);

  @JsonKey(name: 'items', defaultValue: <UserShopItemPublicView>[])
  final List<UserShopItemPublicView> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageUserShopItemPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageUserShopItemPublicView &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageUserShopItemPublicViewExtension
    on CustomizedPageUserShopItemPublicView {
  CustomizedPageUserShopItemPublicView copyWith({
    List<UserShopItemPublicView>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageUserShopItemPublicView(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageUserShopItemPublicView copyWithWrapped({
    Wrapped<List<UserShopItemPublicView>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageUserShopItemPublicView(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageUserShopItem {
  const CustomizedPageUserShopItem({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageUserShopItem.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageUserShopItemFromJson(json);

  static const toJsonFactory = _$CustomizedPageUserShopItemToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageUserShopItemToJson(this);

  @JsonKey(name: 'items', defaultValue: <UserShopItem>[])
  final List<UserShopItem> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageUserShopItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageUserShopItem &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageUserShopItemExtension on CustomizedPageUserShopItem {
  CustomizedPageUserShopItem copyWith({
    List<UserShopItem>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageUserShopItem(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageUserShopItem copyWithWrapped({
    Wrapped<List<UserShopItem>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageUserShopItem(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageUser {
  const CustomizedPageUser({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageUser.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageUserFromJson(json);

  static const toJsonFactory = _$CustomizedPageUserToJson;
  Map<String, dynamic> toJson() => _$CustomizedPageUserToJson(this);

  @JsonKey(name: 'items', defaultValue: <User>[])
  final List<User> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageUserFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageUser &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageUserExtension on CustomizedPageUser {
  CustomizedPageUser copyWith({
    List<User>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageUser(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageUser copyWithWrapped({
    Wrapped<List<User>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageUser(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class CustomizedPageWalletTransaction {
  const CustomizedPageWalletTransaction({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    this.pages,
  });

  factory CustomizedPageWalletTransaction.fromJson(Map<String, dynamic> json) =>
      _$CustomizedPageWalletTransactionFromJson(json);

  static const toJsonFactory = _$CustomizedPageWalletTransactionToJson;
  Map<String, dynamic> toJson() =>
      _$CustomizedPageWalletTransactionToJson(this);

  @JsonKey(name: 'items', defaultValue: <WalletTransaction>[])
  final List<WalletTransaction> items;
  @JsonKey(name: 'total')
  final dynamic total;
  @JsonKey(name: 'page')
  final dynamic page;
  @JsonKey(name: 'size')
  final dynamic size;
  @JsonKey(name: 'pages')
  final dynamic pages;
  static const fromJsonFactory = _$CustomizedPageWalletTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is CustomizedPageWalletTransaction &&
            (identical(other.items, items) ||
                const DeepCollectionEquality().equals(other.items, items)) &&
            (identical(other.total, total) ||
                const DeepCollectionEquality().equals(other.total, total)) &&
            (identical(other.page, page) ||
                const DeepCollectionEquality().equals(other.page, page)) &&
            (identical(other.size, size) ||
                const DeepCollectionEquality().equals(other.size, size)) &&
            (identical(other.pages, pages) ||
                const DeepCollectionEquality().equals(other.pages, pages)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(items) ^
      const DeepCollectionEquality().hash(total) ^
      const DeepCollectionEquality().hash(page) ^
      const DeepCollectionEquality().hash(size) ^
      const DeepCollectionEquality().hash(pages) ^
      runtimeType.hashCode;
}

extension $CustomizedPageWalletTransactionExtension
    on CustomizedPageWalletTransaction {
  CustomizedPageWalletTransaction copyWith({
    List<WalletTransaction>? items,
    dynamic total,
    dynamic page,
    dynamic size,
    dynamic pages,
  }) {
    return CustomizedPageWalletTransaction(
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      size: size ?? this.size,
      pages: pages ?? this.pages,
    );
  }

  CustomizedPageWalletTransaction copyWithWrapped({
    Wrapped<List<WalletTransaction>>? items,
    Wrapped<dynamic>? total,
    Wrapped<dynamic>? page,
    Wrapped<dynamic>? size,
    Wrapped<dynamic>? pages,
  }) {
    return CustomizedPageWalletTransaction(
      items: (items != null ? items.value : this.items),
      total: (total != null ? total.value : this.total),
      page: (page != null ? page.value : this.page),
      size: (size != null ? size.value : this.size),
      pages: (pages != null ? pages.value : this.pages),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DailyStepTransaction {
  const DailyStepTransaction({
    required this.date,
    required this.steps,
    required this.caloriesBurned,
    required this.carbonFootprint,
    required this.distanceMeters,
    required this.transactionCount,
  });

  factory DailyStepTransaction.fromJson(Map<String, dynamic> json) =>
      _$DailyStepTransactionFromJson(json);

  static const toJsonFactory = _$DailyStepTransactionToJson;
  Map<String, dynamic> toJson() => _$DailyStepTransactionToJson(this);

  @JsonKey(name: 'date', toJson: _dateToJson)
  final DateTime date;
  @JsonKey(name: 'steps')
  final int steps;
  @JsonKey(name: 'calories_burned')
  final double caloriesBurned;
  @JsonKey(name: 'carbon_footprint')
  final double carbonFootprint;
  @JsonKey(name: 'distance_meters')
  final double distanceMeters;
  @JsonKey(name: 'transaction_count')
  final int transactionCount;
  static const fromJsonFactory = _$DailyStepTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DailyStepTransaction &&
            (identical(other.date, date) ||
                const DeepCollectionEquality().equals(other.date, date)) &&
            (identical(other.steps, steps) ||
                const DeepCollectionEquality().equals(other.steps, steps)) &&
            (identical(other.caloriesBurned, caloriesBurned) ||
                const DeepCollectionEquality().equals(
                  other.caloriesBurned,
                  caloriesBurned,
                )) &&
            (identical(other.carbonFootprint, carbonFootprint) ||
                const DeepCollectionEquality().equals(
                  other.carbonFootprint,
                  carbonFootprint,
                )) &&
            (identical(other.distanceMeters, distanceMeters) ||
                const DeepCollectionEquality().equals(
                  other.distanceMeters,
                  distanceMeters,
                )) &&
            (identical(other.transactionCount, transactionCount) ||
                const DeepCollectionEquality().equals(
                  other.transactionCount,
                  transactionCount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(date) ^
      const DeepCollectionEquality().hash(steps) ^
      const DeepCollectionEquality().hash(caloriesBurned) ^
      const DeepCollectionEquality().hash(carbonFootprint) ^
      const DeepCollectionEquality().hash(distanceMeters) ^
      const DeepCollectionEquality().hash(transactionCount) ^
      runtimeType.hashCode;
}

extension $DailyStepTransactionExtension on DailyStepTransaction {
  DailyStepTransaction copyWith({
    DateTime? date,
    int? steps,
    double? caloriesBurned,
    double? carbonFootprint,
    double? distanceMeters,
    int? transactionCount,
  }) {
    return DailyStepTransaction(
      date: date ?? this.date,
      steps: steps ?? this.steps,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      carbonFootprint: carbonFootprint ?? this.carbonFootprint,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      transactionCount: transactionCount ?? this.transactionCount,
    );
  }

  DailyStepTransaction copyWithWrapped({
    Wrapped<DateTime>? date,
    Wrapped<int>? steps,
    Wrapped<double>? caloriesBurned,
    Wrapped<double>? carbonFootprint,
    Wrapped<double>? distanceMeters,
    Wrapped<int>? transactionCount,
  }) {
    return DailyStepTransaction(
      date: (date != null ? date.value : this.date),
      steps: (steps != null ? steps.value : this.steps),
      caloriesBurned: (caloriesBurned != null
          ? caloriesBurned.value
          : this.caloriesBurned),
      carbonFootprint: (carbonFootprint != null
          ? carbonFootprint.value
          : this.carbonFootprint),
      distanceMeters: (distanceMeters != null
          ? distanceMeters.value
          : this.distanceMeters),
      transactionCount: (transactionCount != null
          ? transactionCount.value
          : this.transactionCount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class DeleteAccount {
  const DeleteAccount({required this.password});

  factory DeleteAccount.fromJson(Map<String, dynamic> json) =>
      _$DeleteAccountFromJson(json);

  static const toJsonFactory = _$DeleteAccountToJson;
  Map<String, dynamic> toJson() => _$DeleteAccountToJson(this);

  @JsonKey(name: 'password')
  final String password;
  static const fromJsonFactory = _$DeleteAccountFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is DeleteAccount &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(password) ^ runtimeType.hashCode;
}

extension $DeleteAccountExtension on DeleteAccount {
  DeleteAccount copyWith({String? password}) {
    return DeleteAccount(password: password ?? this.password);
  }

  DeleteAccount copyWithWrapped({Wrapped<String>? password}) {
    return DeleteAccount(
      password: (password != null ? password.value : this.password),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class EditShippingInfo {
  const EditShippingInfo({
    required this.status,
    required this.shippedDate,
    required this.provider,
    required this.trackingNumber,
  });

  factory EditShippingInfo.fromJson(Map<String, dynamic> json) =>
      _$EditShippingInfoFromJson(json);

  static const toJsonFactory = _$EditShippingInfoToJson;
  Map<String, dynamic> toJson() => _$EditShippingInfoToJson(this);

  @JsonKey(
    name: 'status',
    toJson: editShippingInfoStatusToJson,
    fromJson: editShippingInfoStatusFromJson,
  )
  final enums.EditShippingInfoStatus status;
  @JsonKey(name: 'shipped_date')
  final DateTime shippedDate;
  @JsonKey(name: 'provider')
  final String provider;
  @JsonKey(name: 'tracking_number')
  final String trackingNumber;
  static const fromJsonFactory = _$EditShippingInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is EditShippingInfo &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.shippedDate, shippedDate) ||
                const DeepCollectionEquality().equals(
                  other.shippedDate,
                  shippedDate,
                )) &&
            (identical(other.provider, provider) ||
                const DeepCollectionEquality().equals(
                  other.provider,
                  provider,
                )) &&
            (identical(other.trackingNumber, trackingNumber) ||
                const DeepCollectionEquality().equals(
                  other.trackingNumber,
                  trackingNumber,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(shippedDate) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(trackingNumber) ^
      runtimeType.hashCode;
}

extension $EditShippingInfoExtension on EditShippingInfo {
  EditShippingInfo copyWith({
    enums.EditShippingInfoStatus? status,
    DateTime? shippedDate,
    String? provider,
    String? trackingNumber,
  }) {
    return EditShippingInfo(
      status: status ?? this.status,
      shippedDate: shippedDate ?? this.shippedDate,
      provider: provider ?? this.provider,
      trackingNumber: trackingNumber ?? this.trackingNumber,
    );
  }

  EditShippingInfo copyWithWrapped({
    Wrapped<enums.EditShippingInfoStatus>? status,
    Wrapped<DateTime>? shippedDate,
    Wrapped<String>? provider,
    Wrapped<String>? trackingNumber,
  }) {
    return EditShippingInfo(
      status: (status != null ? status.value : this.status),
      shippedDate: (shippedDate != null ? shippedDate.value : this.shippedDate),
      provider: (provider != null ? provider.value : this.provider),
      trackingNumber: (trackingNumber != null
          ? trackingNumber.value
          : this.trackingNumber),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponItem {
  const GashaponItem({
    required this.name,
    required this.description,
    required this.itemType,
    required this.itemFormat,
    required this.deliveryMethod,
    this.redeemInfo,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory GashaponItem.fromJson(Map<String, dynamic> json) =>
      _$GashaponItemFromJson(json);

  static const toJsonFactory = _$GashaponItemToJson;
  Map<String, dynamic> toJson() => _$GashaponItemToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'item_type',
    toJson: gashaponItemItemTypeToJson,
    fromJson: gashaponItemItemTypeFromJson,
  )
  final enums.GashaponItemItemType itemType;
  @JsonKey(
    name: 'item_format',
    toJson: gashaponItemItemFormatToJson,
    fromJson: gashaponItemItemFormatFromJson,
  )
  final enums.GashaponItemItemFormat itemFormat;
  @JsonKey(
    name: 'delivery_method',
    toJson: gashaponItemDeliveryMethodToJson,
    fromJson: gashaponItemDeliveryMethodFromJson,
  )
  final enums.GashaponItemDeliveryMethod deliveryMethod;
  @JsonKey(name: 'redeem_info')
  final dynamic redeemInfo;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$GashaponItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponItem &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.itemType, itemType) ||
                const DeepCollectionEquality().equals(
                  other.itemType,
                  itemType,
                )) &&
            (identical(other.itemFormat, itemFormat) ||
                const DeepCollectionEquality().equals(
                  other.itemFormat,
                  itemFormat,
                )) &&
            (identical(other.deliveryMethod, deliveryMethod) ||
                const DeepCollectionEquality().equals(
                  other.deliveryMethod,
                  deliveryMethod,
                )) &&
            (identical(other.redeemInfo, redeemInfo) ||
                const DeepCollectionEquality().equals(
                  other.redeemInfo,
                  redeemInfo,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(itemType) ^
      const DeepCollectionEquality().hash(itemFormat) ^
      const DeepCollectionEquality().hash(deliveryMethod) ^
      const DeepCollectionEquality().hash(redeemInfo) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $GashaponItemExtension on GashaponItem {
  GashaponItem copyWith({
    Object? name,
    Object? description,
    enums.GashaponItemItemType? itemType,
    enums.GashaponItemItemFormat? itemFormat,
    enums.GashaponItemDeliveryMethod? deliveryMethod,
    dynamic redeemInfo,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return GashaponItem(
      name: name ?? this.name,
      description: description ?? this.description,
      itemType: itemType ?? this.itemType,
      itemFormat: itemFormat ?? this.itemFormat,
      deliveryMethod: deliveryMethod ?? this.deliveryMethod,
      redeemInfo: redeemInfo ?? this.redeemInfo,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  GashaponItem copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.GashaponItemItemType>? itemType,
    Wrapped<enums.GashaponItemItemFormat>? itemFormat,
    Wrapped<enums.GashaponItemDeliveryMethod>? deliveryMethod,
    Wrapped<dynamic>? redeemInfo,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return GashaponItem(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      itemType: (itemType != null ? itemType.value : this.itemType),
      itemFormat: (itemFormat != null ? itemFormat.value : this.itemFormat),
      deliveryMethod: (deliveryMethod != null
          ? deliveryMethod.value
          : this.deliveryMethod),
      redeemInfo: (redeemInfo != null ? redeemInfo.value : this.redeemInfo),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponItemPublicView {
  const GashaponItemPublicView({
    required this.name,
    required this.description,
    required this.itemType,
    required this.itemFormat,
    required this.deliveryMethod,
    this.redeemInfo,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory GashaponItemPublicView.fromJson(Map<String, dynamic> json) =>
      _$GashaponItemPublicViewFromJson(json);

  static const toJsonFactory = _$GashaponItemPublicViewToJson;
  Map<String, dynamic> toJson() => _$GashaponItemPublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'item_type',
    toJson: gashaponItemPublicViewItemTypeToJson,
    fromJson: gashaponItemPublicViewItemTypeFromJson,
  )
  final enums.GashaponItemPublicViewItemType itemType;
  @JsonKey(
    name: 'item_format',
    toJson: gashaponItemPublicViewItemFormatToJson,
    fromJson: gashaponItemPublicViewItemFormatFromJson,
  )
  final enums.GashaponItemPublicViewItemFormat itemFormat;
  @JsonKey(
    name: 'delivery_method',
    toJson: gashaponItemPublicViewDeliveryMethodToJson,
    fromJson: gashaponItemPublicViewDeliveryMethodFromJson,
  )
  final enums.GashaponItemPublicViewDeliveryMethod deliveryMethod;
  @JsonKey(name: 'redeem_info')
  final dynamic redeemInfo;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$GashaponItemPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponItemPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.itemType, itemType) ||
                const DeepCollectionEquality().equals(
                  other.itemType,
                  itemType,
                )) &&
            (identical(other.itemFormat, itemFormat) ||
                const DeepCollectionEquality().equals(
                  other.itemFormat,
                  itemFormat,
                )) &&
            (identical(other.deliveryMethod, deliveryMethod) ||
                const DeepCollectionEquality().equals(
                  other.deliveryMethod,
                  deliveryMethod,
                )) &&
            (identical(other.redeemInfo, redeemInfo) ||
                const DeepCollectionEquality().equals(
                  other.redeemInfo,
                  redeemInfo,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(itemType) ^
      const DeepCollectionEquality().hash(itemFormat) ^
      const DeepCollectionEquality().hash(deliveryMethod) ^
      const DeepCollectionEquality().hash(redeemInfo) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $GashaponItemPublicViewExtension on GashaponItemPublicView {
  GashaponItemPublicView copyWith({
    Object? name,
    Object? description,
    enums.GashaponItemPublicViewItemType? itemType,
    enums.GashaponItemPublicViewItemFormat? itemFormat,
    enums.GashaponItemPublicViewDeliveryMethod? deliveryMethod,
    dynamic redeemInfo,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return GashaponItemPublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      itemType: itemType ?? this.itemType,
      itemFormat: itemFormat ?? this.itemFormat,
      deliveryMethod: deliveryMethod ?? this.deliveryMethod,
      redeemInfo: redeemInfo ?? this.redeemInfo,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  GashaponItemPublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<enums.GashaponItemPublicViewItemType>? itemType,
    Wrapped<enums.GashaponItemPublicViewItemFormat>? itemFormat,
    Wrapped<enums.GashaponItemPublicViewDeliveryMethod>? deliveryMethod,
    Wrapped<dynamic>? redeemInfo,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return GashaponItemPublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      itemType: (itemType != null ? itemType.value : this.itemType),
      itemFormat: (itemFormat != null ? itemFormat.value : this.itemFormat),
      deliveryMethod: (deliveryMethod != null
          ? deliveryMethod.value
          : this.deliveryMethod),
      redeemInfo: (redeemInfo != null ? redeemInfo.value : this.redeemInfo),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponMachine {
  const GashaponMachine({
    required this.name,
    required this.description,
    required this.point,
    required this.carbonPoint,
    required this.purchaseLimit,
    required this.startedDate,
    required this.endedDate,
    required this.status,
    this.gashaponItem,
    this.challenge,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory GashaponMachine.fromJson(Map<String, dynamic> json) =>
      _$GashaponMachineFromJson(json);

  static const toJsonFactory = _$GashaponMachineToJson;
  Map<String, dynamic> toJson() => _$GashaponMachineToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  @JsonKey(name: 'purchase_limit')
  final int purchaseLimit;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(
    name: 'status',
    toJson: gashaponMachineStatusToJson,
    fromJson: gashaponMachineStatusFromJson,
  )
  final enums.GashaponMachineStatus status;
  @JsonKey(name: 'gashapon_item')
  final dynamic gashaponItem;
  @JsonKey(name: 'challenge')
  final dynamic challenge;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$GashaponMachineFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponMachine &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                const DeepCollectionEquality().equals(
                  other.purchaseLimit,
                  purchaseLimit,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )) &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(
                  other.challenge,
                  challenge,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      const DeepCollectionEquality().hash(purchaseLimit) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(gashaponItem) ^
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $GashaponMachineExtension on GashaponMachine {
  GashaponMachine copyWith({
    Object? name,
    Object? description,
    int? point,
    double? carbonPoint,
    int? purchaseLimit,
    DateTime? startedDate,
    DateTime? endedDate,
    enums.GashaponMachineStatus? status,
    dynamic gashaponItem,
    dynamic challenge,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return GashaponMachine(
      name: name ?? this.name,
      description: description ?? this.description,
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
      purchaseLimit: purchaseLimit ?? this.purchaseLimit,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      status: status ?? this.status,
      gashaponItem: gashaponItem ?? this.gashaponItem,
      challenge: challenge ?? this.challenge,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  GashaponMachine copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
    Wrapped<int>? purchaseLimit,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<enums.GashaponMachineStatus>? status,
    Wrapped<dynamic>? gashaponItem,
    Wrapped<dynamic>? challenge,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return GashaponMachine(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
      purchaseLimit: (purchaseLimit != null
          ? purchaseLimit.value
          : this.purchaseLimit),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      status: (status != null ? status.value : this.status),
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
      challenge: (challenge != null ? challenge.value : this.challenge),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponMachinePublicView {
  const GashaponMachinePublicView({
    required this.name,
    required this.description,
    required this.point,
    required this.carbonPoint,
    required this.purchaseLimit,
    required this.startedDate,
    required this.endedDate,
    required this.status,
    this.gashaponItem,
    this.challenge,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.remainingRolls,
  });

  factory GashaponMachinePublicView.fromJson(Map<String, dynamic> json) =>
      _$GashaponMachinePublicViewFromJson(json);

  static const toJsonFactory = _$GashaponMachinePublicViewToJson;
  Map<String, dynamic> toJson() => _$GashaponMachinePublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  @JsonKey(name: 'purchase_limit')
  final int purchaseLimit;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(
    name: 'status',
    toJson: gashaponMachinePublicViewStatusToJson,
    fromJson: gashaponMachinePublicViewStatusFromJson,
  )
  final enums.GashaponMachinePublicViewStatus status;
  @JsonKey(name: 'gashapon_item')
  final dynamic gashaponItem;
  @JsonKey(name: 'challenge')
  final dynamic challenge;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'remaining_rolls')
  final dynamic remainingRolls;
  static const fromJsonFactory = _$GashaponMachinePublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponMachinePublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                const DeepCollectionEquality().equals(
                  other.purchaseLimit,
                  purchaseLimit,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )) &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(
                  other.challenge,
                  challenge,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.remainingRolls, remainingRolls) ||
                const DeepCollectionEquality().equals(
                  other.remainingRolls,
                  remainingRolls,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      const DeepCollectionEquality().hash(purchaseLimit) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(gashaponItem) ^
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(remainingRolls) ^
      runtimeType.hashCode;
}

extension $GashaponMachinePublicViewExtension on GashaponMachinePublicView {
  GashaponMachinePublicView copyWith({
    Object? name,
    Object? description,
    int? point,
    double? carbonPoint,
    int? purchaseLimit,
    DateTime? startedDate,
    DateTime? endedDate,
    enums.GashaponMachinePublicViewStatus? status,
    dynamic gashaponItem,
    dynamic challenge,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic remainingRolls,
  }) {
    return GashaponMachinePublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
      purchaseLimit: purchaseLimit ?? this.purchaseLimit,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      status: status ?? this.status,
      gashaponItem: gashaponItem ?? this.gashaponItem,
      challenge: challenge ?? this.challenge,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      remainingRolls: remainingRolls ?? this.remainingRolls,
    );
  }

  GashaponMachinePublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
    Wrapped<int>? purchaseLimit,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<enums.GashaponMachinePublicViewStatus>? status,
    Wrapped<dynamic>? gashaponItem,
    Wrapped<dynamic>? challenge,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? remainingRolls,
  }) {
    return GashaponMachinePublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
      purchaseLimit: (purchaseLimit != null
          ? purchaseLimit.value
          : this.purchaseLimit),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      status: (status != null ? status.value : this.status),
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
      challenge: (challenge != null ? challenge.value : this.challenge),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      remainingRolls: (remainingRolls != null
          ? remainingRolls.value
          : this.remainingRolls),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponReward {
  const GashaponReward({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.amount,
    required this.stockAmount,
    required this.gashaponItem,
    required this.gashaponMachine,
  });

  factory GashaponReward.fromJson(Map<String, dynamic> json) =>
      _$GashaponRewardFromJson(json);

  static const toJsonFactory = _$GashaponRewardToJson;
  Map<String, dynamic> toJson() => _$GashaponRewardToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'amount')
  final int amount;
  @JsonKey(name: 'stock_amount')
  final int stockAmount;
  @JsonKey(name: 'gashapon_item')
  final GashaponItem gashaponItem;
  @JsonKey(name: 'gashapon_machine')
  final GashaponMachine gashaponMachine;
  static const fromJsonFactory = _$GashaponRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponReward &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.amount, amount) ||
                const DeepCollectionEquality().equals(other.amount, amount)) &&
            (identical(other.stockAmount, stockAmount) ||
                const DeepCollectionEquality().equals(
                  other.stockAmount,
                  stockAmount,
                )) &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )) &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(amount) ^
      const DeepCollectionEquality().hash(stockAmount) ^
      const DeepCollectionEquality().hash(gashaponItem) ^
      const DeepCollectionEquality().hash(gashaponMachine) ^
      runtimeType.hashCode;
}

extension $GashaponRewardExtension on GashaponReward {
  GashaponReward copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    int? amount,
    int? stockAmount,
    GashaponItem? gashaponItem,
    GashaponMachine? gashaponMachine,
  }) {
    return GashaponReward(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      amount: amount ?? this.amount,
      stockAmount: stockAmount ?? this.stockAmount,
      gashaponItem: gashaponItem ?? this.gashaponItem,
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
    );
  }

  GashaponReward copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<int>? amount,
    Wrapped<int>? stockAmount,
    Wrapped<GashaponItem>? gashaponItem,
    Wrapped<GashaponMachine>? gashaponMachine,
  }) {
    return GashaponReward(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      amount: (amount != null ? amount.value : this.amount),
      stockAmount: (stockAmount != null ? stockAmount.value : this.stockAmount),
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponRewardPublicView {
  const GashaponRewardPublicView({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.gashaponItem,
  });

  factory GashaponRewardPublicView.fromJson(Map<String, dynamic> json) =>
      _$GashaponRewardPublicViewFromJson(json);

  static const toJsonFactory = _$GashaponRewardPublicViewToJson;
  Map<String, dynamic> toJson() => _$GashaponRewardPublicViewToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'gashapon_item')
  final GashaponItemPublicView gashaponItem;
  static const fromJsonFactory = _$GashaponRewardPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponRewardPublicView &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(gashaponItem) ^
      runtimeType.hashCode;
}

extension $GashaponRewardPublicViewExtension on GashaponRewardPublicView {
  GashaponRewardPublicView copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    GashaponItemPublicView? gashaponItem,
  }) {
    return GashaponRewardPublicView(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      gashaponItem: gashaponItem ?? this.gashaponItem,
    );
  }

  GashaponRewardPublicView copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<GashaponItemPublicView>? gashaponItem,
  }) {
    return GashaponRewardPublicView(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponRewardWithChancePercentage {
  const GashaponRewardWithChancePercentage({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.amount,
    required this.stockAmount,
    required this.gashaponItem,
    required this.gashaponMachine,
    required this.chancePercentage,
  });

  factory GashaponRewardWithChancePercentage.fromJson(
    Map<String, dynamic> json,
  ) => _$GashaponRewardWithChancePercentageFromJson(json);

  static const toJsonFactory = _$GashaponRewardWithChancePercentageToJson;
  Map<String, dynamic> toJson() =>
      _$GashaponRewardWithChancePercentageToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'amount')
  final int amount;
  @JsonKey(name: 'stock_amount')
  final int stockAmount;
  @JsonKey(name: 'gashapon_item')
  final GashaponItem gashaponItem;
  @JsonKey(name: 'gashapon_machine')
  final GashaponMachine gashaponMachine;
  @JsonKey(name: 'chance_percentage')
  final double chancePercentage;
  static const fromJsonFactory = _$GashaponRewardWithChancePercentageFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponRewardWithChancePercentage &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.amount, amount) ||
                const DeepCollectionEquality().equals(other.amount, amount)) &&
            (identical(other.stockAmount, stockAmount) ||
                const DeepCollectionEquality().equals(
                  other.stockAmount,
                  stockAmount,
                )) &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )) &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )) &&
            (identical(other.chancePercentage, chancePercentage) ||
                const DeepCollectionEquality().equals(
                  other.chancePercentage,
                  chancePercentage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(amount) ^
      const DeepCollectionEquality().hash(stockAmount) ^
      const DeepCollectionEquality().hash(gashaponItem) ^
      const DeepCollectionEquality().hash(gashaponMachine) ^
      const DeepCollectionEquality().hash(chancePercentage) ^
      runtimeType.hashCode;
}

extension $GashaponRewardWithChancePercentageExtension
    on GashaponRewardWithChancePercentage {
  GashaponRewardWithChancePercentage copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    int? amount,
    int? stockAmount,
    GashaponItem? gashaponItem,
    GashaponMachine? gashaponMachine,
    double? chancePercentage,
  }) {
    return GashaponRewardWithChancePercentage(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      amount: amount ?? this.amount,
      stockAmount: stockAmount ?? this.stockAmount,
      gashaponItem: gashaponItem ?? this.gashaponItem,
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
      chancePercentage: chancePercentage ?? this.chancePercentage,
    );
  }

  GashaponRewardWithChancePercentage copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<int>? amount,
    Wrapped<int>? stockAmount,
    Wrapped<GashaponItem>? gashaponItem,
    Wrapped<GashaponMachine>? gashaponMachine,
    Wrapped<double>? chancePercentage,
  }) {
    return GashaponRewardWithChancePercentage(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      amount: (amount != null ? amount.value : this.amount),
      stockAmount: (stockAmount != null ? stockAmount.value : this.stockAmount),
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
      chancePercentage: (chancePercentage != null
          ? chancePercentage.value
          : this.chancePercentage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GashaponRewardWithChancePercentagePublicView {
  const GashaponRewardWithChancePercentagePublicView({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.gashaponItem,
    required this.chancePercentage,
  });

  factory GashaponRewardWithChancePercentagePublicView.fromJson(
    Map<String, dynamic> json,
  ) => _$GashaponRewardWithChancePercentagePublicViewFromJson(json);

  static const toJsonFactory =
      _$GashaponRewardWithChancePercentagePublicViewToJson;
  Map<String, dynamic> toJson() =>
      _$GashaponRewardWithChancePercentagePublicViewToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'gashapon_item')
  final GashaponItemPublicView gashaponItem;
  @JsonKey(name: 'chance_percentage')
  final double chancePercentage;
  static const fromJsonFactory =
      _$GashaponRewardWithChancePercentagePublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GashaponRewardWithChancePercentagePublicView &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.gashaponItem, gashaponItem) ||
                const DeepCollectionEquality().equals(
                  other.gashaponItem,
                  gashaponItem,
                )) &&
            (identical(other.chancePercentage, chancePercentage) ||
                const DeepCollectionEquality().equals(
                  other.chancePercentage,
                  chancePercentage,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(gashaponItem) ^
      const DeepCollectionEquality().hash(chancePercentage) ^
      runtimeType.hashCode;
}

extension $GashaponRewardWithChancePercentagePublicViewExtension
    on GashaponRewardWithChancePercentagePublicView {
  GashaponRewardWithChancePercentagePublicView copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    GashaponItemPublicView? gashaponItem,
    double? chancePercentage,
  }) {
    return GashaponRewardWithChancePercentagePublicView(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      gashaponItem: gashaponItem ?? this.gashaponItem,
      chancePercentage: chancePercentage ?? this.chancePercentage,
    );
  }

  GashaponRewardWithChancePercentagePublicView copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<GashaponItemPublicView>? gashaponItem,
    Wrapped<double>? chancePercentage,
  }) {
    return GashaponRewardWithChancePercentagePublicView(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      gashaponItem: (gashaponItem != null
          ? gashaponItem.value
          : this.gashaponItem),
      chancePercentage: (chancePercentage != null
          ? chancePercentage.value
          : this.chancePercentage),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class GoogleBrowserSignIn {
  const GoogleBrowserSignIn({required this.code});

  factory GoogleBrowserSignIn.fromJson(Map<String, dynamic> json) =>
      _$GoogleBrowserSignInFromJson(json);

  static const toJsonFactory = _$GoogleBrowserSignInToJson;
  Map<String, dynamic> toJson() => _$GoogleBrowserSignInToJson(this);

  @JsonKey(name: 'code')
  final String code;
  static const fromJsonFactory = _$GoogleBrowserSignInFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GoogleBrowserSignIn &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^ runtimeType.hashCode;
}

extension $GoogleBrowserSignInExtension on GoogleBrowserSignIn {
  GoogleBrowserSignIn copyWith({String? code}) {
    return GoogleBrowserSignIn(code: code ?? this.code);
  }

  GoogleBrowserSignIn copyWithWrapped({Wrapped<String>? code}) {
    return GoogleBrowserSignIn(code: (code != null ? code.value : this.code));
  }
}

@JsonSerializable(explicitToJson: true)
class GoogleMobileSignIn {
  const GoogleMobileSignIn({required this.idToken});

  factory GoogleMobileSignIn.fromJson(Map<String, dynamic> json) =>
      _$GoogleMobileSignInFromJson(json);

  static const toJsonFactory = _$GoogleMobileSignInToJson;
  Map<String, dynamic> toJson() => _$GoogleMobileSignInToJson(this);

  @JsonKey(name: 'id_token')
  final String idToken;
  static const fromJsonFactory = _$GoogleMobileSignInFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GoogleMobileSignIn &&
            (identical(other.idToken, idToken) ||
                const DeepCollectionEquality().equals(other.idToken, idToken)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(idToken) ^ runtimeType.hashCode;
}

extension $GoogleMobileSignInExtension on GoogleMobileSignIn {
  GoogleMobileSignIn copyWith({String? idToken}) {
    return GoogleMobileSignIn(idToken: idToken ?? this.idToken);
  }

  GoogleMobileSignIn copyWithWrapped({Wrapped<String>? idToken}) {
    return GoogleMobileSignIn(
      idToken: (idToken != null ? idToken.value : this.idToken),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HTTPValidationError {
  const HTTPValidationError({this.detail});

  factory HTTPValidationError.fromJson(Map<String, dynamic> json) =>
      _$HTTPValidationErrorFromJson(json);

  static const toJsonFactory = _$HTTPValidationErrorToJson;
  Map<String, dynamic> toJson() => _$HTTPValidationErrorToJson(this);

  @JsonKey(name: 'detail', defaultValue: <ValidationError>[])
  final List<ValidationError>? detail;
  static const fromJsonFactory = _$HTTPValidationErrorFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HTTPValidationError &&
            (identical(other.detail, detail) ||
                const DeepCollectionEquality().equals(other.detail, detail)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(detail) ^ runtimeType.hashCode;
}

extension $HTTPValidationErrorExtension on HTTPValidationError {
  HTTPValidationError copyWith({List<ValidationError>? detail}) {
    return HTTPValidationError(detail: detail ?? this.detail);
  }

  HTTPValidationError copyWithWrapped({
    Wrapped<List<ValidationError>?>? detail,
  }) {
    return HTTPValidationError(
      detail: (detail != null ? detail.value : this.detail),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Highlight {
  const Highlight({
    required this.name,
    required this.link,
    required this.highlightType,
    required this.status,
    required this.startedDate,
    required this.endedDate,
    this.challenge,
    this.campaign,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory Highlight.fromJson(Map<String, dynamic> json) =>
      _$HighlightFromJson(json);

  static const toJsonFactory = _$HighlightToJson;
  Map<String, dynamic> toJson() => _$HighlightToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'link')
  final String link;
  @JsonKey(
    name: 'highlight_type',
    toJson: highlightHighlightTypeToJson,
    fromJson: highlightHighlightTypeFromJson,
  )
  final enums.HighlightHighlightType highlightType;
  @JsonKey(
    name: 'status',
    toJson: highlightStatusToJson,
    fromJson: highlightStatusFromJson,
  )
  final enums.HighlightStatus status;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(name: 'challenge')
  final dynamic challenge;
  @JsonKey(name: 'campaign')
  final dynamic campaign;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$HighlightFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Highlight &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.link, link) ||
                const DeepCollectionEquality().equals(other.link, link)) &&
            (identical(other.highlightType, highlightType) ||
                const DeepCollectionEquality().equals(
                  other.highlightType,
                  highlightType,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(
                  other.challenge,
                  challenge,
                )) &&
            (identical(other.campaign, campaign) ||
                const DeepCollectionEquality().equals(
                  other.campaign,
                  campaign,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(link) ^
      const DeepCollectionEquality().hash(highlightType) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(campaign) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $HighlightExtension on Highlight {
  Highlight copyWith({
    String? name,
    String? link,
    enums.HighlightHighlightType? highlightType,
    enums.HighlightStatus? status,
    DateTime? startedDate,
    DateTime? endedDate,
    dynamic challenge,
    dynamic campaign,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return Highlight(
      name: name ?? this.name,
      link: link ?? this.link,
      highlightType: highlightType ?? this.highlightType,
      status: status ?? this.status,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      challenge: challenge ?? this.challenge,
      campaign: campaign ?? this.campaign,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  Highlight copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? link,
    Wrapped<enums.HighlightHighlightType>? highlightType,
    Wrapped<enums.HighlightStatus>? status,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<dynamic>? challenge,
    Wrapped<dynamic>? campaign,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return Highlight(
      name: (name != null ? name.value : this.name),
      link: (link != null ? link.value : this.link),
      highlightType: (highlightType != null
          ? highlightType.value
          : this.highlightType),
      status: (status != null ? status.value : this.status),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      challenge: (challenge != null ? challenge.value : this.challenge),
      campaign: (campaign != null ? campaign.value : this.campaign),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class HighlightPublicView {
  const HighlightPublicView({
    required this.name,
    required this.link,
    required this.highlightType,
    required this.status,
    required this.startedDate,
    required this.endedDate,
    this.challenge,
    this.campaign,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory HighlightPublicView.fromJson(Map<String, dynamic> json) =>
      _$HighlightPublicViewFromJson(json);

  static const toJsonFactory = _$HighlightPublicViewToJson;
  Map<String, dynamic> toJson() => _$HighlightPublicViewToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'link')
  final String link;
  @JsonKey(
    name: 'highlight_type',
    toJson: highlightPublicViewHighlightTypeToJson,
    fromJson: highlightPublicViewHighlightTypeFromJson,
  )
  final enums.HighlightPublicViewHighlightType highlightType;
  @JsonKey(
    name: 'status',
    toJson: highlightPublicViewStatusToJson,
    fromJson: highlightPublicViewStatusFromJson,
  )
  final enums.HighlightPublicViewStatus status;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(name: 'challenge')
  final dynamic challenge;
  @JsonKey(name: 'campaign')
  final dynamic campaign;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$HighlightPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is HighlightPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.link, link) ||
                const DeepCollectionEquality().equals(other.link, link)) &&
            (identical(other.highlightType, highlightType) ||
                const DeepCollectionEquality().equals(
                  other.highlightType,
                  highlightType,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.challenge, challenge) ||
                const DeepCollectionEquality().equals(
                  other.challenge,
                  challenge,
                )) &&
            (identical(other.campaign, campaign) ||
                const DeepCollectionEquality().equals(
                  other.campaign,
                  campaign,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(link) ^
      const DeepCollectionEquality().hash(highlightType) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(challenge) ^
      const DeepCollectionEquality().hash(campaign) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $HighlightPublicViewExtension on HighlightPublicView {
  HighlightPublicView copyWith({
    String? name,
    String? link,
    enums.HighlightPublicViewHighlightType? highlightType,
    enums.HighlightPublicViewStatus? status,
    DateTime? startedDate,
    DateTime? endedDate,
    dynamic challenge,
    dynamic campaign,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return HighlightPublicView(
      name: name ?? this.name,
      link: link ?? this.link,
      highlightType: highlightType ?? this.highlightType,
      status: status ?? this.status,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      challenge: challenge ?? this.challenge,
      campaign: campaign ?? this.campaign,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  HighlightPublicView copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? link,
    Wrapped<enums.HighlightPublicViewHighlightType>? highlightType,
    Wrapped<enums.HighlightPublicViewStatus>? status,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<dynamic>? challenge,
    Wrapped<dynamic>? campaign,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return HighlightPublicView(
      name: (name != null ? name.value : this.name),
      link: (link != null ? link.value : this.link),
      highlightType: (highlightType != null
          ? highlightType.value
          : this.highlightType),
      status: (status != null ? status.value : this.status),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      challenge: (challenge != null ? challenge.value : this.challenge),
      campaign: (campaign != null ? campaign.value : this.campaign),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Introduction {
  const Introduction({
    required this.name,
    required this.mediaType,
    required this.startedDate,
    required this.endedDate,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory Introduction.fromJson(Map<String, dynamic> json) =>
      _$IntroductionFromJson(json);

  static const toJsonFactory = _$IntroductionToJson;
  Map<String, dynamic> toJson() => _$IntroductionToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(
    name: 'media_type',
    toJson: introductionMediaTypeToJson,
    fromJson: introductionMediaTypeFromJson,
  )
  final enums.IntroductionMediaType mediaType;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(
    name: 'status',
    toJson: introductionStatusToJson,
    fromJson: introductionStatusFromJson,
  )
  final enums.IntroductionStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$IntroductionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Introduction &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.mediaType, mediaType) ||
                const DeepCollectionEquality().equals(
                  other.mediaType,
                  mediaType,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(mediaType) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $IntroductionExtension on Introduction {
  Introduction copyWith({
    String? name,
    enums.IntroductionMediaType? mediaType,
    DateTime? startedDate,
    DateTime? endedDate,
    enums.IntroductionStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return Introduction(
      name: name ?? this.name,
      mediaType: mediaType ?? this.mediaType,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  Introduction copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<enums.IntroductionMediaType>? mediaType,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<enums.IntroductionStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return Introduction(
      name: (name != null ? name.value : this.name),
      mediaType: (mediaType != null ? mediaType.value : this.mediaType),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class LineSignIn {
  const LineSignIn({required this.code});

  factory LineSignIn.fromJson(Map<String, dynamic> json) =>
      _$LineSignInFromJson(json);

  static const toJsonFactory = _$LineSignInToJson;
  Map<String, dynamic> toJson() => _$LineSignInToJson(this);

  @JsonKey(name: 'code')
  final String code;
  static const fromJsonFactory = _$LineSignInFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is LineSignIn &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^ runtimeType.hashCode;
}

extension $LineSignInExtension on LineSignIn {
  LineSignIn copyWith({String? code}) {
    return LineSignIn(code: code ?? this.code);
  }

  LineSignIn copyWithWrapped({Wrapped<String>? code}) {
    return LineSignIn(code: (code != null ? code.value : this.code));
  }
}

@JsonSerializable(explicitToJson: true)
class Location {
  const Location({
    this.latitude,
    this.longitude,
    this.address,
    this.radius,
    this.locationUrl,
    this.provinces,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  static const toJsonFactory = _$LocationToJson;
  Map<String, dynamic> toJson() => _$LocationToJson(this);

  @JsonKey(name: 'latitude')
  final dynamic latitude;
  @JsonKey(name: 'longitude')
  final dynamic longitude;
  @JsonKey(name: 'address')
  final dynamic address;
  @JsonKey(name: 'radius')
  final dynamic radius;
  @JsonKey(name: 'location_url')
  final dynamic locationUrl;
  @JsonKey(name: 'provinces')
  final dynamic provinces;
  static const fromJsonFactory = _$LocationFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Location &&
            (identical(other.latitude, latitude) ||
                const DeepCollectionEquality().equals(
                  other.latitude,
                  latitude,
                )) &&
            (identical(other.longitude, longitude) ||
                const DeepCollectionEquality().equals(
                  other.longitude,
                  longitude,
                )) &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.radius, radius) ||
                const DeepCollectionEquality().equals(other.radius, radius)) &&
            (identical(other.locationUrl, locationUrl) ||
                const DeepCollectionEquality().equals(
                  other.locationUrl,
                  locationUrl,
                )) &&
            (identical(other.provinces, provinces) ||
                const DeepCollectionEquality().equals(
                  other.provinces,
                  provinces,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(latitude) ^
      const DeepCollectionEquality().hash(longitude) ^
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(radius) ^
      const DeepCollectionEquality().hash(locationUrl) ^
      const DeepCollectionEquality().hash(provinces) ^
      runtimeType.hashCode;
}

extension $LocationExtension on Location {
  Location copyWith({
    dynamic latitude,
    dynamic longitude,
    dynamic address,
    dynamic radius,
    dynamic locationUrl,
    dynamic provinces,
  }) {
    return Location(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      address: address ?? this.address,
      radius: radius ?? this.radius,
      locationUrl: locationUrl ?? this.locationUrl,
      provinces: provinces ?? this.provinces,
    );
  }

  Location copyWithWrapped({
    Wrapped<dynamic>? latitude,
    Wrapped<dynamic>? longitude,
    Wrapped<dynamic>? address,
    Wrapped<dynamic>? radius,
    Wrapped<dynamic>? locationUrl,
    Wrapped<dynamic>? provinces,
  }) {
    return Location(
      latitude: (latitude != null ? latitude.value : this.latitude),
      longitude: (longitude != null ? longitude.value : this.longitude),
      address: (address != null ? address.value : this.address),
      radius: (radius != null ? radius.value : this.radius),
      locationUrl: (locationUrl != null ? locationUrl.value : this.locationUrl),
      provinces: (provinces != null ? provinces.value : this.provinces),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Popup {
  const Popup({
    required this.name,
    required this.link,
    required this.status,
    required this.startedDate,
    required this.endedDate,
    required this.id,
    required this.createdDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory Popup.fromJson(Map<String, dynamic> json) => _$PopupFromJson(json);

  static const toJsonFactory = _$PopupToJson;
  Map<String, dynamic> toJson() => _$PopupToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'link')
  final String link;
  @JsonKey(
    name: 'status',
    toJson: popupStatusToJson,
    fromJson: popupStatusFromJson,
  )
  final enums.PopupStatus status;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$PopupFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Popup &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.link, link) ||
                const DeepCollectionEquality().equals(other.link, link)) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(link) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $PopupExtension on Popup {
  Popup copyWith({
    String? name,
    String? link,
    enums.PopupStatus? status,
    DateTime? startedDate,
    DateTime? endedDate,
    String? id,
    DateTime? createdDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return Popup(
      name: name ?? this.name,
      link: link ?? this.link,
      status: status ?? this.status,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  Popup copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? link,
    Wrapped<enums.PopupStatus>? status,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return Popup(
      name: (name != null ? name.value : this.name),
      link: (link != null ? link.value : this.link),
      status: (status != null ? status.value : this.status),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class PurchaseStatusResponse {
  const PurchaseStatusResponse({
    required this.ticketStatus,
    required this.paymentStatus,
  });

  factory PurchaseStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$PurchaseStatusResponseFromJson(json);

  static const toJsonFactory = _$PurchaseStatusResponseToJson;
  Map<String, dynamic> toJson() => _$PurchaseStatusResponseToJson(this);

  @JsonKey(
    name: 'ticket_status',
    toJson: purchaseStatusResponseTicketStatusToJson,
    fromJson: purchaseStatusResponseTicketStatusFromJson,
  )
  final enums.PurchaseStatusResponseTicketStatus ticketStatus;
  @JsonKey(
    name: 'payment_status',
    toJson: purchaseStatusResponsePaymentStatusToJson,
    fromJson: purchaseStatusResponsePaymentStatusFromJson,
  )
  final enums.PurchaseStatusResponsePaymentStatus paymentStatus;
  static const fromJsonFactory = _$PurchaseStatusResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is PurchaseStatusResponse &&
            (identical(other.ticketStatus, ticketStatus) ||
                const DeepCollectionEquality().equals(
                  other.ticketStatus,
                  ticketStatus,
                )) &&
            (identical(other.paymentStatus, paymentStatus) ||
                const DeepCollectionEquality().equals(
                  other.paymentStatus,
                  paymentStatus,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(ticketStatus) ^
      const DeepCollectionEquality().hash(paymentStatus) ^
      runtimeType.hashCode;
}

extension $PurchaseStatusResponseExtension on PurchaseStatusResponse {
  PurchaseStatusResponse copyWith({
    enums.PurchaseStatusResponseTicketStatus? ticketStatus,
    enums.PurchaseStatusResponsePaymentStatus? paymentStatus,
  }) {
    return PurchaseStatusResponse(
      ticketStatus: ticketStatus ?? this.ticketStatus,
      paymentStatus: paymentStatus ?? this.paymentStatus,
    );
  }

  PurchaseStatusResponse copyWithWrapped({
    Wrapped<enums.PurchaseStatusResponseTicketStatus>? ticketStatus,
    Wrapped<enums.PurchaseStatusResponsePaymentStatus>? paymentStatus,
  }) {
    return PurchaseStatusResponse(
      ticketStatus: (ticketStatus != null
          ? ticketStatus.value
          : this.ticketStatus),
      paymentStatus: (paymentStatus != null
          ? paymentStatus.value
          : this.paymentStatus),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class QrLocation {
  const QrLocation({
    required this.name,
    required this.description,
    required this.location,
    required this.shops,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory QrLocation.fromJson(Map<String, dynamic> json) =>
      _$QrLocationFromJson(json);

  static const toJsonFactory = _$QrLocationToJson;
  Map<String, dynamic> toJson() => _$QrLocationToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'location')
  final Location location;
  @JsonKey(name: 'shops', defaultValue: <ShopPublicView>[])
  final List<ShopPublicView> shops;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$QrLocationFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is QrLocation &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.shops, shops) ||
                const DeepCollectionEquality().equals(other.shops, shops)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(shops) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $QrLocationExtension on QrLocation {
  QrLocation copyWith({
    Object? name,
    Object? description,
    Location? location,
    List<ShopPublicView>? shops,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return QrLocation(
      name: name ?? this.name,
      description: description ?? this.description,
      location: location ?? this.location,
      shops: shops ?? this.shops,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  QrLocation copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<Location>? location,
    Wrapped<List<ShopPublicView>>? shops,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return QrLocation(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      location: (location != null ? location.value : this.location),
      shops: (shops != null ? shops.value : this.shops),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RecipientInfo {
  const RecipientInfo({
    required this.name,
    required this.phone,
    required this.address,
  });

  factory RecipientInfo.fromJson(Map<String, dynamic> json) =>
      _$RecipientInfoFromJson(json);

  static const toJsonFactory = _$RecipientInfoToJson;
  Map<String, dynamic> toJson() => _$RecipientInfoToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'phone')
  final String phone;
  @JsonKey(name: 'address')
  final Address address;
  static const fromJsonFactory = _$RecipientInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RecipientInfo &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(other.address, address)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(address) ^
      runtimeType.hashCode;
}

extension $RecipientInfoExtension on RecipientInfo {
  RecipientInfo copyWith({String? name, String? phone, Address? address}) {
    return RecipientInfo(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }

  RecipientInfo copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<String>? phone,
    Wrapped<Address>? address,
  }) {
    return RecipientInfo(
      name: (name != null ? name.value : this.name),
      phone: (phone != null ? phone.value : this.phone),
      address: (address != null ? address.value : this.address),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RedeemInfo {
  const RedeemInfo({required this.method, this.location});

  factory RedeemInfo.fromJson(Map<String, dynamic> json) =>
      _$RedeemInfoFromJson(json);

  static const toJsonFactory = _$RedeemInfoToJson;
  Map<String, dynamic> toJson() => _$RedeemInfoToJson(this);

  @JsonKey(
    name: 'method',
    toJson: redeemInfoMethodToJson,
    fromJson: redeemInfoMethodFromJson,
  )
  final enums.RedeemInfoMethod method;
  @JsonKey(name: 'location')
  final dynamic location;
  static const fromJsonFactory = _$RedeemInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RedeemInfo &&
            (identical(other.method, method) ||
                const DeepCollectionEquality().equals(other.method, method)) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(method) ^
      const DeepCollectionEquality().hash(location) ^
      runtimeType.hashCode;
}

extension $RedeemInfoExtension on RedeemInfo {
  RedeemInfo copyWith({enums.RedeemInfoMethod? method, dynamic location}) {
    return RedeemInfo(
      method: method ?? this.method,
      location: location ?? this.location,
    );
  }

  RedeemInfo copyWithWrapped({
    Wrapped<enums.RedeemInfoMethod>? method,
    Wrapped<dynamic>? location,
  }) {
    return RedeemInfo(
      method: (method != null ? method.value : this.method),
      location: (location != null ? location.value : this.location),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RedeemWithCode {
  const RedeemWithCode({required this.code});

  factory RedeemWithCode.fromJson(Map<String, dynamic> json) =>
      _$RedeemWithCodeFromJson(json);

  static const toJsonFactory = _$RedeemWithCodeToJson;
  Map<String, dynamic> toJson() => _$RedeemWithCodeToJson(this);

  @JsonKey(name: 'code')
  final String code;
  static const fromJsonFactory = _$RedeemWithCodeFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RedeemWithCode &&
            (identical(other.code, code) ||
                const DeepCollectionEquality().equals(other.code, code)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(code) ^ runtimeType.hashCode;
}

extension $RedeemWithCodeExtension on RedeemWithCode {
  RedeemWithCode copyWith({String? code}) {
    return RedeemWithCode(code: code ?? this.code);
  }

  RedeemWithCode copyWithWrapped({Wrapped<String>? code}) {
    return RedeemWithCode(code: (code != null ? code.value : this.code));
  }
}

@JsonSerializable(explicitToJson: true)
class RedeemWithScan {
  const RedeemWithScan({
    required this.type,
    required this.id,
    required this.token,
    this.referenceId,
  });

  factory RedeemWithScan.fromJson(Map<String, dynamic> json) =>
      _$RedeemWithScanFromJson(json);

  static const toJsonFactory = _$RedeemWithScanToJson;
  Map<String, dynamic> toJson() => _$RedeemWithScanToJson(this);

  @JsonKey(
    name: 'type',
    toJson: redeemWithScanTypeToJson,
    fromJson: redeemWithScanTypeFromJson,
  )
  final enums.RedeemWithScanType type;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'token')
  final String token;
  @JsonKey(name: 'reference_id')
  final dynamic referenceId;
  static const fromJsonFactory = _$RedeemWithScanFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RedeemWithScan &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)) &&
            (identical(other.referenceId, referenceId) ||
                const DeepCollectionEquality().equals(
                  other.referenceId,
                  referenceId,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(type) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(token) ^
      const DeepCollectionEquality().hash(referenceId) ^
      runtimeType.hashCode;
}

extension $RedeemWithScanExtension on RedeemWithScan {
  RedeemWithScan copyWith({
    enums.RedeemWithScanType? type,
    String? id,
    String? token,
    dynamic referenceId,
  }) {
    return RedeemWithScan(
      type: type ?? this.type,
      id: id ?? this.id,
      token: token ?? this.token,
      referenceId: referenceId ?? this.referenceId,
    );
  }

  RedeemWithScan copyWithWrapped({
    Wrapped<enums.RedeemWithScanType>? type,
    Wrapped<String>? id,
    Wrapped<String>? token,
    Wrapped<dynamic>? referenceId,
  }) {
    return RedeemWithScan(
      type: (type != null ? type.value : this.type),
      id: (id != null ? id.value : this.id),
      token: (token != null ? token.value : this.token),
      referenceId: (referenceId != null ? referenceId.value : this.referenceId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RefreshToken {
  const RefreshToken({required this.grantType, required this.refreshToken});

  factory RefreshToken.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenFromJson(json);

  static const toJsonFactory = _$RefreshTokenToJson;
  Map<String, dynamic> toJson() => _$RefreshTokenToJson(this);

  @JsonKey(name: 'grant_type')
  final String grantType;
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  static const fromJsonFactory = _$RefreshTokenFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RefreshToken &&
            (identical(other.grantType, grantType) ||
                const DeepCollectionEquality().equals(
                  other.grantType,
                  grantType,
                )) &&
            (identical(other.refreshToken, refreshToken) ||
                const DeepCollectionEquality().equals(
                  other.refreshToken,
                  refreshToken,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(grantType) ^
      const DeepCollectionEquality().hash(refreshToken) ^
      runtimeType.hashCode;
}

extension $RefreshTokenExtension on RefreshToken {
  RefreshToken copyWith({String? grantType, String? refreshToken}) {
    return RefreshToken(
      grantType: grantType ?? this.grantType,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }

  RefreshToken copyWithWrapped({
    Wrapped<String>? grantType,
    Wrapped<String>? refreshToken,
  }) {
    return RefreshToken(
      grantType: (grantType != null ? grantType.value : this.grantType),
      refreshToken: (refreshToken != null
          ? refreshToken.value
          : this.refreshToken),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RequestForgotPasswordEmail {
  const RequestForgotPasswordEmail({required this.email});

  factory RequestForgotPasswordEmail.fromJson(Map<String, dynamic> json) =>
      _$RequestForgotPasswordEmailFromJson(json);

  static const toJsonFactory = _$RequestForgotPasswordEmailToJson;
  Map<String, dynamic> toJson() => _$RequestForgotPasswordEmailToJson(this);

  @JsonKey(name: 'email')
  final String email;
  static const fromJsonFactory = _$RequestForgotPasswordEmailFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RequestForgotPasswordEmail &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(email) ^ runtimeType.hashCode;
}

extension $RequestForgotPasswordEmailExtension on RequestForgotPasswordEmail {
  RequestForgotPasswordEmail copyWith({String? email}) {
    return RequestForgotPasswordEmail(email: email ?? this.email);
  }

  RequestForgotPasswordEmail copyWithWrapped({Wrapped<String>? email}) {
    return RequestForgotPasswordEmail(
      email: (email != null ? email.value : this.email),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RequestOTP {
  const RequestOTP({required this.phone, required this.countryCode});

  factory RequestOTP.fromJson(Map<String, dynamic> json) =>
      _$RequestOTPFromJson(json);

  static const toJsonFactory = _$RequestOTPToJson;
  Map<String, dynamic> toJson() => _$RequestOTPToJson(this);

  @JsonKey(name: 'phone')
  final String phone;
  @JsonKey(name: 'country_code')
  final String countryCode;
  static const fromJsonFactory = _$RequestOTPFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RequestOTP &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      runtimeType.hashCode;
}

extension $RequestOTPExtension on RequestOTP {
  RequestOTP copyWith({String? phone, String? countryCode}) {
    return RequestOTP(
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
    );
  }

  RequestOTP copyWithWrapped({
    Wrapped<String>? phone,
    Wrapped<String>? countryCode,
  }) {
    return RequestOTP(
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RequestOTPResponse {
  const RequestOTPResponse({
    required this.requestId,
    required this.timeRemaining,
  });

  factory RequestOTPResponse.fromJson(Map<String, dynamic> json) =>
      _$RequestOTPResponseFromJson(json);

  static const toJsonFactory = _$RequestOTPResponseToJson;
  Map<String, dynamic> toJson() => _$RequestOTPResponseToJson(this);

  @JsonKey(name: 'request_id')
  final String requestId;
  @JsonKey(name: 'time_remaining')
  final int timeRemaining;
  static const fromJsonFactory = _$RequestOTPResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RequestOTPResponse &&
            (identical(other.requestId, requestId) ||
                const DeepCollectionEquality().equals(
                  other.requestId,
                  requestId,
                )) &&
            (identical(other.timeRemaining, timeRemaining) ||
                const DeepCollectionEquality().equals(
                  other.timeRemaining,
                  timeRemaining,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(requestId) ^
      const DeepCollectionEquality().hash(timeRemaining) ^
      runtimeType.hashCode;
}

extension $RequestOTPResponseExtension on RequestOTPResponse {
  RequestOTPResponse copyWith({String? requestId, int? timeRemaining}) {
    return RequestOTPResponse(
      requestId: requestId ?? this.requestId,
      timeRemaining: timeRemaining ?? this.timeRemaining,
    );
  }

  RequestOTPResponse copyWithWrapped({
    Wrapped<String>? requestId,
    Wrapped<int>? timeRemaining,
  }) {
    return RequestOTPResponse(
      requestId: (requestId != null ? requestId.value : this.requestId),
      timeRemaining: (timeRemaining != null
          ? timeRemaining.value
          : this.timeRemaining),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ResetBackOfficeUserPassword {
  const ResetBackOfficeUserPassword({required this.newPassword});

  factory ResetBackOfficeUserPassword.fromJson(Map<String, dynamic> json) =>
      _$ResetBackOfficeUserPasswordFromJson(json);

  static const toJsonFactory = _$ResetBackOfficeUserPasswordToJson;
  Map<String, dynamic> toJson() => _$ResetBackOfficeUserPasswordToJson(this);

  @JsonKey(name: 'new_password')
  final String newPassword;
  static const fromJsonFactory = _$ResetBackOfficeUserPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ResetBackOfficeUserPassword &&
            (identical(other.newPassword, newPassword) ||
                const DeepCollectionEquality().equals(
                  other.newPassword,
                  newPassword,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(newPassword) ^ runtimeType.hashCode;
}

extension $ResetBackOfficeUserPasswordExtension on ResetBackOfficeUserPassword {
  ResetBackOfficeUserPassword copyWith({String? newPassword}) {
    return ResetBackOfficeUserPassword(
      newPassword: newPassword ?? this.newPassword,
    );
  }

  ResetBackOfficeUserPassword copyWithWrapped({Wrapped<String>? newPassword}) {
    return ResetBackOfficeUserPassword(
      newPassword: (newPassword != null ? newPassword.value : this.newPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ResetPassword {
  const ResetPassword({required this.token, required this.newPassword});

  factory ResetPassword.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordFromJson(json);

  static const toJsonFactory = _$ResetPasswordToJson;
  Map<String, dynamic> toJson() => _$ResetPasswordToJson(this);

  @JsonKey(name: 'token')
  final String token;
  @JsonKey(name: 'new_password')
  final String newPassword;
  static const fromJsonFactory = _$ResetPasswordFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ResetPassword &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)) &&
            (identical(other.newPassword, newPassword) ||
                const DeepCollectionEquality().equals(
                  other.newPassword,
                  newPassword,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(token) ^
      const DeepCollectionEquality().hash(newPassword) ^
      runtimeType.hashCode;
}

extension $ResetPasswordExtension on ResetPassword {
  ResetPassword copyWith({String? token, String? newPassword}) {
    return ResetPassword(
      token: token ?? this.token,
      newPassword: newPassword ?? this.newPassword,
    );
  }

  ResetPassword copyWithWrapped({
    Wrapped<String>? token,
    Wrapped<String>? newPassword,
  }) {
    return ResetPassword(
      token: (token != null ? token.value : this.token),
      newPassword: (newPassword != null ? newPassword.value : this.newPassword),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class RewardTier {
  const RewardTier({
    required this.rankFromPercent,
    required this.rankToPercent,
    required this.rollAmount,
  });

  factory RewardTier.fromJson(Map<String, dynamic> json) =>
      _$RewardTierFromJson(json);

  static const toJsonFactory = _$RewardTierToJson;
  Map<String, dynamic> toJson() => _$RewardTierToJson(this);

  @JsonKey(name: 'rank_from_percent')
  final double rankFromPercent;
  @JsonKey(name: 'rank_to_percent')
  final double rankToPercent;
  @JsonKey(name: 'roll_amount')
  final int rollAmount;
  static const fromJsonFactory = _$RewardTierFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is RewardTier &&
            (identical(other.rankFromPercent, rankFromPercent) ||
                const DeepCollectionEquality().equals(
                  other.rankFromPercent,
                  rankFromPercent,
                )) &&
            (identical(other.rankToPercent, rankToPercent) ||
                const DeepCollectionEquality().equals(
                  other.rankToPercent,
                  rankToPercent,
                )) &&
            (identical(other.rollAmount, rollAmount) ||
                const DeepCollectionEquality().equals(
                  other.rollAmount,
                  rollAmount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(rankFromPercent) ^
      const DeepCollectionEquality().hash(rankToPercent) ^
      const DeepCollectionEquality().hash(rollAmount) ^
      runtimeType.hashCode;
}

extension $RewardTierExtension on RewardTier {
  RewardTier copyWith({
    double? rankFromPercent,
    double? rankToPercent,
    int? rollAmount,
  }) {
    return RewardTier(
      rankFromPercent: rankFromPercent ?? this.rankFromPercent,
      rankToPercent: rankToPercent ?? this.rankToPercent,
      rollAmount: rollAmount ?? this.rollAmount,
    );
  }

  RewardTier copyWithWrapped({
    Wrapped<double>? rankFromPercent,
    Wrapped<double>? rankToPercent,
    Wrapped<int>? rollAmount,
  }) {
    return RewardTier(
      rankFromPercent: (rankFromPercent != null
          ? rankFromPercent.value
          : this.rankFromPercent),
      rankToPercent: (rankToPercent != null
          ? rankToPercent.value
          : this.rankToPercent),
      rollAmount: (rollAmount != null ? rollAmount.value : this.rollAmount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ScanQrCampaignMissionBody {
  const ScanQrCampaignMissionBody({
    required this.qrLocationId,
    required this.latitude,
    required this.longitude,
  });

  factory ScanQrCampaignMissionBody.fromJson(Map<String, dynamic> json) =>
      _$ScanQrCampaignMissionBodyFromJson(json);

  static const toJsonFactory = _$ScanQrCampaignMissionBodyToJson;
  Map<String, dynamic> toJson() => _$ScanQrCampaignMissionBodyToJson(this);

  @JsonKey(name: 'qr_location_id')
  final String qrLocationId;
  @JsonKey(name: 'latitude')
  final double latitude;
  @JsonKey(name: 'longitude')
  final double longitude;
  static const fromJsonFactory = _$ScanQrCampaignMissionBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ScanQrCampaignMissionBody &&
            (identical(other.qrLocationId, qrLocationId) ||
                const DeepCollectionEquality().equals(
                  other.qrLocationId,
                  qrLocationId,
                )) &&
            (identical(other.latitude, latitude) ||
                const DeepCollectionEquality().equals(
                  other.latitude,
                  latitude,
                )) &&
            (identical(other.longitude, longitude) ||
                const DeepCollectionEquality().equals(
                  other.longitude,
                  longitude,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(qrLocationId) ^
      const DeepCollectionEquality().hash(latitude) ^
      const DeepCollectionEquality().hash(longitude) ^
      runtimeType.hashCode;
}

extension $ScanQrCampaignMissionBodyExtension on ScanQrCampaignMissionBody {
  ScanQrCampaignMissionBody copyWith({
    String? qrLocationId,
    double? latitude,
    double? longitude,
  }) {
    return ScanQrCampaignMissionBody(
      qrLocationId: qrLocationId ?? this.qrLocationId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  ScanQrCampaignMissionBody copyWithWrapped({
    Wrapped<String>? qrLocationId,
    Wrapped<double>? latitude,
    Wrapped<double>? longitude,
  }) {
    return ScanQrCampaignMissionBody(
      qrLocationId: (qrLocationId != null
          ? qrLocationId.value
          : this.qrLocationId),
      latitude: (latitude != null ? latitude.value : this.latitude),
      longitude: (longitude != null ? longitude.value : this.longitude),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShippingInfo {
  const ShippingInfo({
    required this.orderId,
    required this.recipientInfo,
    required this.status,
    this.shippedDate,
    this.provider,
    this.trackingNumber,
    required this.updatedDate,
    this.updatedBy,
  });

  factory ShippingInfo.fromJson(Map<String, dynamic> json) =>
      _$ShippingInfoFromJson(json);

  static const toJsonFactory = _$ShippingInfoToJson;
  Map<String, dynamic> toJson() => _$ShippingInfoToJson(this);

  @JsonKey(name: 'order_id')
  final String orderId;
  @JsonKey(name: 'recipient_info')
  final RecipientInfo recipientInfo;
  @JsonKey(
    name: 'status',
    toJson: shippingInfoStatusToJson,
    fromJson: shippingInfoStatusFromJson,
  )
  final enums.ShippingInfoStatus status;
  @JsonKey(name: 'shipped_date')
  final dynamic shippedDate;
  @JsonKey(name: 'provider')
  final dynamic provider;
  @JsonKey(name: 'tracking_number')
  final dynamic trackingNumber;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'updated_by')
  final dynamic updatedBy;
  static const fromJsonFactory = _$ShippingInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShippingInfo &&
            (identical(other.orderId, orderId) ||
                const DeepCollectionEquality().equals(
                  other.orderId,
                  orderId,
                )) &&
            (identical(other.recipientInfo, recipientInfo) ||
                const DeepCollectionEquality().equals(
                  other.recipientInfo,
                  recipientInfo,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.shippedDate, shippedDate) ||
                const DeepCollectionEquality().equals(
                  other.shippedDate,
                  shippedDate,
                )) &&
            (identical(other.provider, provider) ||
                const DeepCollectionEquality().equals(
                  other.provider,
                  provider,
                )) &&
            (identical(other.trackingNumber, trackingNumber) ||
                const DeepCollectionEquality().equals(
                  other.trackingNumber,
                  trackingNumber,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(orderId) ^
      const DeepCollectionEquality().hash(recipientInfo) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(shippedDate) ^
      const DeepCollectionEquality().hash(provider) ^
      const DeepCollectionEquality().hash(trackingNumber) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $ShippingInfoExtension on ShippingInfo {
  ShippingInfo copyWith({
    String? orderId,
    RecipientInfo? recipientInfo,
    enums.ShippingInfoStatus? status,
    dynamic shippedDate,
    dynamic provider,
    dynamic trackingNumber,
    DateTime? updatedDate,
    dynamic updatedBy,
  }) {
    return ShippingInfo(
      orderId: orderId ?? this.orderId,
      recipientInfo: recipientInfo ?? this.recipientInfo,
      status: status ?? this.status,
      shippedDate: shippedDate ?? this.shippedDate,
      provider: provider ?? this.provider,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      updatedDate: updatedDate ?? this.updatedDate,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  ShippingInfo copyWithWrapped({
    Wrapped<String>? orderId,
    Wrapped<RecipientInfo>? recipientInfo,
    Wrapped<enums.ShippingInfoStatus>? status,
    Wrapped<dynamic>? shippedDate,
    Wrapped<dynamic>? provider,
    Wrapped<dynamic>? trackingNumber,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? updatedBy,
  }) {
    return ShippingInfo(
      orderId: (orderId != null ? orderId.value : this.orderId),
      recipientInfo: (recipientInfo != null
          ? recipientInfo.value
          : this.recipientInfo),
      status: (status != null ? status.value : this.status),
      shippedDate: (shippedDate != null ? shippedDate.value : this.shippedDate),
      provider: (provider != null ? provider.value : this.provider),
      trackingNumber: (trackingNumber != null
          ? trackingNumber.value
          : this.trackingNumber),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Shop {
  const Shop({
    required this.name,
    required this.description,
    required this.categories,
    required this.status,
    required this.socialMedias,
    this.location,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory Shop.fromJson(Map<String, dynamic> json) => _$ShopFromJson(json);

  static const toJsonFactory = _$ShopToJson;
  Map<String, dynamic> toJson() => _$ShopToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'categories',
    toJson: shopCategoriesListToJson,
    fromJson: shopCategoriesListFromJson,
  )
  final List<enums.ShopCategories> categories;
  @JsonKey(
    name: 'status',
    toJson: shopStatusToJson,
    fromJson: shopStatusFromJson,
  )
  final enums.ShopStatus status;
  @JsonKey(name: 'social_medias', defaultValue: <SocialMedia>[])
  final List<SocialMedia> socialMedias;
  @JsonKey(name: 'location')
  final dynamic location;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$ShopFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Shop &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.categories, categories) ||
                const DeepCollectionEquality().equals(
                  other.categories,
                  categories,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.socialMedias, socialMedias) ||
                const DeepCollectionEquality().equals(
                  other.socialMedias,
                  socialMedias,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(categories) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(socialMedias) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $ShopExtension on Shop {
  Shop copyWith({
    Object? name,
    Object? description,
    List<enums.ShopCategories>? categories,
    enums.ShopStatus? status,
    List<SocialMedia>? socialMedias,
    dynamic location,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return Shop(
      name: name ?? this.name,
      description: description ?? this.description,
      categories: categories ?? this.categories,
      status: status ?? this.status,
      socialMedias: socialMedias ?? this.socialMedias,
      location: location ?? this.location,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  Shop copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<List<enums.ShopCategories>>? categories,
    Wrapped<enums.ShopStatus>? status,
    Wrapped<List<SocialMedia>>? socialMedias,
    Wrapped<dynamic>? location,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return Shop(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      categories: (categories != null ? categories.value : this.categories),
      status: (status != null ? status.value : this.status),
      socialMedias: (socialMedias != null
          ? socialMedias.value
          : this.socialMedias),
      location: (location != null ? location.value : this.location),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopItem {
  const ShopItem({
    required this.name,
    required this.description,
    required this.stockAmount,
    required this.point,
    required this.carbonPoint,
    required this.purchaseLimit,
    required this.deliveryMethod,
    this.redeemInfo,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.shop,
    required this.createdBy,
    required this.updatedBy,
  });

  factory ShopItem.fromJson(Map<String, dynamic> json) =>
      _$ShopItemFromJson(json);

  static const toJsonFactory = _$ShopItemToJson;
  Map<String, dynamic> toJson() => _$ShopItemToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'stock_amount')
  final int stockAmount;
  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  @JsonKey(name: 'purchase_limit')
  final int purchaseLimit;
  @JsonKey(name: 'delivery_method')
  final String deliveryMethod;
  @JsonKey(name: 'redeem_info')
  final dynamic redeemInfo;
  @JsonKey(
    name: 'status',
    toJson: shopItemStatusToJson,
    fromJson: shopItemStatusFromJson,
  )
  final enums.ShopItemStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'shop')
  final Shop shop;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$ShopItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopItem &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.stockAmount, stockAmount) ||
                const DeepCollectionEquality().equals(
                  other.stockAmount,
                  stockAmount,
                )) &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                const DeepCollectionEquality().equals(
                  other.purchaseLimit,
                  purchaseLimit,
                )) &&
            (identical(other.deliveryMethod, deliveryMethod) ||
                const DeepCollectionEquality().equals(
                  other.deliveryMethod,
                  deliveryMethod,
                )) &&
            (identical(other.redeemInfo, redeemInfo) ||
                const DeepCollectionEquality().equals(
                  other.redeemInfo,
                  redeemInfo,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.shop, shop) ||
                const DeepCollectionEquality().equals(other.shop, shop)) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(stockAmount) ^
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      const DeepCollectionEquality().hash(purchaseLimit) ^
      const DeepCollectionEquality().hash(deliveryMethod) ^
      const DeepCollectionEquality().hash(redeemInfo) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(shop) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $ShopItemExtension on ShopItem {
  ShopItem copyWith({
    Object? name,
    Object? description,
    int? stockAmount,
    int? point,
    double? carbonPoint,
    int? purchaseLimit,
    String? deliveryMethod,
    dynamic redeemInfo,
    enums.ShopItemStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    Shop? shop,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return ShopItem(
      name: name ?? this.name,
      description: description ?? this.description,
      stockAmount: stockAmount ?? this.stockAmount,
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
      purchaseLimit: purchaseLimit ?? this.purchaseLimit,
      deliveryMethod: deliveryMethod ?? this.deliveryMethod,
      redeemInfo: redeemInfo ?? this.redeemInfo,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      shop: shop ?? this.shop,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  ShopItem copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<int>? stockAmount,
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
    Wrapped<int>? purchaseLimit,
    Wrapped<String>? deliveryMethod,
    Wrapped<dynamic>? redeemInfo,
    Wrapped<enums.ShopItemStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<Shop>? shop,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return ShopItem(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      stockAmount: (stockAmount != null ? stockAmount.value : this.stockAmount),
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
      purchaseLimit: (purchaseLimit != null
          ? purchaseLimit.value
          : this.purchaseLimit),
      deliveryMethod: (deliveryMethod != null
          ? deliveryMethod.value
          : this.deliveryMethod),
      redeemInfo: (redeemInfo != null ? redeemInfo.value : this.redeemInfo),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      shop: (shop != null ? shop.value : this.shop),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopItemListItem {
  const ShopItemListItem({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.name,
  });

  factory ShopItemListItem.fromJson(Map<String, dynamic> json) =>
      _$ShopItemListItemFromJson(json);

  static const toJsonFactory = _$ShopItemListItemToJson;
  Map<String, dynamic> toJson() => _$ShopItemListItemToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'name')
  final Map<String, dynamic> name;
  static const fromJsonFactory = _$ShopItemListItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopItemListItem &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(name) ^
      runtimeType.hashCode;
}

extension $ShopItemListItemExtension on ShopItemListItem {
  ShopItemListItem copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    Map<String, dynamic>? name,
  }) {
    return ShopItemListItem(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      name: name ?? this.name,
    );
  }

  ShopItemListItem copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<Map<String, dynamic>>? name,
  }) {
    return ShopItemListItem(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      name: (name != null ? name.value : this.name),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopItemPublicView {
  const ShopItemPublicView({
    required this.name,
    required this.description,
    required this.stockAmount,
    required this.point,
    required this.carbonPoint,
    required this.purchaseLimit,
    required this.deliveryMethod,
    this.redeemInfo,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory ShopItemPublicView.fromJson(Map<String, dynamic> json) =>
      _$ShopItemPublicViewFromJson(json);

  static const toJsonFactory = _$ShopItemPublicViewToJson;
  Map<String, dynamic> toJson() => _$ShopItemPublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(name: 'stock_amount')
  final int stockAmount;
  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  @JsonKey(name: 'purchase_limit')
  final int purchaseLimit;
  @JsonKey(name: 'delivery_method')
  final String deliveryMethod;
  @JsonKey(name: 'redeem_info')
  final dynamic redeemInfo;
  @JsonKey(
    name: 'status',
    toJson: shopItemPublicViewStatusToJson,
    fromJson: shopItemPublicViewStatusFromJson,
  )
  final enums.ShopItemPublicViewStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$ShopItemPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopItemPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.stockAmount, stockAmount) ||
                const DeepCollectionEquality().equals(
                  other.stockAmount,
                  stockAmount,
                )) &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                const DeepCollectionEquality().equals(
                  other.purchaseLimit,
                  purchaseLimit,
                )) &&
            (identical(other.deliveryMethod, deliveryMethod) ||
                const DeepCollectionEquality().equals(
                  other.deliveryMethod,
                  deliveryMethod,
                )) &&
            (identical(other.redeemInfo, redeemInfo) ||
                const DeepCollectionEquality().equals(
                  other.redeemInfo,
                  redeemInfo,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(stockAmount) ^
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      const DeepCollectionEquality().hash(purchaseLimit) ^
      const DeepCollectionEquality().hash(deliveryMethod) ^
      const DeepCollectionEquality().hash(redeemInfo) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $ShopItemPublicViewExtension on ShopItemPublicView {
  ShopItemPublicView copyWith({
    Object? name,
    Object? description,
    int? stockAmount,
    int? point,
    double? carbonPoint,
    int? purchaseLimit,
    String? deliveryMethod,
    dynamic redeemInfo,
    enums.ShopItemPublicViewStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return ShopItemPublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      stockAmount: stockAmount ?? this.stockAmount,
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
      purchaseLimit: purchaseLimit ?? this.purchaseLimit,
      deliveryMethod: deliveryMethod ?? this.deliveryMethod,
      redeemInfo: redeemInfo ?? this.redeemInfo,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  ShopItemPublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<int>? stockAmount,
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
    Wrapped<int>? purchaseLimit,
    Wrapped<String>? deliveryMethod,
    Wrapped<dynamic>? redeemInfo,
    Wrapped<enums.ShopItemPublicViewStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return ShopItemPublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      stockAmount: (stockAmount != null ? stockAmount.value : this.stockAmount),
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
      purchaseLimit: (purchaseLimit != null
          ? purchaseLimit.value
          : this.purchaseLimit),
      deliveryMethod: (deliveryMethod != null
          ? deliveryMethod.value
          : this.deliveryMethod),
      redeemInfo: (redeemInfo != null ? redeemInfo.value : this.redeemInfo),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopItemSnapshot {
  const ShopItemSnapshot({
    required this.name,
    required this.description,
    required this.point,
    required this.carbonPoint,
  });

  factory ShopItemSnapshot.fromJson(Map<String, dynamic> json) =>
      _$ShopItemSnapshotFromJson(json);

  static const toJsonFactory = _$ShopItemSnapshotToJson;
  Map<String, dynamic> toJson() => _$ShopItemSnapshotToJson(this);

  @JsonKey(name: 'name')
  final Map<String, dynamic> name;
  @JsonKey(name: 'description')
  final Map<String, dynamic> description;
  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  static const fromJsonFactory = _$ShopItemSnapshotFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopItemSnapshot &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      runtimeType.hashCode;
}

extension $ShopItemSnapshotExtension on ShopItemSnapshot {
  ShopItemSnapshot copyWith({
    Map<String, dynamic>? name,
    Map<String, dynamic>? description,
    int? point,
    double? carbonPoint,
  }) {
    return ShopItemSnapshot(
      name: name ?? this.name,
      description: description ?? this.description,
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
    );
  }

  ShopItemSnapshot copyWithWrapped({
    Wrapped<Map<String, dynamic>>? name,
    Wrapped<Map<String, dynamic>>? description,
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
  }) {
    return ShopItemSnapshot(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopPublicView {
  const ShopPublicView({
    required this.name,
    required this.description,
    required this.categories,
    required this.status,
    required this.socialMedias,
    this.location,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.hasShopItemCatalog,
  });

  factory ShopPublicView.fromJson(Map<String, dynamic> json) =>
      _$ShopPublicViewFromJson(json);

  static const toJsonFactory = _$ShopPublicViewToJson;
  Map<String, dynamic> toJson() => _$ShopPublicViewToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'categories',
    toJson: shopPublicViewCategoriesListToJson,
    fromJson: shopPublicViewCategoriesListFromJson,
  )
  final List<enums.ShopPublicViewCategories> categories;
  @JsonKey(
    name: 'status',
    toJson: shopPublicViewStatusToJson,
    fromJson: shopPublicViewStatusFromJson,
  )
  final enums.ShopPublicViewStatus status;
  @JsonKey(name: 'social_medias', defaultValue: <SocialMedia>[])
  final List<SocialMedia> socialMedias;
  @JsonKey(name: 'location')
  final dynamic location;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'has_shop_item_catalog', defaultValue: false)
  final bool? hasShopItemCatalog;
  static const fromJsonFactory = _$ShopPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.categories, categories) ||
                const DeepCollectionEquality().equals(
                  other.categories,
                  categories,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.socialMedias, socialMedias) ||
                const DeepCollectionEquality().equals(
                  other.socialMedias,
                  socialMedias,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.hasShopItemCatalog, hasShopItemCatalog) ||
                const DeepCollectionEquality().equals(
                  other.hasShopItemCatalog,
                  hasShopItemCatalog,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(categories) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(socialMedias) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(hasShopItemCatalog) ^
      runtimeType.hashCode;
}

extension $ShopPublicViewExtension on ShopPublicView {
  ShopPublicView copyWith({
    Object? name,
    Object? description,
    List<enums.ShopPublicViewCategories>? categories,
    enums.ShopPublicViewStatus? status,
    List<SocialMedia>? socialMedias,
    dynamic location,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    bool? hasShopItemCatalog,
  }) {
    return ShopPublicView(
      name: name ?? this.name,
      description: description ?? this.description,
      categories: categories ?? this.categories,
      status: status ?? this.status,
      socialMedias: socialMedias ?? this.socialMedias,
      location: location ?? this.location,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      hasShopItemCatalog: hasShopItemCatalog ?? this.hasShopItemCatalog,
    );
  }

  ShopPublicView copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<List<enums.ShopPublicViewCategories>>? categories,
    Wrapped<enums.ShopPublicViewStatus>? status,
    Wrapped<List<SocialMedia>>? socialMedias,
    Wrapped<dynamic>? location,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<bool?>? hasShopItemCatalog,
  }) {
    return ShopPublicView(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      categories: (categories != null ? categories.value : this.categories),
      status: (status != null ? status.value : this.status),
      socialMedias: (socialMedias != null
          ? socialMedias.value
          : this.socialMedias),
      location: (location != null ? location.value : this.location),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      hasShopItemCatalog: (hasShopItemCatalog != null
          ? hasShopItemCatalog.value
          : this.hasShopItemCatalog),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopUserRole {
  const ShopUserRole({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.role,
    required this.backOfficeUser,
  });

  factory ShopUserRole.fromJson(Map<String, dynamic> json) =>
      _$ShopUserRoleFromJson(json);

  static const toJsonFactory = _$ShopUserRoleToJson;
  Map<String, dynamic> toJson() => _$ShopUserRoleToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(
    name: 'role',
    toJson: shopUserRoleRoleToJson,
    fromJson: shopUserRoleRoleFromJson,
  )
  final enums.ShopUserRoleRole role;
  @JsonKey(name: 'back_office_user')
  final BackOfficeUser backOfficeUser;
  static const fromJsonFactory = _$ShopUserRoleFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopUserRole &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.role, role) ||
                const DeepCollectionEquality().equals(other.role, role)) &&
            (identical(other.backOfficeUser, backOfficeUser) ||
                const DeepCollectionEquality().equals(
                  other.backOfficeUser,
                  backOfficeUser,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(role) ^
      const DeepCollectionEquality().hash(backOfficeUser) ^
      runtimeType.hashCode;
}

extension $ShopUserRoleExtension on ShopUserRole {
  ShopUserRole copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    enums.ShopUserRoleRole? role,
    BackOfficeUser? backOfficeUser,
  }) {
    return ShopUserRole(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      role: role ?? this.role,
      backOfficeUser: backOfficeUser ?? this.backOfficeUser,
    );
  }

  ShopUserRole copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<enums.ShopUserRoleRole>? role,
    Wrapped<BackOfficeUser>? backOfficeUser,
  }) {
    return ShopUserRole(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      role: (role != null ? role.value : this.role),
      backOfficeUser: (backOfficeUser != null
          ? backOfficeUser.value
          : this.backOfficeUser),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ShopWithRoles {
  const ShopWithRoles({
    required this.name,
    required this.description,
    required this.categories,
    required this.status,
    required this.socialMedias,
    this.location,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
    required this.roles,
  });

  factory ShopWithRoles.fromJson(Map<String, dynamic> json) =>
      _$ShopWithRolesFromJson(json);

  static const toJsonFactory = _$ShopWithRolesToJson;
  Map<String, dynamic> toJson() => _$ShopWithRolesToJson(this);

  @JsonKey(name: 'name')
  final Object name;
  @JsonKey(name: 'description')
  final Object description;
  @JsonKey(
    name: 'categories',
    toJson: shopWithRolesCategoriesListToJson,
    fromJson: shopWithRolesCategoriesListFromJson,
  )
  final List<enums.ShopWithRolesCategories> categories;
  @JsonKey(
    name: 'status',
    toJson: shopWithRolesStatusToJson,
    fromJson: shopWithRolesStatusFromJson,
  )
  final enums.ShopWithRolesStatus status;
  @JsonKey(name: 'social_medias', defaultValue: <SocialMedia>[])
  final List<SocialMedia> socialMedias;
  @JsonKey(name: 'location')
  final dynamic location;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  @JsonKey(
    name: 'roles',
    toJson: shopWithRolesRolesListToJson,
    fromJson: shopWithRolesRolesListFromJson,
  )
  final List<enums.ShopWithRolesRoles> roles;
  static const fromJsonFactory = _$ShopWithRolesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ShopWithRoles &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.description, description) ||
                const DeepCollectionEquality().equals(
                  other.description,
                  description,
                )) &&
            (identical(other.categories, categories) ||
                const DeepCollectionEquality().equals(
                  other.categories,
                  categories,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.socialMedias, socialMedias) ||
                const DeepCollectionEquality().equals(
                  other.socialMedias,
                  socialMedias,
                )) &&
            (identical(other.location, location) ||
                const DeepCollectionEquality().equals(
                  other.location,
                  location,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )) &&
            (identical(other.roles, roles) ||
                const DeepCollectionEquality().equals(other.roles, roles)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(description) ^
      const DeepCollectionEquality().hash(categories) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(socialMedias) ^
      const DeepCollectionEquality().hash(location) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      const DeepCollectionEquality().hash(roles) ^
      runtimeType.hashCode;
}

extension $ShopWithRolesExtension on ShopWithRoles {
  ShopWithRoles copyWith({
    Object? name,
    Object? description,
    List<enums.ShopWithRolesCategories>? categories,
    enums.ShopWithRolesStatus? status,
    List<SocialMedia>? socialMedias,
    dynamic location,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
    List<enums.ShopWithRolesRoles>? roles,
  }) {
    return ShopWithRoles(
      name: name ?? this.name,
      description: description ?? this.description,
      categories: categories ?? this.categories,
      status: status ?? this.status,
      socialMedias: socialMedias ?? this.socialMedias,
      location: location ?? this.location,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      roles: roles ?? this.roles,
    );
  }

  ShopWithRoles copyWithWrapped({
    Wrapped<Object>? name,
    Wrapped<Object>? description,
    Wrapped<List<enums.ShopWithRolesCategories>>? categories,
    Wrapped<enums.ShopWithRolesStatus>? status,
    Wrapped<List<SocialMedia>>? socialMedias,
    Wrapped<dynamic>? location,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
    Wrapped<List<enums.ShopWithRolesRoles>>? roles,
  }) {
    return ShopWithRoles(
      name: (name != null ? name.value : this.name),
      description: (description != null ? description.value : this.description),
      categories: (categories != null ? categories.value : this.categories),
      status: (status != null ? status.value : this.status),
      socialMedias: (socialMedias != null
          ? socialMedias.value
          : this.socialMedias),
      location: (location != null ? location.value : this.location),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
      roles: (roles != null ? roles.value : this.roles),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SignIn {
  const SignIn({required this.username, required this.password});

  factory SignIn.fromJson(Map<String, dynamic> json) => _$SignInFromJson(json);

  static const toJsonFactory = _$SignInToJson;
  Map<String, dynamic> toJson() => _$SignInToJson(this);

  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'password')
  final String password;
  static const fromJsonFactory = _$SignInFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SignIn &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(password) ^
      runtimeType.hashCode;
}

extension $SignInExtension on SignIn {
  SignIn copyWith({String? username, String? password}) {
    return SignIn(
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }

  SignIn copyWithWrapped({
    Wrapped<String>? username,
    Wrapped<String>? password,
  }) {
    return SignIn(
      username: (username != null ? username.value : this.username),
      password: (password != null ? password.value : this.password),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SignInResponse {
  const SignInResponse({
    required this.accessToken,
    required this.accessTokenExpires,
    required this.refreshToken,
    required this.refreshTokenExpires,
    required this.userInfo,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) =>
      _$SignInResponseFromJson(json);

  static const toJsonFactory = _$SignInResponseToJson;
  Map<String, dynamic> toJson() => _$SignInResponseToJson(this);

  @JsonKey(name: 'access_token')
  final String accessToken;
  @JsonKey(name: 'access_token_expires')
  final DateTime accessTokenExpires;
  @JsonKey(name: 'refresh_token')
  final String refreshToken;
  @JsonKey(name: 'refresh_token_expires')
  final DateTime refreshTokenExpires;
  @JsonKey(name: 'user_info')
  final User userInfo;
  static const fromJsonFactory = _$SignInResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SignInResponse &&
            (identical(other.accessToken, accessToken) ||
                const DeepCollectionEquality().equals(
                  other.accessToken,
                  accessToken,
                )) &&
            (identical(other.accessTokenExpires, accessTokenExpires) ||
                const DeepCollectionEquality().equals(
                  other.accessTokenExpires,
                  accessTokenExpires,
                )) &&
            (identical(other.refreshToken, refreshToken) ||
                const DeepCollectionEquality().equals(
                  other.refreshToken,
                  refreshToken,
                )) &&
            (identical(other.refreshTokenExpires, refreshTokenExpires) ||
                const DeepCollectionEquality().equals(
                  other.refreshTokenExpires,
                  refreshTokenExpires,
                )) &&
            (identical(other.userInfo, userInfo) ||
                const DeepCollectionEquality().equals(
                  other.userInfo,
                  userInfo,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(accessToken) ^
      const DeepCollectionEquality().hash(accessTokenExpires) ^
      const DeepCollectionEquality().hash(refreshToken) ^
      const DeepCollectionEquality().hash(refreshTokenExpires) ^
      const DeepCollectionEquality().hash(userInfo) ^
      runtimeType.hashCode;
}

extension $SignInResponseExtension on SignInResponse {
  SignInResponse copyWith({
    String? accessToken,
    DateTime? accessTokenExpires,
    String? refreshToken,
    DateTime? refreshTokenExpires,
    User? userInfo,
  }) {
    return SignInResponse(
      accessToken: accessToken ?? this.accessToken,
      accessTokenExpires: accessTokenExpires ?? this.accessTokenExpires,
      refreshToken: refreshToken ?? this.refreshToken,
      refreshTokenExpires: refreshTokenExpires ?? this.refreshTokenExpires,
      userInfo: userInfo ?? this.userInfo,
    );
  }

  SignInResponse copyWithWrapped({
    Wrapped<String>? accessToken,
    Wrapped<DateTime>? accessTokenExpires,
    Wrapped<String>? refreshToken,
    Wrapped<DateTime>? refreshTokenExpires,
    Wrapped<User>? userInfo,
  }) {
    return SignInResponse(
      accessToken: (accessToken != null ? accessToken.value : this.accessToken),
      accessTokenExpires: (accessTokenExpires != null
          ? accessTokenExpires.value
          : this.accessTokenExpires),
      refreshToken: (refreshToken != null
          ? refreshToken.value
          : this.refreshToken),
      refreshTokenExpires: (refreshTokenExpires != null
          ? refreshTokenExpires.value
          : this.refreshTokenExpires),
      userInfo: (userInfo != null ? userInfo.value : this.userInfo),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SignUp {
  const SignUp({
    required this.username,
    required this.password,
    this.phone,
    this.countryCode,
    required this.email,
    this.firstName,
    this.lastName,
    this.birthdate,
    this.gender,
    this.address,
  });

  factory SignUp.fromJson(Map<String, dynamic> json) => _$SignUpFromJson(json);

  static const toJsonFactory = _$SignUpToJson;
  Map<String, dynamic> toJson() => _$SignUpToJson(this);

  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'password')
  final String password;
  @JsonKey(name: 'phone')
  final dynamic phone;
  @JsonKey(name: 'country_code')
  final dynamic countryCode;
  @JsonKey(name: 'email')
  final String email;
  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'birthdate')
  final dynamic birthdate;
  @JsonKey(name: 'gender')
  final dynamic gender;
  @JsonKey(name: 'address')
  final dynamic address;
  static const fromJsonFactory = _$SignUpFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SignUp &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.password, password) ||
                const DeepCollectionEquality().equals(
                  other.password,
                  password,
                )) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.birthdate, birthdate) ||
                const DeepCollectionEquality().equals(
                  other.birthdate,
                  birthdate,
                )) &&
            (identical(other.gender, gender) ||
                const DeepCollectionEquality().equals(other.gender, gender)) &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(other.address, address)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(password) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(birthdate) ^
      const DeepCollectionEquality().hash(gender) ^
      const DeepCollectionEquality().hash(address) ^
      runtimeType.hashCode;
}

extension $SignUpExtension on SignUp {
  SignUp copyWith({
    String? username,
    String? password,
    dynamic phone,
    dynamic countryCode,
    String? email,
    dynamic firstName,
    dynamic lastName,
    dynamic birthdate,
    dynamic gender,
    dynamic address,
  }) {
    return SignUp(
      username: username ?? this.username,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      address: address ?? this.address,
    );
  }

  SignUp copyWithWrapped({
    Wrapped<String>? username,
    Wrapped<String>? password,
    Wrapped<dynamic>? phone,
    Wrapped<dynamic>? countryCode,
    Wrapped<String>? email,
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<dynamic>? birthdate,
    Wrapped<dynamic>? gender,
    Wrapped<dynamic>? address,
  }) {
    return SignUp(
      username: (username != null ? username.value : this.username),
      password: (password != null ? password.value : this.password),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      email: (email != null ? email.value : this.email),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      birthdate: (birthdate != null ? birthdate.value : this.birthdate),
      gender: (gender != null ? gender.value : this.gender),
      address: (address != null ? address.value : this.address),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SocialMedia {
  const SocialMedia({
    required this.type,
    required this.name,
    required this.url,
  });

  factory SocialMedia.fromJson(Map<String, dynamic> json) =>
      _$SocialMediaFromJson(json);

  static const toJsonFactory = _$SocialMediaToJson;
  Map<String, dynamic> toJson() => _$SocialMediaToJson(this);

  @JsonKey(
    name: 'type',
    toJson: socialMediaTypeToJson,
    fromJson: socialMediaTypeFromJson,
  )
  final enums.SocialMediaType type;
  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'url')
  final String url;
  static const fromJsonFactory = _$SocialMediaFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SocialMedia &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.url, url) ||
                const DeepCollectionEquality().equals(other.url, url)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(type) ^
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(url) ^
      runtimeType.hashCode;
}

extension $SocialMediaExtension on SocialMedia {
  SocialMedia copyWith({
    enums.SocialMediaType? type,
    String? name,
    String? url,
  }) {
    return SocialMedia(
      type: type ?? this.type,
      name: name ?? this.name,
      url: url ?? this.url,
    );
  }

  SocialMedia copyWithWrapped({
    Wrapped<enums.SocialMediaType>? type,
    Wrapped<String>? name,
    Wrapped<String>? url,
  }) {
    return SocialMedia(
      type: (type != null ? type.value : this.type),
      name: (name != null ? name.value : this.name),
      url: (url != null ? url.value : this.url),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class StepMission {
  const StepMission({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.type,
    required this.targetSteps,
    required this.rewardPoint,
    this.startedDate,
    this.endedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory StepMission.fromJson(Map<String, dynamic> json) =>
      _$StepMissionFromJson(json);

  static const toJsonFactory = _$StepMissionToJson;
  Map<String, dynamic> toJson() => _$StepMissionToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'type')
  final String type;
  @JsonKey(name: 'target_steps')
  final int targetSteps;
  @JsonKey(name: 'reward_point')
  final int rewardPoint;
  @JsonKey(name: 'started_date')
  final dynamic startedDate;
  @JsonKey(name: 'ended_date')
  final dynamic endedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$StepMissionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is StepMission &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)) &&
            (identical(other.targetSteps, targetSteps) ||
                const DeepCollectionEquality().equals(
                  other.targetSteps,
                  targetSteps,
                )) &&
            (identical(other.rewardPoint, rewardPoint) ||
                const DeepCollectionEquality().equals(
                  other.rewardPoint,
                  rewardPoint,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(type) ^
      const DeepCollectionEquality().hash(targetSteps) ^
      const DeepCollectionEquality().hash(rewardPoint) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $StepMissionExtension on StepMission {
  StepMission copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? type,
    int? targetSteps,
    int? rewardPoint,
    dynamic startedDate,
    dynamic endedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return StepMission(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      type: type ?? this.type,
      targetSteps: targetSteps ?? this.targetSteps,
      rewardPoint: rewardPoint ?? this.rewardPoint,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  StepMission copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? type,
    Wrapped<int>? targetSteps,
    Wrapped<int>? rewardPoint,
    Wrapped<dynamic>? startedDate,
    Wrapped<dynamic>? endedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return StepMission(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      type: (type != null ? type.value : this.type),
      targetSteps: (targetSteps != null ? targetSteps.value : this.targetSteps),
      rewardPoint: (rewardPoint != null ? rewardPoint.value : this.rewardPoint),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class StepTransaction {
  const StepTransaction({
    required this.id,
    required this.steps,
    required this.speed,
    required this.sourceId,
    required this.caloriesBurned,
    required this.distanceMeters,
    required this.carbonFootprint,
    required this.startedDate,
    required this.endedDate,
    this.isBackdated,
  });

  factory StepTransaction.fromJson(Map<String, dynamic> json) =>
      _$StepTransactionFromJson(json);

  static const toJsonFactory = _$StepTransactionToJson;
  Map<String, dynamic> toJson() => _$StepTransactionToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'steps')
  final int steps;
  @JsonKey(name: 'speed')
  final double speed;
  @JsonKey(name: 'source_id')
  final String sourceId;
  @JsonKey(name: 'calories_burned')
  final double caloriesBurned;
  @JsonKey(name: 'distance_meters')
  final double distanceMeters;
  @JsonKey(name: 'carbon_footprint')
  final double carbonFootprint;
  @JsonKey(name: 'started_date')
  final DateTime startedDate;
  @JsonKey(name: 'ended_date')
  final DateTime endedDate;
  @JsonKey(name: 'is_backdated')
  final dynamic isBackdated;
  static const fromJsonFactory = _$StepTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is StepTransaction &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.steps, steps) ||
                const DeepCollectionEquality().equals(other.steps, steps)) &&
            (identical(other.speed, speed) ||
                const DeepCollectionEquality().equals(other.speed, speed)) &&
            (identical(other.sourceId, sourceId) ||
                const DeepCollectionEquality().equals(
                  other.sourceId,
                  sourceId,
                )) &&
            (identical(other.caloriesBurned, caloriesBurned) ||
                const DeepCollectionEquality().equals(
                  other.caloriesBurned,
                  caloriesBurned,
                )) &&
            (identical(other.distanceMeters, distanceMeters) ||
                const DeepCollectionEquality().equals(
                  other.distanceMeters,
                  distanceMeters,
                )) &&
            (identical(other.carbonFootprint, carbonFootprint) ||
                const DeepCollectionEquality().equals(
                  other.carbonFootprint,
                  carbonFootprint,
                )) &&
            (identical(other.startedDate, startedDate) ||
                const DeepCollectionEquality().equals(
                  other.startedDate,
                  startedDate,
                )) &&
            (identical(other.endedDate, endedDate) ||
                const DeepCollectionEquality().equals(
                  other.endedDate,
                  endedDate,
                )) &&
            (identical(other.isBackdated, isBackdated) ||
                const DeepCollectionEquality().equals(
                  other.isBackdated,
                  isBackdated,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(steps) ^
      const DeepCollectionEquality().hash(speed) ^
      const DeepCollectionEquality().hash(sourceId) ^
      const DeepCollectionEquality().hash(caloriesBurned) ^
      const DeepCollectionEquality().hash(distanceMeters) ^
      const DeepCollectionEquality().hash(carbonFootprint) ^
      const DeepCollectionEquality().hash(startedDate) ^
      const DeepCollectionEquality().hash(endedDate) ^
      const DeepCollectionEquality().hash(isBackdated) ^
      runtimeType.hashCode;
}

extension $StepTransactionExtension on StepTransaction {
  StepTransaction copyWith({
    String? id,
    int? steps,
    double? speed,
    String? sourceId,
    double? caloriesBurned,
    double? distanceMeters,
    double? carbonFootprint,
    DateTime? startedDate,
    DateTime? endedDate,
    dynamic isBackdated,
  }) {
    return StepTransaction(
      id: id ?? this.id,
      steps: steps ?? this.steps,
      speed: speed ?? this.speed,
      sourceId: sourceId ?? this.sourceId,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      carbonFootprint: carbonFootprint ?? this.carbonFootprint,
      startedDate: startedDate ?? this.startedDate,
      endedDate: endedDate ?? this.endedDate,
      isBackdated: isBackdated ?? this.isBackdated,
    );
  }

  StepTransaction copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<int>? steps,
    Wrapped<double>? speed,
    Wrapped<String>? sourceId,
    Wrapped<double>? caloriesBurned,
    Wrapped<double>? distanceMeters,
    Wrapped<double>? carbonFootprint,
    Wrapped<DateTime>? startedDate,
    Wrapped<DateTime>? endedDate,
    Wrapped<dynamic>? isBackdated,
  }) {
    return StepTransaction(
      id: (id != null ? id.value : this.id),
      steps: (steps != null ? steps.value : this.steps),
      speed: (speed != null ? speed.value : this.speed),
      sourceId: (sourceId != null ? sourceId.value : this.sourceId),
      caloriesBurned: (caloriesBurned != null
          ? caloriesBurned.value
          : this.caloriesBurned),
      distanceMeters: (distanceMeters != null
          ? distanceMeters.value
          : this.distanceMeters),
      carbonFootprint: (carbonFootprint != null
          ? carbonFootprint.value
          : this.carbonFootprint),
      startedDate: (startedDate != null ? startedDate.value : this.startedDate),
      endedDate: (endedDate != null ? endedDate.value : this.endedDate),
      isBackdated: (isBackdated != null ? isBackdated.value : this.isBackdated),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class SubmitAnswerCampaignMissionBody {
  const SubmitAnswerCampaignMissionBody({required this.answer});

  factory SubmitAnswerCampaignMissionBody.fromJson(Map<String, dynamic> json) =>
      _$SubmitAnswerCampaignMissionBodyFromJson(json);

  static const toJsonFactory = _$SubmitAnswerCampaignMissionBodyToJson;
  Map<String, dynamic> toJson() =>
      _$SubmitAnswerCampaignMissionBodyToJson(this);

  @JsonKey(name: 'answer')
  final String answer;
  static const fromJsonFactory = _$SubmitAnswerCampaignMissionBodyFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is SubmitAnswerCampaignMissionBody &&
            (identical(other.answer, answer) ||
                const DeepCollectionEquality().equals(other.answer, answer)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(answer) ^ runtimeType.hashCode;
}

extension $SubmitAnswerCampaignMissionBodyExtension
    on SubmitAnswerCampaignMissionBody {
  SubmitAnswerCampaignMissionBody copyWith({String? answer}) {
    return SubmitAnswerCampaignMissionBody(answer: answer ?? this.answer);
  }

  SubmitAnswerCampaignMissionBody copyWithWrapped({Wrapped<String>? answer}) {
    return SubmitAnswerCampaignMissionBody(
      answer: (answer != null ? answer.value : this.answer),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Tag {
  const Tag({
    required this.name,
    required this.tagType,
    required this.status,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory Tag.fromJson(Map<String, dynamic> json) => _$TagFromJson(json);

  static const toJsonFactory = _$TagToJson;
  Map<String, dynamic> toJson() => _$TagToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(
    name: 'tag_type',
    toJson: tagTagTypeToJson,
    fromJson: tagTagTypeFromJson,
  )
  final enums.TagTagType tagType;
  @JsonKey(name: 'status', toJson: tagStatusToJson, fromJson: tagStatusFromJson)
  final enums.TagStatus status;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$TagFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Tag &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.tagType, tagType) ||
                const DeepCollectionEquality().equals(
                  other.tagType,
                  tagType,
                )) &&
            (identical(other.status, status) ||
                const DeepCollectionEquality().equals(other.status, status)) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(tagType) ^
      const DeepCollectionEquality().hash(status) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $TagExtension on Tag {
  Tag copyWith({
    String? name,
    enums.TagTagType? tagType,
    enums.TagStatus? status,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return Tag(
      name: name ?? this.name,
      tagType: tagType ?? this.tagType,
      status: status ?? this.status,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  Tag copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<enums.TagTagType>? tagType,
    Wrapped<enums.TagStatus>? status,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return Tag(
      name: (name != null ? name.value : this.name),
      tagType: (tagType != null ? tagType.value : this.tagType),
      status: (status != null ? status.value : this.status),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TagPublicView {
  const TagPublicView({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.name,
  });

  factory TagPublicView.fromJson(Map<String, dynamic> json) =>
      _$TagPublicViewFromJson(json);

  static const toJsonFactory = _$TagPublicViewToJson;
  Map<String, dynamic> toJson() => _$TagPublicViewToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'name')
  final String name;
  static const fromJsonFactory = _$TagPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TagPublicView &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(name) ^
      runtimeType.hashCode;
}

extension $TagPublicViewExtension on TagPublicView {
  TagPublicView copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? name,
  }) {
    return TagPublicView(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      name: name ?? this.name,
    );
  }

  TagPublicView copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? name,
  }) {
    return TagPublicView(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      name: (name != null ? name.value : this.name),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TeamPublicView {
  const TeamPublicView({
    required this.name,
    required this.memberLimit,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory TeamPublicView.fromJson(Map<String, dynamic> json) =>
      _$TeamPublicViewFromJson(json);

  static const toJsonFactory = _$TeamPublicViewToJson;
  Map<String, dynamic> toJson() => _$TeamPublicViewToJson(this);

  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'member_limit')
  final int memberLimit;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$TeamPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TeamPublicView &&
            (identical(other.name, name) ||
                const DeepCollectionEquality().equals(other.name, name)) &&
            (identical(other.memberLimit, memberLimit) ||
                const DeepCollectionEquality().equals(
                  other.memberLimit,
                  memberLimit,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(name) ^
      const DeepCollectionEquality().hash(memberLimit) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $TeamPublicViewExtension on TeamPublicView {
  TeamPublicView copyWith({
    String? name,
    int? memberLimit,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return TeamPublicView(
      name: name ?? this.name,
      memberLimit: memberLimit ?? this.memberLimit,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  TeamPublicView copyWithWrapped({
    Wrapped<String>? name,
    Wrapped<int>? memberLimit,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return TeamPublicView(
      name: (name != null ? name.value : this.name),
      memberLimit: (memberLimit != null ? memberLimit.value : this.memberLimit),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TermAndCondition {
  const TermAndCondition({
    required this.content,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.createdBy,
    required this.updatedBy,
  });

  factory TermAndCondition.fromJson(Map<String, dynamic> json) =>
      _$TermAndConditionFromJson(json);

  static const toJsonFactory = _$TermAndConditionToJson;
  Map<String, dynamic> toJson() => _$TermAndConditionToJson(this);

  @JsonKey(name: 'content')
  final String content;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'created_by')
  final BackOfficeUser createdBy;
  @JsonKey(name: 'updated_by')
  final BackOfficeUser updatedBy;
  static const fromJsonFactory = _$TermAndConditionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TermAndCondition &&
            (identical(other.content, content) ||
                const DeepCollectionEquality().equals(
                  other.content,
                  content,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.createdBy, createdBy) ||
                const DeepCollectionEquality().equals(
                  other.createdBy,
                  createdBy,
                )) &&
            (identical(other.updatedBy, updatedBy) ||
                const DeepCollectionEquality().equals(
                  other.updatedBy,
                  updatedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(content) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(createdBy) ^
      const DeepCollectionEquality().hash(updatedBy) ^
      runtimeType.hashCode;
}

extension $TermAndConditionExtension on TermAndCondition {
  TermAndCondition copyWith({
    String? content,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    BackOfficeUser? createdBy,
    BackOfficeUser? updatedBy,
  }) {
    return TermAndCondition(
      content: content ?? this.content,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  TermAndCondition copyWithWrapped({
    Wrapped<String>? content,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<BackOfficeUser>? createdBy,
    Wrapped<BackOfficeUser>? updatedBy,
  }) {
    return TermAndCondition(
      content: (content != null ? content.value : this.content),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      createdBy: (createdBy != null ? createdBy.value : this.createdBy),
      updatedBy: (updatedBy != null ? updatedBy.value : this.updatedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class TermAndConditionPublicView {
  const TermAndConditionPublicView({
    required this.content,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
  });

  factory TermAndConditionPublicView.fromJson(Map<String, dynamic> json) =>
      _$TermAndConditionPublicViewFromJson(json);

  static const toJsonFactory = _$TermAndConditionPublicViewToJson;
  Map<String, dynamic> toJson() => _$TermAndConditionPublicViewToJson(this);

  @JsonKey(name: 'content')
  final String content;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  static const fromJsonFactory = _$TermAndConditionPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TermAndConditionPublicView &&
            (identical(other.content, content) ||
                const DeepCollectionEquality().equals(
                  other.content,
                  content,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(content) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      runtimeType.hashCode;
}

extension $TermAndConditionPublicViewExtension on TermAndConditionPublicView {
  TermAndConditionPublicView copyWith({
    String? content,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
  }) {
    return TermAndConditionPublicView(
      content: content ?? this.content,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
    );
  }

  TermAndConditionPublicView copyWithWrapped({
    Wrapped<String>? content,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
  }) {
    return TermAndConditionPublicView(
      content: (content != null ? content.value : this.content),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UpdateBackOfficeUserInfo {
  const UpdateBackOfficeUserInfo({
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
    this.countryCode,
    required this.roles,
  });

  factory UpdateBackOfficeUserInfo.fromJson(Map<String, dynamic> json) =>
      _$UpdateBackOfficeUserInfoFromJson(json);

  static const toJsonFactory = _$UpdateBackOfficeUserInfoToJson;
  Map<String, dynamic> toJson() => _$UpdateBackOfficeUserInfoToJson(this);

  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'email')
  final dynamic email;
  @JsonKey(name: 'phone')
  final dynamic phone;
  @JsonKey(name: 'country_code')
  final dynamic countryCode;
  @JsonKey(
    name: 'roles',
    toJson: updateBackOfficeUserInfoRolesListToJson,
    fromJson: updateBackOfficeUserInfoRolesListFromJson,
  )
  final List<enums.UpdateBackOfficeUserInfoRoles> roles;
  static const fromJsonFactory = _$UpdateBackOfficeUserInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UpdateBackOfficeUserInfo &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.roles, roles) ||
                const DeepCollectionEquality().equals(other.roles, roles)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(roles) ^
      runtimeType.hashCode;
}

extension $UpdateBackOfficeUserInfoExtension on UpdateBackOfficeUserInfo {
  UpdateBackOfficeUserInfo copyWith({
    dynamic firstName,
    dynamic lastName,
    dynamic email,
    dynamic phone,
    dynamic countryCode,
    List<enums.UpdateBackOfficeUserInfoRoles>? roles,
  }) {
    return UpdateBackOfficeUserInfo(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      roles: roles ?? this.roles,
    );
  }

  UpdateBackOfficeUserInfo copyWithWrapped({
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<dynamic>? email,
    Wrapped<dynamic>? phone,
    Wrapped<dynamic>? countryCode,
    Wrapped<List<enums.UpdateBackOfficeUserInfoRoles>>? roles,
  }) {
    return UpdateBackOfficeUserInfo(
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      email: (email != null ? email.value : this.email),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      roles: (roles != null ? roles.value : this.roles),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UpdateGashaponReward {
  const UpdateGashaponReward({required this.amount, required this.stockAmount});

  factory UpdateGashaponReward.fromJson(Map<String, dynamic> json) =>
      _$UpdateGashaponRewardFromJson(json);

  static const toJsonFactory = _$UpdateGashaponRewardToJson;
  Map<String, dynamic> toJson() => _$UpdateGashaponRewardToJson(this);

  @JsonKey(name: 'amount')
  final int amount;
  @JsonKey(name: 'stock_amount')
  final int stockAmount;
  static const fromJsonFactory = _$UpdateGashaponRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UpdateGashaponReward &&
            (identical(other.amount, amount) ||
                const DeepCollectionEquality().equals(other.amount, amount)) &&
            (identical(other.stockAmount, stockAmount) ||
                const DeepCollectionEquality().equals(
                  other.stockAmount,
                  stockAmount,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(amount) ^
      const DeepCollectionEquality().hash(stockAmount) ^
      runtimeType.hashCode;
}

extension $UpdateGashaponRewardExtension on UpdateGashaponReward {
  UpdateGashaponReward copyWith({int? amount, int? stockAmount}) {
    return UpdateGashaponReward(
      amount: amount ?? this.amount,
      stockAmount: stockAmount ?? this.stockAmount,
    );
  }

  UpdateGashaponReward copyWithWrapped({
    Wrapped<int>? amount,
    Wrapped<int>? stockAmount,
  }) {
    return UpdateGashaponReward(
      amount: (amount != null ? amount.value : this.amount),
      stockAmount: (stockAmount != null ? stockAmount.value : this.stockAmount),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UpdateUserDisplayBadges {
  const UpdateUserDisplayBadges({this.badgeIds});

  factory UpdateUserDisplayBadges.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserDisplayBadgesFromJson(json);

  static const toJsonFactory = _$UpdateUserDisplayBadgesToJson;
  Map<String, dynamic> toJson() => _$UpdateUserDisplayBadgesToJson(this);

  @JsonKey(name: 'badge_ids', defaultValue: <String>[])
  final List<String>? badgeIds;
  static const fromJsonFactory = _$UpdateUserDisplayBadgesFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UpdateUserDisplayBadges &&
            (identical(other.badgeIds, badgeIds) ||
                const DeepCollectionEquality().equals(
                  other.badgeIds,
                  badgeIds,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(badgeIds) ^ runtimeType.hashCode;
}

extension $UpdateUserDisplayBadgesExtension on UpdateUserDisplayBadges {
  UpdateUserDisplayBadges copyWith({List<String>? badgeIds}) {
    return UpdateUserDisplayBadges(badgeIds: badgeIds ?? this.badgeIds);
  }

  UpdateUserDisplayBadges copyWithWrapped({Wrapped<List<String>?>? badgeIds}) {
    return UpdateUserDisplayBadges(
      badgeIds: (badgeIds != null ? badgeIds.value : this.badgeIds),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UpdateUserDisplayTag {
  const UpdateUserDisplayTag({required this.tagId});

  factory UpdateUserDisplayTag.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserDisplayTagFromJson(json);

  static const toJsonFactory = _$UpdateUserDisplayTagToJson;
  Map<String, dynamic> toJson() => _$UpdateUserDisplayTagToJson(this);

  @JsonKey(name: 'tag_id')
  final String tagId;
  static const fromJsonFactory = _$UpdateUserDisplayTagFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UpdateUserDisplayTag &&
            (identical(other.tagId, tagId) ||
                const DeepCollectionEquality().equals(other.tagId, tagId)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(tagId) ^ runtimeType.hashCode;
}

extension $UpdateUserDisplayTagExtension on UpdateUserDisplayTag {
  UpdateUserDisplayTag copyWith({String? tagId}) {
    return UpdateUserDisplayTag(tagId: tagId ?? this.tagId);
  }

  UpdateUserDisplayTag copyWithWrapped({Wrapped<String>? tagId}) {
    return UpdateUserDisplayTag(
      tagId: (tagId != null ? tagId.value : this.tagId),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UpdateUserInfo {
  const UpdateUserInfo({
    required this.username,
    required this.phone,
    required this.countryCode,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.birthdate,
    required this.gender,
    required this.address,
  });

  factory UpdateUserInfo.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserInfoFromJson(json);

  static const toJsonFactory = _$UpdateUserInfoToJson;
  Map<String, dynamic> toJson() => _$UpdateUserInfoToJson(this);

  @JsonKey(name: 'username')
  final String username;
  @JsonKey(name: 'phone')
  final String phone;
  @JsonKey(name: 'country_code')
  final String countryCode;
  @JsonKey(name: 'email')
  final String email;
  @JsonKey(name: 'first_name')
  final String firstName;
  @JsonKey(name: 'last_name')
  final String lastName;
  @JsonKey(name: 'birthdate', toJson: _dateToJson)
  final DateTime birthdate;
  @JsonKey(name: 'gender')
  final String gender;
  @JsonKey(name: 'address')
  final Address address;
  static const fromJsonFactory = _$UpdateUserInfoFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UpdateUserInfo &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.birthdate, birthdate) ||
                const DeepCollectionEquality().equals(
                  other.birthdate,
                  birthdate,
                )) &&
            (identical(other.gender, gender) ||
                const DeepCollectionEquality().equals(other.gender, gender)) &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(other.address, address)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(birthdate) ^
      const DeepCollectionEquality().hash(gender) ^
      const DeepCollectionEquality().hash(address) ^
      runtimeType.hashCode;
}

extension $UpdateUserInfoExtension on UpdateUserInfo {
  UpdateUserInfo copyWith({
    String? username,
    String? phone,
    String? countryCode,
    String? email,
    String? firstName,
    String? lastName,
    DateTime? birthdate,
    String? gender,
    Address? address,
  }) {
    return UpdateUserInfo(
      username: username ?? this.username,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthdate: birthdate ?? this.birthdate,
      gender: gender ?? this.gender,
      address: address ?? this.address,
    );
  }

  UpdateUserInfo copyWithWrapped({
    Wrapped<String>? username,
    Wrapped<String>? phone,
    Wrapped<String>? countryCode,
    Wrapped<String>? email,
    Wrapped<String>? firstName,
    Wrapped<String>? lastName,
    Wrapped<DateTime>? birthdate,
    Wrapped<String>? gender,
    Wrapped<Address>? address,
  }) {
    return UpdateUserInfo(
      username: (username != null ? username.value : this.username),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      email: (email != null ? email.value : this.email),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      birthdate: (birthdate != null ? birthdate.value : this.birthdate),
      gender: (gender != null ? gender.value : this.gender),
      address: (address != null ? address.value : this.address),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class User {
  const User({
    this.username,
    this.firstName,
    this.lastName,
    required this.isActive,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.address,
    this.phone,
    this.countryCode,
    required this.email,
    this.gender,
    this.birthdate,
    required this.wallet,
    required this.healthTracker,
    required this.isCompletedSignup,
    required this.isVerify,
    required this.lastLoginDate,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  static const toJsonFactory = _$UserToJson;
  Map<String, dynamic> toJson() => _$UserToJson(this);

  @JsonKey(name: 'username')
  final dynamic username;
  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'address')
  final dynamic address;
  @JsonKey(name: 'phone')
  final dynamic phone;
  @JsonKey(name: 'country_code')
  final dynamic countryCode;
  @JsonKey(name: 'email')
  final String email;
  @JsonKey(name: 'gender')
  final dynamic gender;
  @JsonKey(name: 'birthdate')
  final dynamic birthdate;
  @JsonKey(name: 'wallet')
  final String wallet;
  @JsonKey(name: 'health_tracker')
  final String healthTracker;
  @JsonKey(name: 'is_completed_signup')
  final bool isCompletedSignup;
  @JsonKey(name: 'is_verify')
  final bool isVerify;
  @JsonKey(name: 'last_login_date')
  final DateTime lastLoginDate;
  static const fromJsonFactory = _$UserFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is User &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.isActive, isActive) ||
                const DeepCollectionEquality().equals(
                  other.isActive,
                  isActive,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.gender, gender) ||
                const DeepCollectionEquality().equals(other.gender, gender)) &&
            (identical(other.birthdate, birthdate) ||
                const DeepCollectionEquality().equals(
                  other.birthdate,
                  birthdate,
                )) &&
            (identical(other.wallet, wallet) ||
                const DeepCollectionEquality().equals(other.wallet, wallet)) &&
            (identical(other.healthTracker, healthTracker) ||
                const DeepCollectionEquality().equals(
                  other.healthTracker,
                  healthTracker,
                )) &&
            (identical(other.isCompletedSignup, isCompletedSignup) ||
                const DeepCollectionEquality().equals(
                  other.isCompletedSignup,
                  isCompletedSignup,
                )) &&
            (identical(other.isVerify, isVerify) ||
                const DeepCollectionEquality().equals(
                  other.isVerify,
                  isVerify,
                )) &&
            (identical(other.lastLoginDate, lastLoginDate) ||
                const DeepCollectionEquality().equals(
                  other.lastLoginDate,
                  lastLoginDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(isActive) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(gender) ^
      const DeepCollectionEquality().hash(birthdate) ^
      const DeepCollectionEquality().hash(wallet) ^
      const DeepCollectionEquality().hash(healthTracker) ^
      const DeepCollectionEquality().hash(isCompletedSignup) ^
      const DeepCollectionEquality().hash(isVerify) ^
      const DeepCollectionEquality().hash(lastLoginDate) ^
      runtimeType.hashCode;
}

extension $UserExtension on User {
  User copyWith({
    dynamic username,
    dynamic firstName,
    dynamic lastName,
    bool? isActive,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic address,
    dynamic phone,
    dynamic countryCode,
    String? email,
    dynamic gender,
    dynamic birthdate,
    String? wallet,
    String? healthTracker,
    bool? isCompletedSignup,
    bool? isVerify,
    DateTime? lastLoginDate,
  }) {
    return User(
      username: username ?? this.username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      isActive: isActive ?? this.isActive,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      birthdate: birthdate ?? this.birthdate,
      wallet: wallet ?? this.wallet,
      healthTracker: healthTracker ?? this.healthTracker,
      isCompletedSignup: isCompletedSignup ?? this.isCompletedSignup,
      isVerify: isVerify ?? this.isVerify,
      lastLoginDate: lastLoginDate ?? this.lastLoginDate,
    );
  }

  User copyWithWrapped({
    Wrapped<dynamic>? username,
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<bool>? isActive,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? address,
    Wrapped<dynamic>? phone,
    Wrapped<dynamic>? countryCode,
    Wrapped<String>? email,
    Wrapped<dynamic>? gender,
    Wrapped<dynamic>? birthdate,
    Wrapped<String>? wallet,
    Wrapped<String>? healthTracker,
    Wrapped<bool>? isCompletedSignup,
    Wrapped<bool>? isVerify,
    Wrapped<DateTime>? lastLoginDate,
  }) {
    return User(
      username: (username != null ? username.value : this.username),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      isActive: (isActive != null ? isActive.value : this.isActive),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      address: (address != null ? address.value : this.address),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      email: (email != null ? email.value : this.email),
      gender: (gender != null ? gender.value : this.gender),
      birthdate: (birthdate != null ? birthdate.value : this.birthdate),
      wallet: (wallet != null ? wallet.value : this.wallet),
      healthTracker: (healthTracker != null
          ? healthTracker.value
          : this.healthTracker),
      isCompletedSignup: (isCompletedSignup != null
          ? isCompletedSignup.value
          : this.isCompletedSignup),
      isVerify: (isVerify != null ? isVerify.value : this.isVerify),
      lastLoginDate: (lastLoginDate != null
          ? lastLoginDate.value
          : this.lastLoginDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserCampaignMissionProgressPublicView {
  const UserCampaignMissionProgressPublicView({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.latitude,
    this.longitude,
    this.answer,
  });

  factory UserCampaignMissionProgressPublicView.fromJson(
    Map<String, dynamic> json,
  ) => _$UserCampaignMissionProgressPublicViewFromJson(json);

  static const toJsonFactory = _$UserCampaignMissionProgressPublicViewToJson;
  Map<String, dynamic> toJson() =>
      _$UserCampaignMissionProgressPublicViewToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'latitude')
  final dynamic latitude;
  @JsonKey(name: 'longitude')
  final dynamic longitude;
  @JsonKey(name: 'answer')
  final dynamic answer;
  static const fromJsonFactory =
      _$UserCampaignMissionProgressPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserCampaignMissionProgressPublicView &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.latitude, latitude) ||
                const DeepCollectionEquality().equals(
                  other.latitude,
                  latitude,
                )) &&
            (identical(other.longitude, longitude) ||
                const DeepCollectionEquality().equals(
                  other.longitude,
                  longitude,
                )) &&
            (identical(other.answer, answer) ||
                const DeepCollectionEquality().equals(other.answer, answer)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(latitude) ^
      const DeepCollectionEquality().hash(longitude) ^
      const DeepCollectionEquality().hash(answer) ^
      runtimeType.hashCode;
}

extension $UserCampaignMissionProgressPublicViewExtension
    on UserCampaignMissionProgressPublicView {
  UserCampaignMissionProgressPublicView copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic latitude,
    dynamic longitude,
    dynamic answer,
  }) {
    return UserCampaignMissionProgressPublicView(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      answer: answer ?? this.answer,
    );
  }

  UserCampaignMissionProgressPublicView copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? latitude,
    Wrapped<dynamic>? longitude,
    Wrapped<dynamic>? answer,
  }) {
    return UserCampaignMissionProgressPublicView(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      latitude: (latitude != null ? latitude.value : this.latitude),
      longitude: (longitude != null ? longitude.value : this.longitude),
      answer: (answer != null ? answer.value : this.answer),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserCampaignProgressPublicView {
  const UserCampaignProgressPublicView({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.joinedDate,
    required this.joinedType,
    this.userCampaignTicket,
    this.claimedRewards,
    this.claimedDate,
    this.hasCompleted,
  });

  factory UserCampaignProgressPublicView.fromJson(Map<String, dynamic> json) =>
      _$UserCampaignProgressPublicViewFromJson(json);

  static const toJsonFactory = _$UserCampaignProgressPublicViewToJson;
  Map<String, dynamic> toJson() => _$UserCampaignProgressPublicViewToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'joined_date')
  final DateTime joinedDate;
  @JsonKey(
    name: 'joined_type',
    toJson: userCampaignProgressPublicViewJoinedTypeToJson,
    fromJson: userCampaignProgressPublicViewJoinedTypeFromJson,
  )
  final enums.UserCampaignProgressPublicViewJoinedType joinedType;
  @JsonKey(name: 'user_campaign_ticket')
  final dynamic userCampaignTicket;
  @JsonKey(name: 'claimed_rewards', defaultValue: <ClaimedCampaignReward>[])
  final List<ClaimedCampaignReward>? claimedRewards;
  @JsonKey(name: 'claimed_date')
  final dynamic claimedDate;
  @JsonKey(name: 'has_completed', defaultValue: false)
  final bool? hasCompleted;
  static const fromJsonFactory = _$UserCampaignProgressPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserCampaignProgressPublicView &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.joinedDate, joinedDate) ||
                const DeepCollectionEquality().equals(
                  other.joinedDate,
                  joinedDate,
                )) &&
            (identical(other.joinedType, joinedType) ||
                const DeepCollectionEquality().equals(
                  other.joinedType,
                  joinedType,
                )) &&
            (identical(other.userCampaignTicket, userCampaignTicket) ||
                const DeepCollectionEquality().equals(
                  other.userCampaignTicket,
                  userCampaignTicket,
                )) &&
            (identical(other.claimedRewards, claimedRewards) ||
                const DeepCollectionEquality().equals(
                  other.claimedRewards,
                  claimedRewards,
                )) &&
            (identical(other.claimedDate, claimedDate) ||
                const DeepCollectionEquality().equals(
                  other.claimedDate,
                  claimedDate,
                )) &&
            (identical(other.hasCompleted, hasCompleted) ||
                const DeepCollectionEquality().equals(
                  other.hasCompleted,
                  hasCompleted,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(joinedDate) ^
      const DeepCollectionEquality().hash(joinedType) ^
      const DeepCollectionEquality().hash(userCampaignTicket) ^
      const DeepCollectionEquality().hash(claimedRewards) ^
      const DeepCollectionEquality().hash(claimedDate) ^
      const DeepCollectionEquality().hash(hasCompleted) ^
      runtimeType.hashCode;
}

extension $UserCampaignProgressPublicViewExtension
    on UserCampaignProgressPublicView {
  UserCampaignProgressPublicView copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    DateTime? joinedDate,
    enums.UserCampaignProgressPublicViewJoinedType? joinedType,
    dynamic userCampaignTicket,
    List<ClaimedCampaignReward>? claimedRewards,
    dynamic claimedDate,
    bool? hasCompleted,
  }) {
    return UserCampaignProgressPublicView(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      joinedDate: joinedDate ?? this.joinedDate,
      joinedType: joinedType ?? this.joinedType,
      userCampaignTicket: userCampaignTicket ?? this.userCampaignTicket,
      claimedRewards: claimedRewards ?? this.claimedRewards,
      claimedDate: claimedDate ?? this.claimedDate,
      hasCompleted: hasCompleted ?? this.hasCompleted,
    );
  }

  UserCampaignProgressPublicView copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<DateTime>? joinedDate,
    Wrapped<enums.UserCampaignProgressPublicViewJoinedType>? joinedType,
    Wrapped<dynamic>? userCampaignTicket,
    Wrapped<List<ClaimedCampaignReward>?>? claimedRewards,
    Wrapped<dynamic>? claimedDate,
    Wrapped<bool?>? hasCompleted,
  }) {
    return UserCampaignProgressPublicView(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      joinedDate: (joinedDate != null ? joinedDate.value : this.joinedDate),
      joinedType: (joinedType != null ? joinedType.value : this.joinedType),
      userCampaignTicket: (userCampaignTicket != null
          ? userCampaignTicket.value
          : this.userCampaignTicket),
      claimedRewards: (claimedRewards != null
          ? claimedRewards.value
          : this.claimedRewards),
      claimedDate: (claimedDate != null ? claimedDate.value : this.claimedDate),
      hasCompleted: (hasCompleted != null
          ? hasCompleted.value
          : this.hasCompleted),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserCampaignTicket {
  const UserCampaignTicket({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.campaignTicket,
    required this.purchaseDate,
  });

  factory UserCampaignTicket.fromJson(Map<String, dynamic> json) =>
      _$UserCampaignTicketFromJson(json);

  static const toJsonFactory = _$UserCampaignTicketToJson;
  Map<String, dynamic> toJson() => _$UserCampaignTicketToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'campaign_ticket')
  final CampaignTicketPublicView campaignTicket;
  @JsonKey(name: 'purchase_date')
  final DateTime purchaseDate;
  static const fromJsonFactory = _$UserCampaignTicketFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserCampaignTicket &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.campaignTicket, campaignTicket) ||
                const DeepCollectionEquality().equals(
                  other.campaignTicket,
                  campaignTicket,
                )) &&
            (identical(other.purchaseDate, purchaseDate) ||
                const DeepCollectionEquality().equals(
                  other.purchaseDate,
                  purchaseDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(campaignTicket) ^
      const DeepCollectionEquality().hash(purchaseDate) ^
      runtimeType.hashCode;
}

extension $UserCampaignTicketExtension on UserCampaignTicket {
  UserCampaignTicket copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    CampaignTicketPublicView? campaignTicket,
    DateTime? purchaseDate,
  }) {
    return UserCampaignTicket(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      campaignTicket: campaignTicket ?? this.campaignTicket,
      purchaseDate: purchaseDate ?? this.purchaseDate,
    );
  }

  UserCampaignTicket copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<CampaignTicketPublicView>? campaignTicket,
    Wrapped<DateTime>? purchaseDate,
  }) {
    return UserCampaignTicket(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      campaignTicket: (campaignTicket != null
          ? campaignTicket.value
          : this.campaignTicket),
      purchaseDate: (purchaseDate != null
          ? purchaseDate.value
          : this.purchaseDate),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserChallengeProgressPublicView {
  const UserChallengeProgressPublicView({
    required this.user,
    required this.totalSteps,
  });

  factory UserChallengeProgressPublicView.fromJson(Map<String, dynamic> json) =>
      _$UserChallengeProgressPublicViewFromJson(json);

  static const toJsonFactory = _$UserChallengeProgressPublicViewToJson;
  Map<String, dynamic> toJson() =>
      _$UserChallengeProgressPublicViewToJson(this);

  @JsonKey(name: 'user')
  final UserPublicView user;
  @JsonKey(name: 'total_steps')
  final int totalSteps;
  static const fromJsonFactory = _$UserChallengeProgressPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserChallengeProgressPublicView &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.totalSteps, totalSteps) ||
                const DeepCollectionEquality().equals(
                  other.totalSteps,
                  totalSteps,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(totalSteps) ^
      runtimeType.hashCode;
}

extension $UserChallengeProgressPublicViewExtension
    on UserChallengeProgressPublicView {
  UserChallengeProgressPublicView copyWith({
    UserPublicView? user,
    int? totalSteps,
  }) {
    return UserChallengeProgressPublicView(
      user: user ?? this.user,
      totalSteps: totalSteps ?? this.totalSteps,
    );
  }

  UserChallengeProgressPublicView copyWithWrapped({
    Wrapped<UserPublicView>? user,
    Wrapped<int>? totalSteps,
  }) {
    return UserChallengeProgressPublicView(
      user: (user != null ? user.value : this.user),
      totalSteps: (totalSteps != null ? totalSteps.value : this.totalSteps),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserChallengeSummary {
  const UserChallengeSummary({
    this.team,
    this.rank,
    required this.totalSteps,
    this.claimedReward,
    this.claimedDate,
    this.remainingRolls,
  });

  factory UserChallengeSummary.fromJson(Map<String, dynamic> json) =>
      _$UserChallengeSummaryFromJson(json);

  static const toJsonFactory = _$UserChallengeSummaryToJson;
  Map<String, dynamic> toJson() => _$UserChallengeSummaryToJson(this);

  @JsonKey(name: 'team')
  final dynamic team;
  @JsonKey(name: 'rank')
  final dynamic rank;
  @JsonKey(name: 'total_steps')
  final int totalSteps;
  @JsonKey(name: 'claimed_reward')
  final dynamic claimedReward;
  @JsonKey(name: 'claimed_date')
  final dynamic claimedDate;
  @JsonKey(name: 'remaining_rolls')
  final dynamic remainingRolls;
  static const fromJsonFactory = _$UserChallengeSummaryFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserChallengeSummary &&
            (identical(other.team, team) ||
                const DeepCollectionEquality().equals(other.team, team)) &&
            (identical(other.rank, rank) ||
                const DeepCollectionEquality().equals(other.rank, rank)) &&
            (identical(other.totalSteps, totalSteps) ||
                const DeepCollectionEquality().equals(
                  other.totalSteps,
                  totalSteps,
                )) &&
            (identical(other.claimedReward, claimedReward) ||
                const DeepCollectionEquality().equals(
                  other.claimedReward,
                  claimedReward,
                )) &&
            (identical(other.claimedDate, claimedDate) ||
                const DeepCollectionEquality().equals(
                  other.claimedDate,
                  claimedDate,
                )) &&
            (identical(other.remainingRolls, remainingRolls) ||
                const DeepCollectionEquality().equals(
                  other.remainingRolls,
                  remainingRolls,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(team) ^
      const DeepCollectionEquality().hash(rank) ^
      const DeepCollectionEquality().hash(totalSteps) ^
      const DeepCollectionEquality().hash(claimedReward) ^
      const DeepCollectionEquality().hash(claimedDate) ^
      const DeepCollectionEquality().hash(remainingRolls) ^
      runtimeType.hashCode;
}

extension $UserChallengeSummaryExtension on UserChallengeSummary {
  UserChallengeSummary copyWith({
    dynamic team,
    dynamic rank,
    int? totalSteps,
    dynamic claimedReward,
    dynamic claimedDate,
    dynamic remainingRolls,
  }) {
    return UserChallengeSummary(
      team: team ?? this.team,
      rank: rank ?? this.rank,
      totalSteps: totalSteps ?? this.totalSteps,
      claimedReward: claimedReward ?? this.claimedReward,
      claimedDate: claimedDate ?? this.claimedDate,
      remainingRolls: remainingRolls ?? this.remainingRolls,
    );
  }

  UserChallengeSummary copyWithWrapped({
    Wrapped<dynamic>? team,
    Wrapped<dynamic>? rank,
    Wrapped<int>? totalSteps,
    Wrapped<dynamic>? claimedReward,
    Wrapped<dynamic>? claimedDate,
    Wrapped<dynamic>? remainingRolls,
  }) {
    return UserChallengeSummary(
      team: (team != null ? team.value : this.team),
      rank: (rank != null ? rank.value : this.rank),
      totalSteps: (totalSteps != null ? totalSteps.value : this.totalSteps),
      claimedReward: (claimedReward != null
          ? claimedReward.value
          : this.claimedReward),
      claimedDate: (claimedDate != null ? claimedDate.value : this.claimedDate),
      remainingRolls: (remainingRolls != null
          ? remainingRolls.value
          : this.remainingRolls),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserGashaponReward {
  const UserGashaponReward({
    required this.user,
    required this.redeemed,
    this.redeemedDate,
    this.redeemCode,
    this.redeemCodeExpiredDate,
    this.redeemToken,
    this.shippingInfo,
    this.requestedShipDate,
    required this.createdDate,
    required this.updatedDate,
    required this.id,
    required this.gashaponReward,
    required this.gashaponMachine,
    this.redeemedBy,
  });

  factory UserGashaponReward.fromJson(Map<String, dynamic> json) =>
      _$UserGashaponRewardFromJson(json);

  static const toJsonFactory = _$UserGashaponRewardToJson;
  Map<String, dynamic> toJson() => _$UserGashaponRewardToJson(this);

  @JsonKey(name: 'user')
  final UserPublicView user;
  @JsonKey(name: 'redeemed')
  final bool redeemed;
  @JsonKey(name: 'redeemed_date')
  final dynamic redeemedDate;
  @JsonKey(name: 'redeem_code')
  final dynamic redeemCode;
  @JsonKey(name: 'redeem_code_expired_date')
  final dynamic redeemCodeExpiredDate;
  @JsonKey(name: 'redeem_token')
  final dynamic redeemToken;
  @JsonKey(name: 'shipping_info')
  final dynamic shippingInfo;
  @JsonKey(name: 'requested_ship_date')
  final dynamic requestedShipDate;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'gashapon_reward')
  final GashaponReward gashaponReward;
  @JsonKey(name: 'gashapon_machine')
  final GashaponMachine gashaponMachine;
  @JsonKey(name: 'redeemed_by')
  final dynamic redeemedBy;
  static const fromJsonFactory = _$UserGashaponRewardFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserGashaponReward &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.redeemed, redeemed) ||
                const DeepCollectionEquality().equals(
                  other.redeemed,
                  redeemed,
                )) &&
            (identical(other.redeemedDate, redeemedDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemedDate,
                  redeemedDate,
                )) &&
            (identical(other.redeemCode, redeemCode) ||
                const DeepCollectionEquality().equals(
                  other.redeemCode,
                  redeemCode,
                )) &&
            (identical(other.redeemCodeExpiredDate, redeemCodeExpiredDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemCodeExpiredDate,
                  redeemCodeExpiredDate,
                )) &&
            (identical(other.redeemToken, redeemToken) ||
                const DeepCollectionEquality().equals(
                  other.redeemToken,
                  redeemToken,
                )) &&
            (identical(other.shippingInfo, shippingInfo) ||
                const DeepCollectionEquality().equals(
                  other.shippingInfo,
                  shippingInfo,
                )) &&
            (identical(other.requestedShipDate, requestedShipDate) ||
                const DeepCollectionEquality().equals(
                  other.requestedShipDate,
                  requestedShipDate,
                )) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.gashaponReward, gashaponReward) ||
                const DeepCollectionEquality().equals(
                  other.gashaponReward,
                  gashaponReward,
                )) &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )) &&
            (identical(other.redeemedBy, redeemedBy) ||
                const DeepCollectionEquality().equals(
                  other.redeemedBy,
                  redeemedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(redeemed) ^
      const DeepCollectionEquality().hash(redeemedDate) ^
      const DeepCollectionEquality().hash(redeemCode) ^
      const DeepCollectionEquality().hash(redeemCodeExpiredDate) ^
      const DeepCollectionEquality().hash(redeemToken) ^
      const DeepCollectionEquality().hash(shippingInfo) ^
      const DeepCollectionEquality().hash(requestedShipDate) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(gashaponReward) ^
      const DeepCollectionEquality().hash(gashaponMachine) ^
      const DeepCollectionEquality().hash(redeemedBy) ^
      runtimeType.hashCode;
}

extension $UserGashaponRewardExtension on UserGashaponReward {
  UserGashaponReward copyWith({
    UserPublicView? user,
    bool? redeemed,
    dynamic redeemedDate,
    dynamic redeemCode,
    dynamic redeemCodeExpiredDate,
    dynamic redeemToken,
    dynamic shippingInfo,
    dynamic requestedShipDate,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? id,
    GashaponReward? gashaponReward,
    GashaponMachine? gashaponMachine,
    dynamic redeemedBy,
  }) {
    return UserGashaponReward(
      user: user ?? this.user,
      redeemed: redeemed ?? this.redeemed,
      redeemedDate: redeemedDate ?? this.redeemedDate,
      redeemCode: redeemCode ?? this.redeemCode,
      redeemCodeExpiredDate:
          redeemCodeExpiredDate ?? this.redeemCodeExpiredDate,
      redeemToken: redeemToken ?? this.redeemToken,
      shippingInfo: shippingInfo ?? this.shippingInfo,
      requestedShipDate: requestedShipDate ?? this.requestedShipDate,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      id: id ?? this.id,
      gashaponReward: gashaponReward ?? this.gashaponReward,
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
      redeemedBy: redeemedBy ?? this.redeemedBy,
    );
  }

  UserGashaponReward copyWithWrapped({
    Wrapped<UserPublicView>? user,
    Wrapped<bool>? redeemed,
    Wrapped<dynamic>? redeemedDate,
    Wrapped<dynamic>? redeemCode,
    Wrapped<dynamic>? redeemCodeExpiredDate,
    Wrapped<dynamic>? redeemToken,
    Wrapped<dynamic>? shippingInfo,
    Wrapped<dynamic>? requestedShipDate,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? id,
    Wrapped<GashaponReward>? gashaponReward,
    Wrapped<GashaponMachine>? gashaponMachine,
    Wrapped<dynamic>? redeemedBy,
  }) {
    return UserGashaponReward(
      user: (user != null ? user.value : this.user),
      redeemed: (redeemed != null ? redeemed.value : this.redeemed),
      redeemedDate: (redeemedDate != null
          ? redeemedDate.value
          : this.redeemedDate),
      redeemCode: (redeemCode != null ? redeemCode.value : this.redeemCode),
      redeemCodeExpiredDate: (redeemCodeExpiredDate != null
          ? redeemCodeExpiredDate.value
          : this.redeemCodeExpiredDate),
      redeemToken: (redeemToken != null ? redeemToken.value : this.redeemToken),
      shippingInfo: (shippingInfo != null
          ? shippingInfo.value
          : this.shippingInfo),
      requestedShipDate: (requestedShipDate != null
          ? requestedShipDate.value
          : this.requestedShipDate),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      id: (id != null ? id.value : this.id),
      gashaponReward: (gashaponReward != null
          ? gashaponReward.value
          : this.gashaponReward),
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
      redeemedBy: (redeemedBy != null ? redeemedBy.value : this.redeemedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserGashaponRewardPublicView {
  const UserGashaponRewardPublicView({
    required this.user,
    required this.redeemed,
    this.redeemedDate,
    this.redeemCode,
    this.redeemCodeExpiredDate,
    this.redeemToken,
    this.shippingInfo,
    this.requestedShipDate,
    required this.createdDate,
    required this.updatedDate,
    required this.id,
    required this.gashaponReward,
    required this.gashaponMachine,
  });

  factory UserGashaponRewardPublicView.fromJson(Map<String, dynamic> json) =>
      _$UserGashaponRewardPublicViewFromJson(json);

  static const toJsonFactory = _$UserGashaponRewardPublicViewToJson;
  Map<String, dynamic> toJson() => _$UserGashaponRewardPublicViewToJson(this);

  @JsonKey(name: 'user')
  final UserPublicView user;
  @JsonKey(name: 'redeemed')
  final bool redeemed;
  @JsonKey(name: 'redeemed_date')
  final dynamic redeemedDate;
  @JsonKey(name: 'redeem_code')
  final dynamic redeemCode;
  @JsonKey(name: 'redeem_code_expired_date')
  final dynamic redeemCodeExpiredDate;
  @JsonKey(name: 'redeem_token')
  final dynamic redeemToken;
  @JsonKey(name: 'shipping_info')
  final dynamic shippingInfo;
  @JsonKey(name: 'requested_ship_date')
  final dynamic requestedShipDate;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'gashapon_reward')
  final GashaponRewardPublicView gashaponReward;
  @JsonKey(name: 'gashapon_machine')
  final GashaponMachinePublicView gashaponMachine;
  static const fromJsonFactory = _$UserGashaponRewardPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserGashaponRewardPublicView &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.redeemed, redeemed) ||
                const DeepCollectionEquality().equals(
                  other.redeemed,
                  redeemed,
                )) &&
            (identical(other.redeemedDate, redeemedDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemedDate,
                  redeemedDate,
                )) &&
            (identical(other.redeemCode, redeemCode) ||
                const DeepCollectionEquality().equals(
                  other.redeemCode,
                  redeemCode,
                )) &&
            (identical(other.redeemCodeExpiredDate, redeemCodeExpiredDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemCodeExpiredDate,
                  redeemCodeExpiredDate,
                )) &&
            (identical(other.redeemToken, redeemToken) ||
                const DeepCollectionEquality().equals(
                  other.redeemToken,
                  redeemToken,
                )) &&
            (identical(other.shippingInfo, shippingInfo) ||
                const DeepCollectionEquality().equals(
                  other.shippingInfo,
                  shippingInfo,
                )) &&
            (identical(other.requestedShipDate, requestedShipDate) ||
                const DeepCollectionEquality().equals(
                  other.requestedShipDate,
                  requestedShipDate,
                )) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.gashaponReward, gashaponReward) ||
                const DeepCollectionEquality().equals(
                  other.gashaponReward,
                  gashaponReward,
                )) &&
            (identical(other.gashaponMachine, gashaponMachine) ||
                const DeepCollectionEquality().equals(
                  other.gashaponMachine,
                  gashaponMachine,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(redeemed) ^
      const DeepCollectionEquality().hash(redeemedDate) ^
      const DeepCollectionEquality().hash(redeemCode) ^
      const DeepCollectionEquality().hash(redeemCodeExpiredDate) ^
      const DeepCollectionEquality().hash(redeemToken) ^
      const DeepCollectionEquality().hash(shippingInfo) ^
      const DeepCollectionEquality().hash(requestedShipDate) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(gashaponReward) ^
      const DeepCollectionEquality().hash(gashaponMachine) ^
      runtimeType.hashCode;
}

extension $UserGashaponRewardPublicViewExtension
    on UserGashaponRewardPublicView {
  UserGashaponRewardPublicView copyWith({
    UserPublicView? user,
    bool? redeemed,
    dynamic redeemedDate,
    dynamic redeemCode,
    dynamic redeemCodeExpiredDate,
    dynamic redeemToken,
    dynamic shippingInfo,
    dynamic requestedShipDate,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? id,
    GashaponRewardPublicView? gashaponReward,
    GashaponMachinePublicView? gashaponMachine,
  }) {
    return UserGashaponRewardPublicView(
      user: user ?? this.user,
      redeemed: redeemed ?? this.redeemed,
      redeemedDate: redeemedDate ?? this.redeemedDate,
      redeemCode: redeemCode ?? this.redeemCode,
      redeemCodeExpiredDate:
          redeemCodeExpiredDate ?? this.redeemCodeExpiredDate,
      redeemToken: redeemToken ?? this.redeemToken,
      shippingInfo: shippingInfo ?? this.shippingInfo,
      requestedShipDate: requestedShipDate ?? this.requestedShipDate,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      id: id ?? this.id,
      gashaponReward: gashaponReward ?? this.gashaponReward,
      gashaponMachine: gashaponMachine ?? this.gashaponMachine,
    );
  }

  UserGashaponRewardPublicView copyWithWrapped({
    Wrapped<UserPublicView>? user,
    Wrapped<bool>? redeemed,
    Wrapped<dynamic>? redeemedDate,
    Wrapped<dynamic>? redeemCode,
    Wrapped<dynamic>? redeemCodeExpiredDate,
    Wrapped<dynamic>? redeemToken,
    Wrapped<dynamic>? shippingInfo,
    Wrapped<dynamic>? requestedShipDate,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? id,
    Wrapped<GashaponRewardPublicView>? gashaponReward,
    Wrapped<GashaponMachinePublicView>? gashaponMachine,
  }) {
    return UserGashaponRewardPublicView(
      user: (user != null ? user.value : this.user),
      redeemed: (redeemed != null ? redeemed.value : this.redeemed),
      redeemedDate: (redeemedDate != null
          ? redeemedDate.value
          : this.redeemedDate),
      redeemCode: (redeemCode != null ? redeemCode.value : this.redeemCode),
      redeemCodeExpiredDate: (redeemCodeExpiredDate != null
          ? redeemCodeExpiredDate.value
          : this.redeemCodeExpiredDate),
      redeemToken: (redeemToken != null ? redeemToken.value : this.redeemToken),
      shippingInfo: (shippingInfo != null
          ? shippingInfo.value
          : this.shippingInfo),
      requestedShipDate: (requestedShipDate != null
          ? requestedShipDate.value
          : this.requestedShipDate),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      id: (id != null ? id.value : this.id),
      gashaponReward: (gashaponReward != null
          ? gashaponReward.value
          : this.gashaponReward),
      gashaponMachine: (gashaponMachine != null
          ? gashaponMachine.value
          : this.gashaponMachine),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserProfile {
  const UserProfile({
    this.username,
    this.firstName,
    this.lastName,
    required this.isActive,
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    this.address,
    this.phone,
    this.countryCode,
    required this.email,
    this.gender,
    this.birthdate,
    required this.wallet,
    required this.healthTracker,
    required this.isCompletedSignup,
    required this.isVerify,
    required this.lastLoginDate,
    required this.totalSteps,
    this.displayTag,
    this.displayBadges,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  static const toJsonFactory = _$UserProfileToJson;
  Map<String, dynamic> toJson() => _$UserProfileToJson(this);

  @JsonKey(name: 'username')
  final dynamic username;
  @JsonKey(name: 'first_name')
  final dynamic firstName;
  @JsonKey(name: 'last_name')
  final dynamic lastName;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'address')
  final dynamic address;
  @JsonKey(name: 'phone')
  final dynamic phone;
  @JsonKey(name: 'country_code')
  final dynamic countryCode;
  @JsonKey(name: 'email')
  final String email;
  @JsonKey(name: 'gender')
  final dynamic gender;
  @JsonKey(name: 'birthdate')
  final dynamic birthdate;
  @JsonKey(name: 'wallet')
  final String wallet;
  @JsonKey(name: 'health_tracker')
  final String healthTracker;
  @JsonKey(name: 'is_completed_signup')
  final bool isCompletedSignup;
  @JsonKey(name: 'is_verify')
  final bool isVerify;
  @JsonKey(name: 'last_login_date')
  final DateTime lastLoginDate;
  @JsonKey(name: 'total_steps')
  final int totalSteps;
  @JsonKey(name: 'display_tag')
  final dynamic displayTag;
  @JsonKey(
    name: 'display_badges',
    defaultValue: <UserGashaponRewardPublicView>[],
  )
  final List<UserGashaponRewardPublicView>? displayBadges;
  static const fromJsonFactory = _$UserProfileFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserProfile &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )) &&
            (identical(other.firstName, firstName) ||
                const DeepCollectionEquality().equals(
                  other.firstName,
                  firstName,
                )) &&
            (identical(other.lastName, lastName) ||
                const DeepCollectionEquality().equals(
                  other.lastName,
                  lastName,
                )) &&
            (identical(other.isActive, isActive) ||
                const DeepCollectionEquality().equals(
                  other.isActive,
                  isActive,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.address, address) ||
                const DeepCollectionEquality().equals(
                  other.address,
                  address,
                )) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )) &&
            (identical(other.email, email) ||
                const DeepCollectionEquality().equals(other.email, email)) &&
            (identical(other.gender, gender) ||
                const DeepCollectionEquality().equals(other.gender, gender)) &&
            (identical(other.birthdate, birthdate) ||
                const DeepCollectionEquality().equals(
                  other.birthdate,
                  birthdate,
                )) &&
            (identical(other.wallet, wallet) ||
                const DeepCollectionEquality().equals(other.wallet, wallet)) &&
            (identical(other.healthTracker, healthTracker) ||
                const DeepCollectionEquality().equals(
                  other.healthTracker,
                  healthTracker,
                )) &&
            (identical(other.isCompletedSignup, isCompletedSignup) ||
                const DeepCollectionEquality().equals(
                  other.isCompletedSignup,
                  isCompletedSignup,
                )) &&
            (identical(other.isVerify, isVerify) ||
                const DeepCollectionEquality().equals(
                  other.isVerify,
                  isVerify,
                )) &&
            (identical(other.lastLoginDate, lastLoginDate) ||
                const DeepCollectionEquality().equals(
                  other.lastLoginDate,
                  lastLoginDate,
                )) &&
            (identical(other.totalSteps, totalSteps) ||
                const DeepCollectionEquality().equals(
                  other.totalSteps,
                  totalSteps,
                )) &&
            (identical(other.displayTag, displayTag) ||
                const DeepCollectionEquality().equals(
                  other.displayTag,
                  displayTag,
                )) &&
            (identical(other.displayBadges, displayBadges) ||
                const DeepCollectionEquality().equals(
                  other.displayBadges,
                  displayBadges,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^
      const DeepCollectionEquality().hash(firstName) ^
      const DeepCollectionEquality().hash(lastName) ^
      const DeepCollectionEquality().hash(isActive) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(address) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      const DeepCollectionEquality().hash(email) ^
      const DeepCollectionEquality().hash(gender) ^
      const DeepCollectionEquality().hash(birthdate) ^
      const DeepCollectionEquality().hash(wallet) ^
      const DeepCollectionEquality().hash(healthTracker) ^
      const DeepCollectionEquality().hash(isCompletedSignup) ^
      const DeepCollectionEquality().hash(isVerify) ^
      const DeepCollectionEquality().hash(lastLoginDate) ^
      const DeepCollectionEquality().hash(totalSteps) ^
      const DeepCollectionEquality().hash(displayTag) ^
      const DeepCollectionEquality().hash(displayBadges) ^
      runtimeType.hashCode;
}

extension $UserProfileExtension on UserProfile {
  UserProfile copyWith({
    dynamic username,
    dynamic firstName,
    dynamic lastName,
    bool? isActive,
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    dynamic address,
    dynamic phone,
    dynamic countryCode,
    String? email,
    dynamic gender,
    dynamic birthdate,
    String? wallet,
    String? healthTracker,
    bool? isCompletedSignup,
    bool? isVerify,
    DateTime? lastLoginDate,
    int? totalSteps,
    dynamic displayTag,
    List<UserGashaponRewardPublicView>? displayBadges,
  }) {
    return UserProfile(
      username: username ?? this.username,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      isActive: isActive ?? this.isActive,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      birthdate: birthdate ?? this.birthdate,
      wallet: wallet ?? this.wallet,
      healthTracker: healthTracker ?? this.healthTracker,
      isCompletedSignup: isCompletedSignup ?? this.isCompletedSignup,
      isVerify: isVerify ?? this.isVerify,
      lastLoginDate: lastLoginDate ?? this.lastLoginDate,
      totalSteps: totalSteps ?? this.totalSteps,
      displayTag: displayTag ?? this.displayTag,
      displayBadges: displayBadges ?? this.displayBadges,
    );
  }

  UserProfile copyWithWrapped({
    Wrapped<dynamic>? username,
    Wrapped<dynamic>? firstName,
    Wrapped<dynamic>? lastName,
    Wrapped<bool>? isActive,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<dynamic>? address,
    Wrapped<dynamic>? phone,
    Wrapped<dynamic>? countryCode,
    Wrapped<String>? email,
    Wrapped<dynamic>? gender,
    Wrapped<dynamic>? birthdate,
    Wrapped<String>? wallet,
    Wrapped<String>? healthTracker,
    Wrapped<bool>? isCompletedSignup,
    Wrapped<bool>? isVerify,
    Wrapped<DateTime>? lastLoginDate,
    Wrapped<int>? totalSteps,
    Wrapped<dynamic>? displayTag,
    Wrapped<List<UserGashaponRewardPublicView>?>? displayBadges,
  }) {
    return UserProfile(
      username: (username != null ? username.value : this.username),
      firstName: (firstName != null ? firstName.value : this.firstName),
      lastName: (lastName != null ? lastName.value : this.lastName),
      isActive: (isActive != null ? isActive.value : this.isActive),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      address: (address != null ? address.value : this.address),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
      email: (email != null ? email.value : this.email),
      gender: (gender != null ? gender.value : this.gender),
      birthdate: (birthdate != null ? birthdate.value : this.birthdate),
      wallet: (wallet != null ? wallet.value : this.wallet),
      healthTracker: (healthTracker != null
          ? healthTracker.value
          : this.healthTracker),
      isCompletedSignup: (isCompletedSignup != null
          ? isCompletedSignup.value
          : this.isCompletedSignup),
      isVerify: (isVerify != null ? isVerify.value : this.isVerify),
      lastLoginDate: (lastLoginDate != null
          ? lastLoginDate.value
          : this.lastLoginDate),
      totalSteps: (totalSteps != null ? totalSteps.value : this.totalSteps),
      displayTag: (displayTag != null ? displayTag.value : this.displayTag),
      displayBadges: (displayBadges != null
          ? displayBadges.value
          : this.displayBadges),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserPublicView {
  const UserPublicView({required this.username});

  factory UserPublicView.fromJson(Map<String, dynamic> json) =>
      _$UserPublicViewFromJson(json);

  static const toJsonFactory = _$UserPublicViewToJson;
  Map<String, dynamic> toJson() => _$UserPublicViewToJson(this);

  @JsonKey(name: 'username')
  final String username;
  static const fromJsonFactory = _$UserPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserPublicView &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(username) ^ runtimeType.hashCode;
}

extension $UserPublicViewExtension on UserPublicView {
  UserPublicView copyWith({String? username}) {
    return UserPublicView(username: username ?? this.username);
  }

  UserPublicView copyWithWrapped({Wrapped<String>? username}) {
    return UserPublicView(
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserPublicViewWithId {
  const UserPublicViewWithId({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.username,
  });

  factory UserPublicViewWithId.fromJson(Map<String, dynamic> json) =>
      _$UserPublicViewWithIdFromJson(json);

  static const toJsonFactory = _$UserPublicViewWithIdToJson;
  Map<String, dynamic> toJson() => _$UserPublicViewWithIdToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'username')
  final String username;
  static const fromJsonFactory = _$UserPublicViewWithIdFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserPublicViewWithId &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.username, username) ||
                const DeepCollectionEquality().equals(
                  other.username,
                  username,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(username) ^
      runtimeType.hashCode;
}

extension $UserPublicViewWithIdExtension on UserPublicViewWithId {
  UserPublicViewWithId copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? username,
  }) {
    return UserPublicViewWithId(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      username: username ?? this.username,
    );
  }

  UserPublicViewWithId copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? username,
  }) {
    return UserPublicViewWithId(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      username: (username != null ? username.value : this.username),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserShopItem {
  const UserShopItem({
    required this.user,
    required this.redeemed,
    this.redeemedDate,
    this.redeemCode,
    this.redeemCodeExpiredDate,
    this.redeemToken,
    this.shippingInfo,
    this.requestedShipDate,
    required this.createdDate,
    required this.updatedDate,
    required this.id,
    required this.shop,
    required this.shopItem,
    required this.shopItemSnapshot,
    this.redeemedBy,
  });

  factory UserShopItem.fromJson(Map<String, dynamic> json) =>
      _$UserShopItemFromJson(json);

  static const toJsonFactory = _$UserShopItemToJson;
  Map<String, dynamic> toJson() => _$UserShopItemToJson(this);

  @JsonKey(name: 'user')
  final UserPublicView user;
  @JsonKey(name: 'redeemed')
  final bool redeemed;
  @JsonKey(name: 'redeemed_date')
  final dynamic redeemedDate;
  @JsonKey(name: 'redeem_code')
  final dynamic redeemCode;
  @JsonKey(name: 'redeem_code_expired_date')
  final dynamic redeemCodeExpiredDate;
  @JsonKey(name: 'redeem_token')
  final dynamic redeemToken;
  @JsonKey(name: 'shipping_info')
  final dynamic shippingInfo;
  @JsonKey(name: 'requested_ship_date')
  final dynamic requestedShipDate;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'shop')
  final Shop shop;
  @JsonKey(name: 'shop_item')
  final ShopItem shopItem;
  @JsonKey(name: 'shop_item_snapshot')
  final ShopItemSnapshot shopItemSnapshot;
  @JsonKey(name: 'redeemed_by')
  final dynamic redeemedBy;
  static const fromJsonFactory = _$UserShopItemFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserShopItem &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.redeemed, redeemed) ||
                const DeepCollectionEquality().equals(
                  other.redeemed,
                  redeemed,
                )) &&
            (identical(other.redeemedDate, redeemedDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemedDate,
                  redeemedDate,
                )) &&
            (identical(other.redeemCode, redeemCode) ||
                const DeepCollectionEquality().equals(
                  other.redeemCode,
                  redeemCode,
                )) &&
            (identical(other.redeemCodeExpiredDate, redeemCodeExpiredDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemCodeExpiredDate,
                  redeemCodeExpiredDate,
                )) &&
            (identical(other.redeemToken, redeemToken) ||
                const DeepCollectionEquality().equals(
                  other.redeemToken,
                  redeemToken,
                )) &&
            (identical(other.shippingInfo, shippingInfo) ||
                const DeepCollectionEquality().equals(
                  other.shippingInfo,
                  shippingInfo,
                )) &&
            (identical(other.requestedShipDate, requestedShipDate) ||
                const DeepCollectionEquality().equals(
                  other.requestedShipDate,
                  requestedShipDate,
                )) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.shop, shop) ||
                const DeepCollectionEquality().equals(other.shop, shop)) &&
            (identical(other.shopItem, shopItem) ||
                const DeepCollectionEquality().equals(
                  other.shopItem,
                  shopItem,
                )) &&
            (identical(other.shopItemSnapshot, shopItemSnapshot) ||
                const DeepCollectionEquality().equals(
                  other.shopItemSnapshot,
                  shopItemSnapshot,
                )) &&
            (identical(other.redeemedBy, redeemedBy) ||
                const DeepCollectionEquality().equals(
                  other.redeemedBy,
                  redeemedBy,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(redeemed) ^
      const DeepCollectionEquality().hash(redeemedDate) ^
      const DeepCollectionEquality().hash(redeemCode) ^
      const DeepCollectionEquality().hash(redeemCodeExpiredDate) ^
      const DeepCollectionEquality().hash(redeemToken) ^
      const DeepCollectionEquality().hash(shippingInfo) ^
      const DeepCollectionEquality().hash(requestedShipDate) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(shop) ^
      const DeepCollectionEquality().hash(shopItem) ^
      const DeepCollectionEquality().hash(shopItemSnapshot) ^
      const DeepCollectionEquality().hash(redeemedBy) ^
      runtimeType.hashCode;
}

extension $UserShopItemExtension on UserShopItem {
  UserShopItem copyWith({
    UserPublicView? user,
    bool? redeemed,
    dynamic redeemedDate,
    dynamic redeemCode,
    dynamic redeemCodeExpiredDate,
    dynamic redeemToken,
    dynamic shippingInfo,
    dynamic requestedShipDate,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? id,
    Shop? shop,
    ShopItem? shopItem,
    ShopItemSnapshot? shopItemSnapshot,
    dynamic redeemedBy,
  }) {
    return UserShopItem(
      user: user ?? this.user,
      redeemed: redeemed ?? this.redeemed,
      redeemedDate: redeemedDate ?? this.redeemedDate,
      redeemCode: redeemCode ?? this.redeemCode,
      redeemCodeExpiredDate:
          redeemCodeExpiredDate ?? this.redeemCodeExpiredDate,
      redeemToken: redeemToken ?? this.redeemToken,
      shippingInfo: shippingInfo ?? this.shippingInfo,
      requestedShipDate: requestedShipDate ?? this.requestedShipDate,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      id: id ?? this.id,
      shop: shop ?? this.shop,
      shopItem: shopItem ?? this.shopItem,
      shopItemSnapshot: shopItemSnapshot ?? this.shopItemSnapshot,
      redeemedBy: redeemedBy ?? this.redeemedBy,
    );
  }

  UserShopItem copyWithWrapped({
    Wrapped<UserPublicView>? user,
    Wrapped<bool>? redeemed,
    Wrapped<dynamic>? redeemedDate,
    Wrapped<dynamic>? redeemCode,
    Wrapped<dynamic>? redeemCodeExpiredDate,
    Wrapped<dynamic>? redeemToken,
    Wrapped<dynamic>? shippingInfo,
    Wrapped<dynamic>? requestedShipDate,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? id,
    Wrapped<Shop>? shop,
    Wrapped<ShopItem>? shopItem,
    Wrapped<ShopItemSnapshot>? shopItemSnapshot,
    Wrapped<dynamic>? redeemedBy,
  }) {
    return UserShopItem(
      user: (user != null ? user.value : this.user),
      redeemed: (redeemed != null ? redeemed.value : this.redeemed),
      redeemedDate: (redeemedDate != null
          ? redeemedDate.value
          : this.redeemedDate),
      redeemCode: (redeemCode != null ? redeemCode.value : this.redeemCode),
      redeemCodeExpiredDate: (redeemCodeExpiredDate != null
          ? redeemCodeExpiredDate.value
          : this.redeemCodeExpiredDate),
      redeemToken: (redeemToken != null ? redeemToken.value : this.redeemToken),
      shippingInfo: (shippingInfo != null
          ? shippingInfo.value
          : this.shippingInfo),
      requestedShipDate: (requestedShipDate != null
          ? requestedShipDate.value
          : this.requestedShipDate),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      id: (id != null ? id.value : this.id),
      shop: (shop != null ? shop.value : this.shop),
      shopItem: (shopItem != null ? shopItem.value : this.shopItem),
      shopItemSnapshot: (shopItemSnapshot != null
          ? shopItemSnapshot.value
          : this.shopItemSnapshot),
      redeemedBy: (redeemedBy != null ? redeemedBy.value : this.redeemedBy),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class UserShopItemPublicView {
  const UserShopItemPublicView({
    required this.user,
    required this.redeemed,
    this.redeemedDate,
    this.redeemCode,
    this.redeemCodeExpiredDate,
    this.redeemToken,
    this.shippingInfo,
    this.requestedShipDate,
    required this.createdDate,
    required this.updatedDate,
    required this.id,
    required this.shop,
    required this.shopItem,
    required this.shopItemSnapshot,
  });

  factory UserShopItemPublicView.fromJson(Map<String, dynamic> json) =>
      _$UserShopItemPublicViewFromJson(json);

  static const toJsonFactory = _$UserShopItemPublicViewToJson;
  Map<String, dynamic> toJson() => _$UserShopItemPublicViewToJson(this);

  @JsonKey(name: 'user')
  final UserPublicView user;
  @JsonKey(name: 'redeemed')
  final bool redeemed;
  @JsonKey(name: 'redeemed_date')
  final dynamic redeemedDate;
  @JsonKey(name: 'redeem_code')
  final dynamic redeemCode;
  @JsonKey(name: 'redeem_code_expired_date')
  final dynamic redeemCodeExpiredDate;
  @JsonKey(name: 'redeem_token')
  final dynamic redeemToken;
  @JsonKey(name: 'shipping_info')
  final dynamic shippingInfo;
  @JsonKey(name: 'requested_ship_date')
  final dynamic requestedShipDate;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'shop')
  final ShopPublicView shop;
  @JsonKey(name: 'shop_item')
  final ShopItemPublicView shopItem;
  @JsonKey(name: 'shop_item_snapshot')
  final ShopItemSnapshot shopItemSnapshot;
  static const fromJsonFactory = _$UserShopItemPublicViewFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is UserShopItemPublicView &&
            (identical(other.user, user) ||
                const DeepCollectionEquality().equals(other.user, user)) &&
            (identical(other.redeemed, redeemed) ||
                const DeepCollectionEquality().equals(
                  other.redeemed,
                  redeemed,
                )) &&
            (identical(other.redeemedDate, redeemedDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemedDate,
                  redeemedDate,
                )) &&
            (identical(other.redeemCode, redeemCode) ||
                const DeepCollectionEquality().equals(
                  other.redeemCode,
                  redeemCode,
                )) &&
            (identical(other.redeemCodeExpiredDate, redeemCodeExpiredDate) ||
                const DeepCollectionEquality().equals(
                  other.redeemCodeExpiredDate,
                  redeemCodeExpiredDate,
                )) &&
            (identical(other.redeemToken, redeemToken) ||
                const DeepCollectionEquality().equals(
                  other.redeemToken,
                  redeemToken,
                )) &&
            (identical(other.shippingInfo, shippingInfo) ||
                const DeepCollectionEquality().equals(
                  other.shippingInfo,
                  shippingInfo,
                )) &&
            (identical(other.requestedShipDate, requestedShipDate) ||
                const DeepCollectionEquality().equals(
                  other.requestedShipDate,
                  requestedShipDate,
                )) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.shop, shop) ||
                const DeepCollectionEquality().equals(other.shop, shop)) &&
            (identical(other.shopItem, shopItem) ||
                const DeepCollectionEquality().equals(
                  other.shopItem,
                  shopItem,
                )) &&
            (identical(other.shopItemSnapshot, shopItemSnapshot) ||
                const DeepCollectionEquality().equals(
                  other.shopItemSnapshot,
                  shopItemSnapshot,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(user) ^
      const DeepCollectionEquality().hash(redeemed) ^
      const DeepCollectionEquality().hash(redeemedDate) ^
      const DeepCollectionEquality().hash(redeemCode) ^
      const DeepCollectionEquality().hash(redeemCodeExpiredDate) ^
      const DeepCollectionEquality().hash(redeemToken) ^
      const DeepCollectionEquality().hash(shippingInfo) ^
      const DeepCollectionEquality().hash(requestedShipDate) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(shop) ^
      const DeepCollectionEquality().hash(shopItem) ^
      const DeepCollectionEquality().hash(shopItemSnapshot) ^
      runtimeType.hashCode;
}

extension $UserShopItemPublicViewExtension on UserShopItemPublicView {
  UserShopItemPublicView copyWith({
    UserPublicView? user,
    bool? redeemed,
    dynamic redeemedDate,
    dynamic redeemCode,
    dynamic redeemCodeExpiredDate,
    dynamic redeemToken,
    dynamic shippingInfo,
    dynamic requestedShipDate,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? id,
    ShopPublicView? shop,
    ShopItemPublicView? shopItem,
    ShopItemSnapshot? shopItemSnapshot,
  }) {
    return UserShopItemPublicView(
      user: user ?? this.user,
      redeemed: redeemed ?? this.redeemed,
      redeemedDate: redeemedDate ?? this.redeemedDate,
      redeemCode: redeemCode ?? this.redeemCode,
      redeemCodeExpiredDate:
          redeemCodeExpiredDate ?? this.redeemCodeExpiredDate,
      redeemToken: redeemToken ?? this.redeemToken,
      shippingInfo: shippingInfo ?? this.shippingInfo,
      requestedShipDate: requestedShipDate ?? this.requestedShipDate,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      id: id ?? this.id,
      shop: shop ?? this.shop,
      shopItem: shopItem ?? this.shopItem,
      shopItemSnapshot: shopItemSnapshot ?? this.shopItemSnapshot,
    );
  }

  UserShopItemPublicView copyWithWrapped({
    Wrapped<UserPublicView>? user,
    Wrapped<bool>? redeemed,
    Wrapped<dynamic>? redeemedDate,
    Wrapped<dynamic>? redeemCode,
    Wrapped<dynamic>? redeemCodeExpiredDate,
    Wrapped<dynamic>? redeemToken,
    Wrapped<dynamic>? shippingInfo,
    Wrapped<dynamic>? requestedShipDate,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<String>? id,
    Wrapped<ShopPublicView>? shop,
    Wrapped<ShopItemPublicView>? shopItem,
    Wrapped<ShopItemSnapshot>? shopItemSnapshot,
  }) {
    return UserShopItemPublicView(
      user: (user != null ? user.value : this.user),
      redeemed: (redeemed != null ? redeemed.value : this.redeemed),
      redeemedDate: (redeemedDate != null
          ? redeemedDate.value
          : this.redeemedDate),
      redeemCode: (redeemCode != null ? redeemCode.value : this.redeemCode),
      redeemCodeExpiredDate: (redeemCodeExpiredDate != null
          ? redeemCodeExpiredDate.value
          : this.redeemCodeExpiredDate),
      redeemToken: (redeemToken != null ? redeemToken.value : this.redeemToken),
      shippingInfo: (shippingInfo != null
          ? shippingInfo.value
          : this.shippingInfo),
      requestedShipDate: (requestedShipDate != null
          ? requestedShipDate.value
          : this.requestedShipDate),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      id: (id != null ? id.value : this.id),
      shop: (shop != null ? shop.value : this.shop),
      shopItem: (shopItem != null ? shopItem.value : this.shopItem),
      shopItemSnapshot: (shopItemSnapshot != null
          ? shopItemSnapshot.value
          : this.shopItemSnapshot),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class ValidationError {
  const ValidationError({
    required this.loc,
    required this.msg,
    required this.type,
  });

  factory ValidationError.fromJson(Map<String, dynamic> json) =>
      _$ValidationErrorFromJson(json);

  static const toJsonFactory = _$ValidationErrorToJson;
  Map<String, dynamic> toJson() => _$ValidationErrorToJson(this);

  @JsonKey(name: 'loc', defaultValue: <Object>[])
  final List<Object> loc;
  @JsonKey(name: 'msg')
  final String msg;
  @JsonKey(name: 'type')
  final String type;
  static const fromJsonFactory = _$ValidationErrorFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ValidationError &&
            (identical(other.loc, loc) ||
                const DeepCollectionEquality().equals(other.loc, loc)) &&
            (identical(other.msg, msg) ||
                const DeepCollectionEquality().equals(other.msg, msg)) &&
            (identical(other.type, type) ||
                const DeepCollectionEquality().equals(other.type, type)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(loc) ^
      const DeepCollectionEquality().hash(msg) ^
      const DeepCollectionEquality().hash(type) ^
      runtimeType.hashCode;
}

extension $ValidationErrorExtension on ValidationError {
  ValidationError copyWith({List<Object>? loc, String? msg, String? type}) {
    return ValidationError(
      loc: loc ?? this.loc,
      msg: msg ?? this.msg,
      type: type ?? this.type,
    );
  }

  ValidationError copyWithWrapped({
    Wrapped<List<Object>>? loc,
    Wrapped<String>? msg,
    Wrapped<String>? type,
  }) {
    return ValidationError(
      loc: (loc != null ? loc.value : this.loc),
      msg: (msg != null ? msg.value : this.msg),
      type: (type != null ? type.value : this.type),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VerifyOTP {
  const VerifyOTP({
    required this.requestId,
    required this.otp,
    required this.phone,
    required this.countryCode,
  });

  factory VerifyOTP.fromJson(Map<String, dynamic> json) =>
      _$VerifyOTPFromJson(json);

  static const toJsonFactory = _$VerifyOTPToJson;
  Map<String, dynamic> toJson() => _$VerifyOTPToJson(this);

  @JsonKey(name: 'request_id')
  final String requestId;
  @JsonKey(name: 'otp')
  final String otp;
  @JsonKey(name: 'phone')
  final String phone;
  @JsonKey(name: 'country_code')
  final String countryCode;
  static const fromJsonFactory = _$VerifyOTPFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VerifyOTP &&
            (identical(other.requestId, requestId) ||
                const DeepCollectionEquality().equals(
                  other.requestId,
                  requestId,
                )) &&
            (identical(other.otp, otp) ||
                const DeepCollectionEquality().equals(other.otp, otp)) &&
            (identical(other.phone, phone) ||
                const DeepCollectionEquality().equals(other.phone, phone)) &&
            (identical(other.countryCode, countryCode) ||
                const DeepCollectionEquality().equals(
                  other.countryCode,
                  countryCode,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(requestId) ^
      const DeepCollectionEquality().hash(otp) ^
      const DeepCollectionEquality().hash(phone) ^
      const DeepCollectionEquality().hash(countryCode) ^
      runtimeType.hashCode;
}

extension $VerifyOTPExtension on VerifyOTP {
  VerifyOTP copyWith({
    String? requestId,
    String? otp,
    String? phone,
    String? countryCode,
  }) {
    return VerifyOTP(
      requestId: requestId ?? this.requestId,
      otp: otp ?? this.otp,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
    );
  }

  VerifyOTP copyWithWrapped({
    Wrapped<String>? requestId,
    Wrapped<String>? otp,
    Wrapped<String>? phone,
    Wrapped<String>? countryCode,
  }) {
    return VerifyOTP(
      requestId: (requestId != null ? requestId.value : this.requestId),
      otp: (otp != null ? otp.value : this.otp),
      phone: (phone != null ? phone.value : this.phone),
      countryCode: (countryCode != null ? countryCode.value : this.countryCode),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VerifyOTPResponse {
  const VerifyOTPResponse({required this.isVerify});

  factory VerifyOTPResponse.fromJson(Map<String, dynamic> json) =>
      _$VerifyOTPResponseFromJson(json);

  static const toJsonFactory = _$VerifyOTPResponseToJson;
  Map<String, dynamic> toJson() => _$VerifyOTPResponseToJson(this);

  @JsonKey(name: 'is_verify')
  final bool isVerify;
  static const fromJsonFactory = _$VerifyOTPResponseFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VerifyOTPResponse &&
            (identical(other.isVerify, isVerify) ||
                const DeepCollectionEquality().equals(
                  other.isVerify,
                  isVerify,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(isVerify) ^ runtimeType.hashCode;
}

extension $VerifyOTPResponseExtension on VerifyOTPResponse {
  VerifyOTPResponse copyWith({bool? isVerify}) {
    return VerifyOTPResponse(isVerify: isVerify ?? this.isVerify);
  }

  VerifyOTPResponse copyWithWrapped({Wrapped<bool>? isVerify}) {
    return VerifyOTPResponse(
      isVerify: (isVerify != null ? isVerify.value : this.isVerify),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class VerifyResetPasswordToken {
  const VerifyResetPasswordToken({required this.token});

  factory VerifyResetPasswordToken.fromJson(Map<String, dynamic> json) =>
      _$VerifyResetPasswordTokenFromJson(json);

  static const toJsonFactory = _$VerifyResetPasswordTokenToJson;
  Map<String, dynamic> toJson() => _$VerifyResetPasswordTokenToJson(this);

  @JsonKey(name: 'token')
  final String token;
  static const fromJsonFactory = _$VerifyResetPasswordTokenFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is VerifyResetPasswordToken &&
            (identical(other.token, token) ||
                const DeepCollectionEquality().equals(other.token, token)));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(token) ^ runtimeType.hashCode;
}

extension $VerifyResetPasswordTokenExtension on VerifyResetPasswordToken {
  VerifyResetPasswordToken copyWith({String? token}) {
    return VerifyResetPasswordToken(token: token ?? this.token);
  }

  VerifyResetPasswordToken copyWithWrapped({Wrapped<String>? token}) {
    return VerifyResetPasswordToken(
      token: (token != null ? token.value : this.token),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class Wallet {
  const Wallet({
    required this.id,
    required this.createdDate,
    required this.updatedDate,
    required this.point,
    required this.carbonPoint,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) => _$WalletFromJson(json);

  static const toJsonFactory = _$WalletToJson;
  Map<String, dynamic> toJson() => _$WalletToJson(this);

  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  @JsonKey(name: 'updated_date')
  final DateTime updatedDate;
  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  static const fromJsonFactory = _$WalletFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is Wallet &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )) &&
            (identical(other.updatedDate, updatedDate) ||
                const DeepCollectionEquality().equals(
                  other.updatedDate,
                  updatedDate,
                )) &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      const DeepCollectionEquality().hash(updatedDate) ^
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      runtimeType.hashCode;
}

extension $WalletExtension on Wallet {
  Wallet copyWith({
    String? id,
    DateTime? createdDate,
    DateTime? updatedDate,
    int? point,
    double? carbonPoint,
  }) {
    return Wallet(
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
    );
  }

  Wallet copyWithWrapped({
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
    Wrapped<DateTime>? updatedDate,
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
  }) {
    return Wallet(
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
      updatedDate: (updatedDate != null ? updatedDate.value : this.updatedDate),
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
    );
  }
}

@JsonSerializable(explicitToJson: true)
class WalletTransaction {
  const WalletTransaction({
    required this.point,
    required this.carbonPoint,
    required this.transactionType,
    required this.id,
    required this.createdDate,
  });

  factory WalletTransaction.fromJson(Map<String, dynamic> json) =>
      _$WalletTransactionFromJson(json);

  static const toJsonFactory = _$WalletTransactionToJson;
  Map<String, dynamic> toJson() => _$WalletTransactionToJson(this);

  @JsonKey(name: 'point')
  final int point;
  @JsonKey(name: 'carbon_point')
  final double carbonPoint;
  @JsonKey(
    name: 'transaction_type',
    toJson: walletTransactionTransactionTypeToJson,
    fromJson: walletTransactionTransactionTypeFromJson,
  )
  final enums.WalletTransactionTransactionType transactionType;
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_date')
  final DateTime createdDate;
  static const fromJsonFactory = _$WalletTransactionFromJson;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is WalletTransaction &&
            (identical(other.point, point) ||
                const DeepCollectionEquality().equals(other.point, point)) &&
            (identical(other.carbonPoint, carbonPoint) ||
                const DeepCollectionEquality().equals(
                  other.carbonPoint,
                  carbonPoint,
                )) &&
            (identical(other.transactionType, transactionType) ||
                const DeepCollectionEquality().equals(
                  other.transactionType,
                  transactionType,
                )) &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)) &&
            (identical(other.createdDate, createdDate) ||
                const DeepCollectionEquality().equals(
                  other.createdDate,
                  createdDate,
                )));
  }

  @override
  String toString() => jsonEncode(this);

  @override
  int get hashCode =>
      const DeepCollectionEquality().hash(point) ^
      const DeepCollectionEquality().hash(carbonPoint) ^
      const DeepCollectionEquality().hash(transactionType) ^
      const DeepCollectionEquality().hash(id) ^
      const DeepCollectionEquality().hash(createdDate) ^
      runtimeType.hashCode;
}

extension $WalletTransactionExtension on WalletTransaction {
  WalletTransaction copyWith({
    int? point,
    double? carbonPoint,
    enums.WalletTransactionTransactionType? transactionType,
    String? id,
    DateTime? createdDate,
  }) {
    return WalletTransaction(
      point: point ?? this.point,
      carbonPoint: carbonPoint ?? this.carbonPoint,
      transactionType: transactionType ?? this.transactionType,
      id: id ?? this.id,
      createdDate: createdDate ?? this.createdDate,
    );
  }

  WalletTransaction copyWithWrapped({
    Wrapped<int>? point,
    Wrapped<double>? carbonPoint,
    Wrapped<enums.WalletTransactionTransactionType>? transactionType,
    Wrapped<String>? id,
    Wrapped<DateTime>? createdDate,
  }) {
    return WalletTransaction(
      point: (point != null ? point.value : this.point),
      carbonPoint: (carbonPoint != null ? carbonPoint.value : this.carbonPoint),
      transactionType: (transactionType != null
          ? transactionType.value
          : this.transactionType),
      id: (id != null ? id.value : this.id),
      createdDate: (createdDate != null ? createdDate.value : this.createdDate),
    );
  }
}

String? backOfficeUserRolesNullableToJson(
  enums.BackOfficeUserRoles? backOfficeUserRoles,
) {
  return backOfficeUserRoles?.value;
}

String? backOfficeUserRolesToJson(
  enums.BackOfficeUserRoles backOfficeUserRoles,
) {
  return backOfficeUserRoles.value;
}

enums.BackOfficeUserRoles backOfficeUserRolesFromJson(
  Object? backOfficeUserRoles, [
  enums.BackOfficeUserRoles? defaultValue,
]) {
  return enums.BackOfficeUserRoles.values.firstWhereOrNull(
        (e) => e.value == backOfficeUserRoles,
      ) ??
      defaultValue ??
      enums.BackOfficeUserRoles.swaggerGeneratedUnknown;
}

enums.BackOfficeUserRoles? backOfficeUserRolesNullableFromJson(
  Object? backOfficeUserRoles, [
  enums.BackOfficeUserRoles? defaultValue,
]) {
  if (backOfficeUserRoles == null) {
    return null;
  }
  return enums.BackOfficeUserRoles.values.firstWhereOrNull(
        (e) => e.value == backOfficeUserRoles,
      ) ??
      defaultValue;
}

String backOfficeUserRolesExplodedListToJson(
  List<enums.BackOfficeUserRoles>? backOfficeUserRoles,
) {
  return backOfficeUserRoles?.map((e) => e.value!).join(',') ?? '';
}

List<String> backOfficeUserRolesListToJson(
  List<enums.BackOfficeUserRoles>? backOfficeUserRoles,
) {
  if (backOfficeUserRoles == null) {
    return [];
  }

  return backOfficeUserRoles.map((e) => e.value!).toList();
}

List<enums.BackOfficeUserRoles> backOfficeUserRolesListFromJson(
  List? backOfficeUserRoles, [
  List<enums.BackOfficeUserRoles>? defaultValue,
]) {
  if (backOfficeUserRoles == null) {
    return defaultValue ?? [];
  }

  return backOfficeUserRoles
      .map((e) => backOfficeUserRolesFromJson(e.toString()))
      .toList();
}

List<enums.BackOfficeUserRoles>? backOfficeUserRolesNullableListFromJson(
  List? backOfficeUserRoles, [
  List<enums.BackOfficeUserRoles>? defaultValue,
]) {
  if (backOfficeUserRoles == null) {
    return defaultValue;
  }

  return backOfficeUserRoles
      .map((e) => backOfficeUserRolesFromJson(e.toString()))
      .toList();
}

String? bannerPositionNullableToJson(enums.BannerPosition? bannerPosition) {
  return bannerPosition?.value;
}

String? bannerPositionToJson(enums.BannerPosition bannerPosition) {
  return bannerPosition.value;
}

enums.BannerPosition bannerPositionFromJson(
  Object? bannerPosition, [
  enums.BannerPosition? defaultValue,
]) {
  return enums.BannerPosition.values.firstWhereOrNull(
        (e) => e.value == bannerPosition,
      ) ??
      defaultValue ??
      enums.BannerPosition.swaggerGeneratedUnknown;
}

enums.BannerPosition? bannerPositionNullableFromJson(
  Object? bannerPosition, [
  enums.BannerPosition? defaultValue,
]) {
  if (bannerPosition == null) {
    return null;
  }
  return enums.BannerPosition.values.firstWhereOrNull(
        (e) => e.value == bannerPosition,
      ) ??
      defaultValue;
}

String bannerPositionExplodedListToJson(
  List<enums.BannerPosition>? bannerPosition,
) {
  return bannerPosition?.map((e) => e.value!).join(',') ?? '';
}

List<String> bannerPositionListToJson(
  List<enums.BannerPosition>? bannerPosition,
) {
  if (bannerPosition == null) {
    return [];
  }

  return bannerPosition.map((e) => e.value!).toList();
}

List<enums.BannerPosition> bannerPositionListFromJson(
  List? bannerPosition, [
  List<enums.BannerPosition>? defaultValue,
]) {
  if (bannerPosition == null) {
    return defaultValue ?? [];
  }

  return bannerPosition
      .map((e) => bannerPositionFromJson(e.toString()))
      .toList();
}

List<enums.BannerPosition>? bannerPositionNullableListFromJson(
  List? bannerPosition, [
  List<enums.BannerPosition>? defaultValue,
]) {
  if (bannerPosition == null) {
    return defaultValue;
  }

  return bannerPosition
      .map((e) => bannerPositionFromJson(e.toString()))
      .toList();
}

String? bannerStatusNullableToJson(enums.BannerStatus? bannerStatus) {
  return bannerStatus?.value;
}

String? bannerStatusToJson(enums.BannerStatus bannerStatus) {
  return bannerStatus.value;
}

enums.BannerStatus bannerStatusFromJson(
  Object? bannerStatus, [
  enums.BannerStatus? defaultValue,
]) {
  return enums.BannerStatus.values.firstWhereOrNull(
        (e) => e.value == bannerStatus,
      ) ??
      defaultValue ??
      enums.BannerStatus.swaggerGeneratedUnknown;
}

enums.BannerStatus? bannerStatusNullableFromJson(
  Object? bannerStatus, [
  enums.BannerStatus? defaultValue,
]) {
  if (bannerStatus == null) {
    return null;
  }
  return enums.BannerStatus.values.firstWhereOrNull(
        (e) => e.value == bannerStatus,
      ) ??
      defaultValue;
}

String bannerStatusExplodedListToJson(List<enums.BannerStatus>? bannerStatus) {
  return bannerStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> bannerStatusListToJson(List<enums.BannerStatus>? bannerStatus) {
  if (bannerStatus == null) {
    return [];
  }

  return bannerStatus.map((e) => e.value!).toList();
}

List<enums.BannerStatus> bannerStatusListFromJson(
  List? bannerStatus, [
  List<enums.BannerStatus>? defaultValue,
]) {
  if (bannerStatus == null) {
    return defaultValue ?? [];
  }

  return bannerStatus.map((e) => bannerStatusFromJson(e.toString())).toList();
}

List<enums.BannerStatus>? bannerStatusNullableListFromJson(
  List? bannerStatus, [
  List<enums.BannerStatus>? defaultValue,
]) {
  if (bannerStatus == null) {
    return defaultValue;
  }

  return bannerStatus.map((e) => bannerStatusFromJson(e.toString())).toList();
}

String? campaignCampaignTypeNullableToJson(
  enums.CampaignCampaignType? campaignCampaignType,
) {
  return campaignCampaignType?.value;
}

String? campaignCampaignTypeToJson(
  enums.CampaignCampaignType campaignCampaignType,
) {
  return campaignCampaignType.value;
}

enums.CampaignCampaignType campaignCampaignTypeFromJson(
  Object? campaignCampaignType, [
  enums.CampaignCampaignType? defaultValue,
]) {
  return enums.CampaignCampaignType.values.firstWhereOrNull(
        (e) => e.value == campaignCampaignType,
      ) ??
      defaultValue ??
      enums.CampaignCampaignType.swaggerGeneratedUnknown;
}

enums.CampaignCampaignType? campaignCampaignTypeNullableFromJson(
  Object? campaignCampaignType, [
  enums.CampaignCampaignType? defaultValue,
]) {
  if (campaignCampaignType == null) {
    return null;
  }
  return enums.CampaignCampaignType.values.firstWhereOrNull(
        (e) => e.value == campaignCampaignType,
      ) ??
      defaultValue;
}

String campaignCampaignTypeExplodedListToJson(
  List<enums.CampaignCampaignType>? campaignCampaignType,
) {
  return campaignCampaignType?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignCampaignTypeListToJson(
  List<enums.CampaignCampaignType>? campaignCampaignType,
) {
  if (campaignCampaignType == null) {
    return [];
  }

  return campaignCampaignType.map((e) => e.value!).toList();
}

List<enums.CampaignCampaignType> campaignCampaignTypeListFromJson(
  List? campaignCampaignType, [
  List<enums.CampaignCampaignType>? defaultValue,
]) {
  if (campaignCampaignType == null) {
    return defaultValue ?? [];
  }

  return campaignCampaignType
      .map((e) => campaignCampaignTypeFromJson(e.toString()))
      .toList();
}

List<enums.CampaignCampaignType>? campaignCampaignTypeNullableListFromJson(
  List? campaignCampaignType, [
  List<enums.CampaignCampaignType>? defaultValue,
]) {
  if (campaignCampaignType == null) {
    return defaultValue;
  }

  return campaignCampaignType
      .map((e) => campaignCampaignTypeFromJson(e.toString()))
      .toList();
}

String? campaignCompleteConditionNullableToJson(
  enums.CampaignCompleteCondition? campaignCompleteCondition,
) {
  return campaignCompleteCondition?.value;
}

String? campaignCompleteConditionToJson(
  enums.CampaignCompleteCondition campaignCompleteCondition,
) {
  return campaignCompleteCondition.value;
}

enums.CampaignCompleteCondition campaignCompleteConditionFromJson(
  Object? campaignCompleteCondition, [
  enums.CampaignCompleteCondition? defaultValue,
]) {
  return enums.CampaignCompleteCondition.values.firstWhereOrNull(
        (e) => e.value == campaignCompleteCondition,
      ) ??
      defaultValue ??
      enums.CampaignCompleteCondition.swaggerGeneratedUnknown;
}

enums.CampaignCompleteCondition? campaignCompleteConditionNullableFromJson(
  Object? campaignCompleteCondition, [
  enums.CampaignCompleteCondition? defaultValue,
]) {
  if (campaignCompleteCondition == null) {
    return null;
  }
  return enums.CampaignCompleteCondition.values.firstWhereOrNull(
        (e) => e.value == campaignCompleteCondition,
      ) ??
      defaultValue;
}

String campaignCompleteConditionExplodedListToJson(
  List<enums.CampaignCompleteCondition>? campaignCompleteCondition,
) {
  return campaignCompleteCondition?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignCompleteConditionListToJson(
  List<enums.CampaignCompleteCondition>? campaignCompleteCondition,
) {
  if (campaignCompleteCondition == null) {
    return [];
  }

  return campaignCompleteCondition.map((e) => e.value!).toList();
}

List<enums.CampaignCompleteCondition> campaignCompleteConditionListFromJson(
  List? campaignCompleteCondition, [
  List<enums.CampaignCompleteCondition>? defaultValue,
]) {
  if (campaignCompleteCondition == null) {
    return defaultValue ?? [];
  }

  return campaignCompleteCondition
      .map((e) => campaignCompleteConditionFromJson(e.toString()))
      .toList();
}

List<enums.CampaignCompleteCondition>?
campaignCompleteConditionNullableListFromJson(
  List? campaignCompleteCondition, [
  List<enums.CampaignCompleteCondition>? defaultValue,
]) {
  if (campaignCompleteCondition == null) {
    return defaultValue;
  }

  return campaignCompleteCondition
      .map((e) => campaignCompleteConditionFromJson(e.toString()))
      .toList();
}

String? campaignStatusNullableToJson(enums.CampaignStatus? campaignStatus) {
  return campaignStatus?.value;
}

String? campaignStatusToJson(enums.CampaignStatus campaignStatus) {
  return campaignStatus.value;
}

enums.CampaignStatus campaignStatusFromJson(
  Object? campaignStatus, [
  enums.CampaignStatus? defaultValue,
]) {
  return enums.CampaignStatus.values.firstWhereOrNull(
        (e) => e.value == campaignStatus,
      ) ??
      defaultValue ??
      enums.CampaignStatus.swaggerGeneratedUnknown;
}

enums.CampaignStatus? campaignStatusNullableFromJson(
  Object? campaignStatus, [
  enums.CampaignStatus? defaultValue,
]) {
  if (campaignStatus == null) {
    return null;
  }
  return enums.CampaignStatus.values.firstWhereOrNull(
        (e) => e.value == campaignStatus,
      ) ??
      defaultValue;
}

String campaignStatusExplodedListToJson(
  List<enums.CampaignStatus>? campaignStatus,
) {
  return campaignStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignStatusListToJson(
  List<enums.CampaignStatus>? campaignStatus,
) {
  if (campaignStatus == null) {
    return [];
  }

  return campaignStatus.map((e) => e.value!).toList();
}

List<enums.CampaignStatus> campaignStatusListFromJson(
  List? campaignStatus, [
  List<enums.CampaignStatus>? defaultValue,
]) {
  if (campaignStatus == null) {
    return defaultValue ?? [];
  }

  return campaignStatus
      .map((e) => campaignStatusFromJson(e.toString()))
      .toList();
}

List<enums.CampaignStatus>? campaignStatusNullableListFromJson(
  List? campaignStatus, [
  List<enums.CampaignStatus>? defaultValue,
]) {
  if (campaignStatus == null) {
    return defaultValue;
  }

  return campaignStatus
      .map((e) => campaignStatusFromJson(e.toString()))
      .toList();
}

String? campaignMissionMissionTypeNullableToJson(
  enums.CampaignMissionMissionType? campaignMissionMissionType,
) {
  return campaignMissionMissionType?.value;
}

String? campaignMissionMissionTypeToJson(
  enums.CampaignMissionMissionType campaignMissionMissionType,
) {
  return campaignMissionMissionType.value;
}

enums.CampaignMissionMissionType campaignMissionMissionTypeFromJson(
  Object? campaignMissionMissionType, [
  enums.CampaignMissionMissionType? defaultValue,
]) {
  return enums.CampaignMissionMissionType.values.firstWhereOrNull(
        (e) => e.value == campaignMissionMissionType,
      ) ??
      defaultValue ??
      enums.CampaignMissionMissionType.swaggerGeneratedUnknown;
}

enums.CampaignMissionMissionType? campaignMissionMissionTypeNullableFromJson(
  Object? campaignMissionMissionType, [
  enums.CampaignMissionMissionType? defaultValue,
]) {
  if (campaignMissionMissionType == null) {
    return null;
  }
  return enums.CampaignMissionMissionType.values.firstWhereOrNull(
        (e) => e.value == campaignMissionMissionType,
      ) ??
      defaultValue;
}

String campaignMissionMissionTypeExplodedListToJson(
  List<enums.CampaignMissionMissionType>? campaignMissionMissionType,
) {
  return campaignMissionMissionType?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignMissionMissionTypeListToJson(
  List<enums.CampaignMissionMissionType>? campaignMissionMissionType,
) {
  if (campaignMissionMissionType == null) {
    return [];
  }

  return campaignMissionMissionType.map((e) => e.value!).toList();
}

List<enums.CampaignMissionMissionType> campaignMissionMissionTypeListFromJson(
  List? campaignMissionMissionType, [
  List<enums.CampaignMissionMissionType>? defaultValue,
]) {
  if (campaignMissionMissionType == null) {
    return defaultValue ?? [];
  }

  return campaignMissionMissionType
      .map((e) => campaignMissionMissionTypeFromJson(e.toString()))
      .toList();
}

List<enums.CampaignMissionMissionType>?
campaignMissionMissionTypeNullableListFromJson(
  List? campaignMissionMissionType, [
  List<enums.CampaignMissionMissionType>? defaultValue,
]) {
  if (campaignMissionMissionType == null) {
    return defaultValue;
  }

  return campaignMissionMissionType
      .map((e) => campaignMissionMissionTypeFromJson(e.toString()))
      .toList();
}

String? campaignMissionStatusNullableToJson(
  enums.CampaignMissionStatus? campaignMissionStatus,
) {
  return campaignMissionStatus?.value;
}

String? campaignMissionStatusToJson(
  enums.CampaignMissionStatus campaignMissionStatus,
) {
  return campaignMissionStatus.value;
}

enums.CampaignMissionStatus campaignMissionStatusFromJson(
  Object? campaignMissionStatus, [
  enums.CampaignMissionStatus? defaultValue,
]) {
  return enums.CampaignMissionStatus.values.firstWhereOrNull(
        (e) => e.value == campaignMissionStatus,
      ) ??
      defaultValue ??
      enums.CampaignMissionStatus.swaggerGeneratedUnknown;
}

enums.CampaignMissionStatus? campaignMissionStatusNullableFromJson(
  Object? campaignMissionStatus, [
  enums.CampaignMissionStatus? defaultValue,
]) {
  if (campaignMissionStatus == null) {
    return null;
  }
  return enums.CampaignMissionStatus.values.firstWhereOrNull(
        (e) => e.value == campaignMissionStatus,
      ) ??
      defaultValue;
}

String campaignMissionStatusExplodedListToJson(
  List<enums.CampaignMissionStatus>? campaignMissionStatus,
) {
  return campaignMissionStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignMissionStatusListToJson(
  List<enums.CampaignMissionStatus>? campaignMissionStatus,
) {
  if (campaignMissionStatus == null) {
    return [];
  }

  return campaignMissionStatus.map((e) => e.value!).toList();
}

List<enums.CampaignMissionStatus> campaignMissionStatusListFromJson(
  List? campaignMissionStatus, [
  List<enums.CampaignMissionStatus>? defaultValue,
]) {
  if (campaignMissionStatus == null) {
    return defaultValue ?? [];
  }

  return campaignMissionStatus
      .map((e) => campaignMissionStatusFromJson(e.toString()))
      .toList();
}

List<enums.CampaignMissionStatus>? campaignMissionStatusNullableListFromJson(
  List? campaignMissionStatus, [
  List<enums.CampaignMissionStatus>? defaultValue,
]) {
  if (campaignMissionStatus == null) {
    return defaultValue;
  }

  return campaignMissionStatus
      .map((e) => campaignMissionStatusFromJson(e.toString()))
      .toList();
}

String? campaignMissionPublicViewWithProgressMissionTypeNullableToJson(
  enums.CampaignMissionPublicViewWithProgressMissionType?
  campaignMissionPublicViewWithProgressMissionType,
) {
  return campaignMissionPublicViewWithProgressMissionType?.value;
}

String? campaignMissionPublicViewWithProgressMissionTypeToJson(
  enums.CampaignMissionPublicViewWithProgressMissionType
  campaignMissionPublicViewWithProgressMissionType,
) {
  return campaignMissionPublicViewWithProgressMissionType.value;
}

enums.CampaignMissionPublicViewWithProgressMissionType
campaignMissionPublicViewWithProgressMissionTypeFromJson(
  Object? campaignMissionPublicViewWithProgressMissionType, [
  enums.CampaignMissionPublicViewWithProgressMissionType? defaultValue,
]) {
  return enums.CampaignMissionPublicViewWithProgressMissionType.values
          .firstWhereOrNull(
            (e) => e.value == campaignMissionPublicViewWithProgressMissionType,
          ) ??
      defaultValue ??
      enums
          .CampaignMissionPublicViewWithProgressMissionType
          .swaggerGeneratedUnknown;
}

enums.CampaignMissionPublicViewWithProgressMissionType?
campaignMissionPublicViewWithProgressMissionTypeNullableFromJson(
  Object? campaignMissionPublicViewWithProgressMissionType, [
  enums.CampaignMissionPublicViewWithProgressMissionType? defaultValue,
]) {
  if (campaignMissionPublicViewWithProgressMissionType == null) {
    return null;
  }
  return enums.CampaignMissionPublicViewWithProgressMissionType.values
          .firstWhereOrNull(
            (e) => e.value == campaignMissionPublicViewWithProgressMissionType,
          ) ??
      defaultValue;
}

String campaignMissionPublicViewWithProgressMissionTypeExplodedListToJson(
  List<enums.CampaignMissionPublicViewWithProgressMissionType>?
  campaignMissionPublicViewWithProgressMissionType,
) {
  return campaignMissionPublicViewWithProgressMissionType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> campaignMissionPublicViewWithProgressMissionTypeListToJson(
  List<enums.CampaignMissionPublicViewWithProgressMissionType>?
  campaignMissionPublicViewWithProgressMissionType,
) {
  if (campaignMissionPublicViewWithProgressMissionType == null) {
    return [];
  }

  return campaignMissionPublicViewWithProgressMissionType
      .map((e) => e.value!)
      .toList();
}

List<enums.CampaignMissionPublicViewWithProgressMissionType>
campaignMissionPublicViewWithProgressMissionTypeListFromJson(
  List? campaignMissionPublicViewWithProgressMissionType, [
  List<enums.CampaignMissionPublicViewWithProgressMissionType>? defaultValue,
]) {
  if (campaignMissionPublicViewWithProgressMissionType == null) {
    return defaultValue ?? [];
  }

  return campaignMissionPublicViewWithProgressMissionType
      .map(
        (e) => campaignMissionPublicViewWithProgressMissionTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

List<enums.CampaignMissionPublicViewWithProgressMissionType>?
campaignMissionPublicViewWithProgressMissionTypeNullableListFromJson(
  List? campaignMissionPublicViewWithProgressMissionType, [
  List<enums.CampaignMissionPublicViewWithProgressMissionType>? defaultValue,
]) {
  if (campaignMissionPublicViewWithProgressMissionType == null) {
    return defaultValue;
  }

  return campaignMissionPublicViewWithProgressMissionType
      .map(
        (e) => campaignMissionPublicViewWithProgressMissionTypeFromJson(
          e.toString(),
        ),
      )
      .toList();
}

String? campaignMissionPublicViewWithProgressStatusNullableToJson(
  enums.CampaignMissionPublicViewWithProgressStatus?
  campaignMissionPublicViewWithProgressStatus,
) {
  return campaignMissionPublicViewWithProgressStatus?.value;
}

String? campaignMissionPublicViewWithProgressStatusToJson(
  enums.CampaignMissionPublicViewWithProgressStatus
  campaignMissionPublicViewWithProgressStatus,
) {
  return campaignMissionPublicViewWithProgressStatus.value;
}

enums.CampaignMissionPublicViewWithProgressStatus
campaignMissionPublicViewWithProgressStatusFromJson(
  Object? campaignMissionPublicViewWithProgressStatus, [
  enums.CampaignMissionPublicViewWithProgressStatus? defaultValue,
]) {
  return enums.CampaignMissionPublicViewWithProgressStatus.values
          .firstWhereOrNull(
            (e) => e.value == campaignMissionPublicViewWithProgressStatus,
          ) ??
      defaultValue ??
      enums.CampaignMissionPublicViewWithProgressStatus.swaggerGeneratedUnknown;
}

enums.CampaignMissionPublicViewWithProgressStatus?
campaignMissionPublicViewWithProgressStatusNullableFromJson(
  Object? campaignMissionPublicViewWithProgressStatus, [
  enums.CampaignMissionPublicViewWithProgressStatus? defaultValue,
]) {
  if (campaignMissionPublicViewWithProgressStatus == null) {
    return null;
  }
  return enums.CampaignMissionPublicViewWithProgressStatus.values
          .firstWhereOrNull(
            (e) => e.value == campaignMissionPublicViewWithProgressStatus,
          ) ??
      defaultValue;
}

String campaignMissionPublicViewWithProgressStatusExplodedListToJson(
  List<enums.CampaignMissionPublicViewWithProgressStatus>?
  campaignMissionPublicViewWithProgressStatus,
) {
  return campaignMissionPublicViewWithProgressStatus
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> campaignMissionPublicViewWithProgressStatusListToJson(
  List<enums.CampaignMissionPublicViewWithProgressStatus>?
  campaignMissionPublicViewWithProgressStatus,
) {
  if (campaignMissionPublicViewWithProgressStatus == null) {
    return [];
  }

  return campaignMissionPublicViewWithProgressStatus
      .map((e) => e.value!)
      .toList();
}

List<enums.CampaignMissionPublicViewWithProgressStatus>
campaignMissionPublicViewWithProgressStatusListFromJson(
  List? campaignMissionPublicViewWithProgressStatus, [
  List<enums.CampaignMissionPublicViewWithProgressStatus>? defaultValue,
]) {
  if (campaignMissionPublicViewWithProgressStatus == null) {
    return defaultValue ?? [];
  }

  return campaignMissionPublicViewWithProgressStatus
      .map(
        (e) =>
            campaignMissionPublicViewWithProgressStatusFromJson(e.toString()),
      )
      .toList();
}

List<enums.CampaignMissionPublicViewWithProgressStatus>?
campaignMissionPublicViewWithProgressStatusNullableListFromJson(
  List? campaignMissionPublicViewWithProgressStatus, [
  List<enums.CampaignMissionPublicViewWithProgressStatus>? defaultValue,
]) {
  if (campaignMissionPublicViewWithProgressStatus == null) {
    return defaultValue;
  }

  return campaignMissionPublicViewWithProgressStatus
      .map(
        (e) =>
            campaignMissionPublicViewWithProgressStatusFromJson(e.toString()),
      )
      .toList();
}

String? campaignPublicViewCampaignTypeNullableToJson(
  enums.CampaignPublicViewCampaignType? campaignPublicViewCampaignType,
) {
  return campaignPublicViewCampaignType?.value;
}

String? campaignPublicViewCampaignTypeToJson(
  enums.CampaignPublicViewCampaignType campaignPublicViewCampaignType,
) {
  return campaignPublicViewCampaignType.value;
}

enums.CampaignPublicViewCampaignType campaignPublicViewCampaignTypeFromJson(
  Object? campaignPublicViewCampaignType, [
  enums.CampaignPublicViewCampaignType? defaultValue,
]) {
  return enums.CampaignPublicViewCampaignType.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewCampaignType,
      ) ??
      defaultValue ??
      enums.CampaignPublicViewCampaignType.swaggerGeneratedUnknown;
}

enums.CampaignPublicViewCampaignType?
campaignPublicViewCampaignTypeNullableFromJson(
  Object? campaignPublicViewCampaignType, [
  enums.CampaignPublicViewCampaignType? defaultValue,
]) {
  if (campaignPublicViewCampaignType == null) {
    return null;
  }
  return enums.CampaignPublicViewCampaignType.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewCampaignType,
      ) ??
      defaultValue;
}

String campaignPublicViewCampaignTypeExplodedListToJson(
  List<enums.CampaignPublicViewCampaignType>? campaignPublicViewCampaignType,
) {
  return campaignPublicViewCampaignType?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignPublicViewCampaignTypeListToJson(
  List<enums.CampaignPublicViewCampaignType>? campaignPublicViewCampaignType,
) {
  if (campaignPublicViewCampaignType == null) {
    return [];
  }

  return campaignPublicViewCampaignType.map((e) => e.value!).toList();
}

List<enums.CampaignPublicViewCampaignType>
campaignPublicViewCampaignTypeListFromJson(
  List? campaignPublicViewCampaignType, [
  List<enums.CampaignPublicViewCampaignType>? defaultValue,
]) {
  if (campaignPublicViewCampaignType == null) {
    return defaultValue ?? [];
  }

  return campaignPublicViewCampaignType
      .map((e) => campaignPublicViewCampaignTypeFromJson(e.toString()))
      .toList();
}

List<enums.CampaignPublicViewCampaignType>?
campaignPublicViewCampaignTypeNullableListFromJson(
  List? campaignPublicViewCampaignType, [
  List<enums.CampaignPublicViewCampaignType>? defaultValue,
]) {
  if (campaignPublicViewCampaignType == null) {
    return defaultValue;
  }

  return campaignPublicViewCampaignType
      .map((e) => campaignPublicViewCampaignTypeFromJson(e.toString()))
      .toList();
}

String? campaignPublicViewCompleteConditionNullableToJson(
  enums.CampaignPublicViewCompleteCondition?
  campaignPublicViewCompleteCondition,
) {
  return campaignPublicViewCompleteCondition?.value;
}

String? campaignPublicViewCompleteConditionToJson(
  enums.CampaignPublicViewCompleteCondition campaignPublicViewCompleteCondition,
) {
  return campaignPublicViewCompleteCondition.value;
}

enums.CampaignPublicViewCompleteCondition
campaignPublicViewCompleteConditionFromJson(
  Object? campaignPublicViewCompleteCondition, [
  enums.CampaignPublicViewCompleteCondition? defaultValue,
]) {
  return enums.CampaignPublicViewCompleteCondition.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewCompleteCondition,
      ) ??
      defaultValue ??
      enums.CampaignPublicViewCompleteCondition.swaggerGeneratedUnknown;
}

enums.CampaignPublicViewCompleteCondition?
campaignPublicViewCompleteConditionNullableFromJson(
  Object? campaignPublicViewCompleteCondition, [
  enums.CampaignPublicViewCompleteCondition? defaultValue,
]) {
  if (campaignPublicViewCompleteCondition == null) {
    return null;
  }
  return enums.CampaignPublicViewCompleteCondition.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewCompleteCondition,
      ) ??
      defaultValue;
}

String campaignPublicViewCompleteConditionExplodedListToJson(
  List<enums.CampaignPublicViewCompleteCondition>?
  campaignPublicViewCompleteCondition,
) {
  return campaignPublicViewCompleteCondition?.map((e) => e.value!).join(',') ??
      '';
}

List<String> campaignPublicViewCompleteConditionListToJson(
  List<enums.CampaignPublicViewCompleteCondition>?
  campaignPublicViewCompleteCondition,
) {
  if (campaignPublicViewCompleteCondition == null) {
    return [];
  }

  return campaignPublicViewCompleteCondition.map((e) => e.value!).toList();
}

List<enums.CampaignPublicViewCompleteCondition>
campaignPublicViewCompleteConditionListFromJson(
  List? campaignPublicViewCompleteCondition, [
  List<enums.CampaignPublicViewCompleteCondition>? defaultValue,
]) {
  if (campaignPublicViewCompleteCondition == null) {
    return defaultValue ?? [];
  }

  return campaignPublicViewCompleteCondition
      .map((e) => campaignPublicViewCompleteConditionFromJson(e.toString()))
      .toList();
}

List<enums.CampaignPublicViewCompleteCondition>?
campaignPublicViewCompleteConditionNullableListFromJson(
  List? campaignPublicViewCompleteCondition, [
  List<enums.CampaignPublicViewCompleteCondition>? defaultValue,
]) {
  if (campaignPublicViewCompleteCondition == null) {
    return defaultValue;
  }

  return campaignPublicViewCompleteCondition
      .map((e) => campaignPublicViewCompleteConditionFromJson(e.toString()))
      .toList();
}

String? campaignPublicViewStatusNullableToJson(
  enums.CampaignPublicViewStatus? campaignPublicViewStatus,
) {
  return campaignPublicViewStatus?.value;
}

String? campaignPublicViewStatusToJson(
  enums.CampaignPublicViewStatus campaignPublicViewStatus,
) {
  return campaignPublicViewStatus.value;
}

enums.CampaignPublicViewStatus campaignPublicViewStatusFromJson(
  Object? campaignPublicViewStatus, [
  enums.CampaignPublicViewStatus? defaultValue,
]) {
  return enums.CampaignPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewStatus,
      ) ??
      defaultValue ??
      enums.CampaignPublicViewStatus.swaggerGeneratedUnknown;
}

enums.CampaignPublicViewStatus? campaignPublicViewStatusNullableFromJson(
  Object? campaignPublicViewStatus, [
  enums.CampaignPublicViewStatus? defaultValue,
]) {
  if (campaignPublicViewStatus == null) {
    return null;
  }
  return enums.CampaignPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewStatus,
      ) ??
      defaultValue;
}

String campaignPublicViewStatusExplodedListToJson(
  List<enums.CampaignPublicViewStatus>? campaignPublicViewStatus,
) {
  return campaignPublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignPublicViewStatusListToJson(
  List<enums.CampaignPublicViewStatus>? campaignPublicViewStatus,
) {
  if (campaignPublicViewStatus == null) {
    return [];
  }

  return campaignPublicViewStatus.map((e) => e.value!).toList();
}

List<enums.CampaignPublicViewStatus> campaignPublicViewStatusListFromJson(
  List? campaignPublicViewStatus, [
  List<enums.CampaignPublicViewStatus>? defaultValue,
]) {
  if (campaignPublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return campaignPublicViewStatus
      .map((e) => campaignPublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.CampaignPublicViewStatus>?
campaignPublicViewStatusNullableListFromJson(
  List? campaignPublicViewStatus, [
  List<enums.CampaignPublicViewStatus>? defaultValue,
]) {
  if (campaignPublicViewStatus == null) {
    return defaultValue;
  }

  return campaignPublicViewStatus
      .map((e) => campaignPublicViewStatusFromJson(e.toString()))
      .toList();
}

String? campaignPublicViewWithMetaCampaignTypeNullableToJson(
  enums.CampaignPublicViewWithMetaCampaignType?
  campaignPublicViewWithMetaCampaignType,
) {
  return campaignPublicViewWithMetaCampaignType?.value;
}

String? campaignPublicViewWithMetaCampaignTypeToJson(
  enums.CampaignPublicViewWithMetaCampaignType
  campaignPublicViewWithMetaCampaignType,
) {
  return campaignPublicViewWithMetaCampaignType.value;
}

enums.CampaignPublicViewWithMetaCampaignType
campaignPublicViewWithMetaCampaignTypeFromJson(
  Object? campaignPublicViewWithMetaCampaignType, [
  enums.CampaignPublicViewWithMetaCampaignType? defaultValue,
]) {
  return enums.CampaignPublicViewWithMetaCampaignType.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewWithMetaCampaignType,
      ) ??
      defaultValue ??
      enums.CampaignPublicViewWithMetaCampaignType.swaggerGeneratedUnknown;
}

enums.CampaignPublicViewWithMetaCampaignType?
campaignPublicViewWithMetaCampaignTypeNullableFromJson(
  Object? campaignPublicViewWithMetaCampaignType, [
  enums.CampaignPublicViewWithMetaCampaignType? defaultValue,
]) {
  if (campaignPublicViewWithMetaCampaignType == null) {
    return null;
  }
  return enums.CampaignPublicViewWithMetaCampaignType.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewWithMetaCampaignType,
      ) ??
      defaultValue;
}

String campaignPublicViewWithMetaCampaignTypeExplodedListToJson(
  List<enums.CampaignPublicViewWithMetaCampaignType>?
  campaignPublicViewWithMetaCampaignType,
) {
  return campaignPublicViewWithMetaCampaignType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> campaignPublicViewWithMetaCampaignTypeListToJson(
  List<enums.CampaignPublicViewWithMetaCampaignType>?
  campaignPublicViewWithMetaCampaignType,
) {
  if (campaignPublicViewWithMetaCampaignType == null) {
    return [];
  }

  return campaignPublicViewWithMetaCampaignType.map((e) => e.value!).toList();
}

List<enums.CampaignPublicViewWithMetaCampaignType>
campaignPublicViewWithMetaCampaignTypeListFromJson(
  List? campaignPublicViewWithMetaCampaignType, [
  List<enums.CampaignPublicViewWithMetaCampaignType>? defaultValue,
]) {
  if (campaignPublicViewWithMetaCampaignType == null) {
    return defaultValue ?? [];
  }

  return campaignPublicViewWithMetaCampaignType
      .map((e) => campaignPublicViewWithMetaCampaignTypeFromJson(e.toString()))
      .toList();
}

List<enums.CampaignPublicViewWithMetaCampaignType>?
campaignPublicViewWithMetaCampaignTypeNullableListFromJson(
  List? campaignPublicViewWithMetaCampaignType, [
  List<enums.CampaignPublicViewWithMetaCampaignType>? defaultValue,
]) {
  if (campaignPublicViewWithMetaCampaignType == null) {
    return defaultValue;
  }

  return campaignPublicViewWithMetaCampaignType
      .map((e) => campaignPublicViewWithMetaCampaignTypeFromJson(e.toString()))
      .toList();
}

String? campaignPublicViewWithMetaCompleteConditionNullableToJson(
  enums.CampaignPublicViewWithMetaCompleteCondition?
  campaignPublicViewWithMetaCompleteCondition,
) {
  return campaignPublicViewWithMetaCompleteCondition?.value;
}

String? campaignPublicViewWithMetaCompleteConditionToJson(
  enums.CampaignPublicViewWithMetaCompleteCondition
  campaignPublicViewWithMetaCompleteCondition,
) {
  return campaignPublicViewWithMetaCompleteCondition.value;
}

enums.CampaignPublicViewWithMetaCompleteCondition
campaignPublicViewWithMetaCompleteConditionFromJson(
  Object? campaignPublicViewWithMetaCompleteCondition, [
  enums.CampaignPublicViewWithMetaCompleteCondition? defaultValue,
]) {
  return enums.CampaignPublicViewWithMetaCompleteCondition.values
          .firstWhereOrNull(
            (e) => e.value == campaignPublicViewWithMetaCompleteCondition,
          ) ??
      defaultValue ??
      enums.CampaignPublicViewWithMetaCompleteCondition.swaggerGeneratedUnknown;
}

enums.CampaignPublicViewWithMetaCompleteCondition?
campaignPublicViewWithMetaCompleteConditionNullableFromJson(
  Object? campaignPublicViewWithMetaCompleteCondition, [
  enums.CampaignPublicViewWithMetaCompleteCondition? defaultValue,
]) {
  if (campaignPublicViewWithMetaCompleteCondition == null) {
    return null;
  }
  return enums.CampaignPublicViewWithMetaCompleteCondition.values
          .firstWhereOrNull(
            (e) => e.value == campaignPublicViewWithMetaCompleteCondition,
          ) ??
      defaultValue;
}

String campaignPublicViewWithMetaCompleteConditionExplodedListToJson(
  List<enums.CampaignPublicViewWithMetaCompleteCondition>?
  campaignPublicViewWithMetaCompleteCondition,
) {
  return campaignPublicViewWithMetaCompleteCondition
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> campaignPublicViewWithMetaCompleteConditionListToJson(
  List<enums.CampaignPublicViewWithMetaCompleteCondition>?
  campaignPublicViewWithMetaCompleteCondition,
) {
  if (campaignPublicViewWithMetaCompleteCondition == null) {
    return [];
  }

  return campaignPublicViewWithMetaCompleteCondition
      .map((e) => e.value!)
      .toList();
}

List<enums.CampaignPublicViewWithMetaCompleteCondition>
campaignPublicViewWithMetaCompleteConditionListFromJson(
  List? campaignPublicViewWithMetaCompleteCondition, [
  List<enums.CampaignPublicViewWithMetaCompleteCondition>? defaultValue,
]) {
  if (campaignPublicViewWithMetaCompleteCondition == null) {
    return defaultValue ?? [];
  }

  return campaignPublicViewWithMetaCompleteCondition
      .map(
        (e) =>
            campaignPublicViewWithMetaCompleteConditionFromJson(e.toString()),
      )
      .toList();
}

List<enums.CampaignPublicViewWithMetaCompleteCondition>?
campaignPublicViewWithMetaCompleteConditionNullableListFromJson(
  List? campaignPublicViewWithMetaCompleteCondition, [
  List<enums.CampaignPublicViewWithMetaCompleteCondition>? defaultValue,
]) {
  if (campaignPublicViewWithMetaCompleteCondition == null) {
    return defaultValue;
  }

  return campaignPublicViewWithMetaCompleteCondition
      .map(
        (e) =>
            campaignPublicViewWithMetaCompleteConditionFromJson(e.toString()),
      )
      .toList();
}

String? campaignPublicViewWithMetaStatusNullableToJson(
  enums.CampaignPublicViewWithMetaStatus? campaignPublicViewWithMetaStatus,
) {
  return campaignPublicViewWithMetaStatus?.value;
}

String? campaignPublicViewWithMetaStatusToJson(
  enums.CampaignPublicViewWithMetaStatus campaignPublicViewWithMetaStatus,
) {
  return campaignPublicViewWithMetaStatus.value;
}

enums.CampaignPublicViewWithMetaStatus campaignPublicViewWithMetaStatusFromJson(
  Object? campaignPublicViewWithMetaStatus, [
  enums.CampaignPublicViewWithMetaStatus? defaultValue,
]) {
  return enums.CampaignPublicViewWithMetaStatus.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewWithMetaStatus,
      ) ??
      defaultValue ??
      enums.CampaignPublicViewWithMetaStatus.swaggerGeneratedUnknown;
}

enums.CampaignPublicViewWithMetaStatus?
campaignPublicViewWithMetaStatusNullableFromJson(
  Object? campaignPublicViewWithMetaStatus, [
  enums.CampaignPublicViewWithMetaStatus? defaultValue,
]) {
  if (campaignPublicViewWithMetaStatus == null) {
    return null;
  }
  return enums.CampaignPublicViewWithMetaStatus.values.firstWhereOrNull(
        (e) => e.value == campaignPublicViewWithMetaStatus,
      ) ??
      defaultValue;
}

String campaignPublicViewWithMetaStatusExplodedListToJson(
  List<enums.CampaignPublicViewWithMetaStatus>?
  campaignPublicViewWithMetaStatus,
) {
  return campaignPublicViewWithMetaStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignPublicViewWithMetaStatusListToJson(
  List<enums.CampaignPublicViewWithMetaStatus>?
  campaignPublicViewWithMetaStatus,
) {
  if (campaignPublicViewWithMetaStatus == null) {
    return [];
  }

  return campaignPublicViewWithMetaStatus.map((e) => e.value!).toList();
}

List<enums.CampaignPublicViewWithMetaStatus>
campaignPublicViewWithMetaStatusListFromJson(
  List? campaignPublicViewWithMetaStatus, [
  List<enums.CampaignPublicViewWithMetaStatus>? defaultValue,
]) {
  if (campaignPublicViewWithMetaStatus == null) {
    return defaultValue ?? [];
  }

  return campaignPublicViewWithMetaStatus
      .map((e) => campaignPublicViewWithMetaStatusFromJson(e.toString()))
      .toList();
}

List<enums.CampaignPublicViewWithMetaStatus>?
campaignPublicViewWithMetaStatusNullableListFromJson(
  List? campaignPublicViewWithMetaStatus, [
  List<enums.CampaignPublicViewWithMetaStatus>? defaultValue,
]) {
  if (campaignPublicViewWithMetaStatus == null) {
    return defaultValue;
  }

  return campaignPublicViewWithMetaStatus
      .map((e) => campaignPublicViewWithMetaStatusFromJson(e.toString()))
      .toList();
}

String? campaignTicketStatusNullableToJson(
  enums.CampaignTicketStatus? campaignTicketStatus,
) {
  return campaignTicketStatus?.value;
}

String? campaignTicketStatusToJson(
  enums.CampaignTicketStatus campaignTicketStatus,
) {
  return campaignTicketStatus.value;
}

enums.CampaignTicketStatus campaignTicketStatusFromJson(
  Object? campaignTicketStatus, [
  enums.CampaignTicketStatus? defaultValue,
]) {
  return enums.CampaignTicketStatus.values.firstWhereOrNull(
        (e) => e.value == campaignTicketStatus,
      ) ??
      defaultValue ??
      enums.CampaignTicketStatus.swaggerGeneratedUnknown;
}

enums.CampaignTicketStatus? campaignTicketStatusNullableFromJson(
  Object? campaignTicketStatus, [
  enums.CampaignTicketStatus? defaultValue,
]) {
  if (campaignTicketStatus == null) {
    return null;
  }
  return enums.CampaignTicketStatus.values.firstWhereOrNull(
        (e) => e.value == campaignTicketStatus,
      ) ??
      defaultValue;
}

String campaignTicketStatusExplodedListToJson(
  List<enums.CampaignTicketStatus>? campaignTicketStatus,
) {
  return campaignTicketStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignTicketStatusListToJson(
  List<enums.CampaignTicketStatus>? campaignTicketStatus,
) {
  if (campaignTicketStatus == null) {
    return [];
  }

  return campaignTicketStatus.map((e) => e.value!).toList();
}

List<enums.CampaignTicketStatus> campaignTicketStatusListFromJson(
  List? campaignTicketStatus, [
  List<enums.CampaignTicketStatus>? defaultValue,
]) {
  if (campaignTicketStatus == null) {
    return defaultValue ?? [];
  }

  return campaignTicketStatus
      .map((e) => campaignTicketStatusFromJson(e.toString()))
      .toList();
}

List<enums.CampaignTicketStatus>? campaignTicketStatusNullableListFromJson(
  List? campaignTicketStatus, [
  List<enums.CampaignTicketStatus>? defaultValue,
]) {
  if (campaignTicketStatus == null) {
    return defaultValue;
  }

  return campaignTicketStatus
      .map((e) => campaignTicketStatusFromJson(e.toString()))
      .toList();
}

String? campaignTicketPublicViewStatusNullableToJson(
  enums.CampaignTicketPublicViewStatus? campaignTicketPublicViewStatus,
) {
  return campaignTicketPublicViewStatus?.value;
}

String? campaignTicketPublicViewStatusToJson(
  enums.CampaignTicketPublicViewStatus campaignTicketPublicViewStatus,
) {
  return campaignTicketPublicViewStatus.value;
}

enums.CampaignTicketPublicViewStatus campaignTicketPublicViewStatusFromJson(
  Object? campaignTicketPublicViewStatus, [
  enums.CampaignTicketPublicViewStatus? defaultValue,
]) {
  return enums.CampaignTicketPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == campaignTicketPublicViewStatus,
      ) ??
      defaultValue ??
      enums.CampaignTicketPublicViewStatus.swaggerGeneratedUnknown;
}

enums.CampaignTicketPublicViewStatus?
campaignTicketPublicViewStatusNullableFromJson(
  Object? campaignTicketPublicViewStatus, [
  enums.CampaignTicketPublicViewStatus? defaultValue,
]) {
  if (campaignTicketPublicViewStatus == null) {
    return null;
  }
  return enums.CampaignTicketPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == campaignTicketPublicViewStatus,
      ) ??
      defaultValue;
}

String campaignTicketPublicViewStatusExplodedListToJson(
  List<enums.CampaignTicketPublicViewStatus>? campaignTicketPublicViewStatus,
) {
  return campaignTicketPublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignTicketPublicViewStatusListToJson(
  List<enums.CampaignTicketPublicViewStatus>? campaignTicketPublicViewStatus,
) {
  if (campaignTicketPublicViewStatus == null) {
    return [];
  }

  return campaignTicketPublicViewStatus.map((e) => e.value!).toList();
}

List<enums.CampaignTicketPublicViewStatus>
campaignTicketPublicViewStatusListFromJson(
  List? campaignTicketPublicViewStatus, [
  List<enums.CampaignTicketPublicViewStatus>? defaultValue,
]) {
  if (campaignTicketPublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return campaignTicketPublicViewStatus
      .map((e) => campaignTicketPublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.CampaignTicketPublicViewStatus>?
campaignTicketPublicViewStatusNullableListFromJson(
  List? campaignTicketPublicViewStatus, [
  List<enums.CampaignTicketPublicViewStatus>? defaultValue,
]) {
  if (campaignTicketPublicViewStatus == null) {
    return defaultValue;
  }

  return campaignTicketPublicViewStatus
      .map((e) => campaignTicketPublicViewStatusFromJson(e.toString()))
      .toList();
}

String? campaignUserRoleRolesNullableToJson(
  enums.CampaignUserRoleRoles? campaignUserRoleRoles,
) {
  return campaignUserRoleRoles?.value;
}

String? campaignUserRoleRolesToJson(
  enums.CampaignUserRoleRoles campaignUserRoleRoles,
) {
  return campaignUserRoleRoles.value;
}

enums.CampaignUserRoleRoles campaignUserRoleRolesFromJson(
  Object? campaignUserRoleRoles, [
  enums.CampaignUserRoleRoles? defaultValue,
]) {
  return enums.CampaignUserRoleRoles.values.firstWhereOrNull(
        (e) => e.value == campaignUserRoleRoles,
      ) ??
      defaultValue ??
      enums.CampaignUserRoleRoles.swaggerGeneratedUnknown;
}

enums.CampaignUserRoleRoles? campaignUserRoleRolesNullableFromJson(
  Object? campaignUserRoleRoles, [
  enums.CampaignUserRoleRoles? defaultValue,
]) {
  if (campaignUserRoleRoles == null) {
    return null;
  }
  return enums.CampaignUserRoleRoles.values.firstWhereOrNull(
        (e) => e.value == campaignUserRoleRoles,
      ) ??
      defaultValue;
}

String campaignUserRoleRolesExplodedListToJson(
  List<enums.CampaignUserRoleRoles>? campaignUserRoleRoles,
) {
  return campaignUserRoleRoles?.map((e) => e.value!).join(',') ?? '';
}

List<String> campaignUserRoleRolesListToJson(
  List<enums.CampaignUserRoleRoles>? campaignUserRoleRoles,
) {
  if (campaignUserRoleRoles == null) {
    return [];
  }

  return campaignUserRoleRoles.map((e) => e.value!).toList();
}

List<enums.CampaignUserRoleRoles> campaignUserRoleRolesListFromJson(
  List? campaignUserRoleRoles, [
  List<enums.CampaignUserRoleRoles>? defaultValue,
]) {
  if (campaignUserRoleRoles == null) {
    return defaultValue ?? [];
  }

  return campaignUserRoleRoles
      .map((e) => campaignUserRoleRolesFromJson(e.toString()))
      .toList();
}

List<enums.CampaignUserRoleRoles>? campaignUserRoleRolesNullableListFromJson(
  List? campaignUserRoleRoles, [
  List<enums.CampaignUserRoleRoles>? defaultValue,
]) {
  if (campaignUserRoleRoles == null) {
    return defaultValue;
  }

  return campaignUserRoleRoles
      .map((e) => campaignUserRoleRolesFromJson(e.toString()))
      .toList();
}

String? challengeStatusNullableToJson(enums.ChallengeStatus? challengeStatus) {
  return challengeStatus?.value;
}

String? challengeStatusToJson(enums.ChallengeStatus challengeStatus) {
  return challengeStatus.value;
}

enums.ChallengeStatus challengeStatusFromJson(
  Object? challengeStatus, [
  enums.ChallengeStatus? defaultValue,
]) {
  return enums.ChallengeStatus.values.firstWhereOrNull(
        (e) => e.value == challengeStatus,
      ) ??
      defaultValue ??
      enums.ChallengeStatus.swaggerGeneratedUnknown;
}

enums.ChallengeStatus? challengeStatusNullableFromJson(
  Object? challengeStatus, [
  enums.ChallengeStatus? defaultValue,
]) {
  if (challengeStatus == null) {
    return null;
  }
  return enums.ChallengeStatus.values.firstWhereOrNull(
        (e) => e.value == challengeStatus,
      ) ??
      defaultValue;
}

String challengeStatusExplodedListToJson(
  List<enums.ChallengeStatus>? challengeStatus,
) {
  return challengeStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> challengeStatusListToJson(
  List<enums.ChallengeStatus>? challengeStatus,
) {
  if (challengeStatus == null) {
    return [];
  }

  return challengeStatus.map((e) => e.value!).toList();
}

List<enums.ChallengeStatus> challengeStatusListFromJson(
  List? challengeStatus, [
  List<enums.ChallengeStatus>? defaultValue,
]) {
  if (challengeStatus == null) {
    return defaultValue ?? [];
  }

  return challengeStatus
      .map((e) => challengeStatusFromJson(e.toString()))
      .toList();
}

List<enums.ChallengeStatus>? challengeStatusNullableListFromJson(
  List? challengeStatus, [
  List<enums.ChallengeStatus>? defaultValue,
]) {
  if (challengeStatus == null) {
    return defaultValue;
  }

  return challengeStatus
      .map((e) => challengeStatusFromJson(e.toString()))
      .toList();
}

String? challengePublicViewStatusNullableToJson(
  enums.ChallengePublicViewStatus? challengePublicViewStatus,
) {
  return challengePublicViewStatus?.value;
}

String? challengePublicViewStatusToJson(
  enums.ChallengePublicViewStatus challengePublicViewStatus,
) {
  return challengePublicViewStatus.value;
}

enums.ChallengePublicViewStatus challengePublicViewStatusFromJson(
  Object? challengePublicViewStatus, [
  enums.ChallengePublicViewStatus? defaultValue,
]) {
  return enums.ChallengePublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == challengePublicViewStatus,
      ) ??
      defaultValue ??
      enums.ChallengePublicViewStatus.swaggerGeneratedUnknown;
}

enums.ChallengePublicViewStatus? challengePublicViewStatusNullableFromJson(
  Object? challengePublicViewStatus, [
  enums.ChallengePublicViewStatus? defaultValue,
]) {
  if (challengePublicViewStatus == null) {
    return null;
  }
  return enums.ChallengePublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == challengePublicViewStatus,
      ) ??
      defaultValue;
}

String challengePublicViewStatusExplodedListToJson(
  List<enums.ChallengePublicViewStatus>? challengePublicViewStatus,
) {
  return challengePublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> challengePublicViewStatusListToJson(
  List<enums.ChallengePublicViewStatus>? challengePublicViewStatus,
) {
  if (challengePublicViewStatus == null) {
    return [];
  }

  return challengePublicViewStatus.map((e) => e.value!).toList();
}

List<enums.ChallengePublicViewStatus> challengePublicViewStatusListFromJson(
  List? challengePublicViewStatus, [
  List<enums.ChallengePublicViewStatus>? defaultValue,
]) {
  if (challengePublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return challengePublicViewStatus
      .map((e) => challengePublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.ChallengePublicViewStatus>?
challengePublicViewStatusNullableListFromJson(
  List? challengePublicViewStatus, [
  List<enums.ChallengePublicViewStatus>? defaultValue,
]) {
  if (challengePublicViewStatus == null) {
    return defaultValue;
  }

  return challengePublicViewStatus
      .map((e) => challengePublicViewStatusFromJson(e.toString()))
      .toList();
}

String? challengeWithJoinedTeamStatusNullableToJson(
  enums.ChallengeWithJoinedTeamStatus? challengeWithJoinedTeamStatus,
) {
  return challengeWithJoinedTeamStatus?.value;
}

String? challengeWithJoinedTeamStatusToJson(
  enums.ChallengeWithJoinedTeamStatus challengeWithJoinedTeamStatus,
) {
  return challengeWithJoinedTeamStatus.value;
}

enums.ChallengeWithJoinedTeamStatus challengeWithJoinedTeamStatusFromJson(
  Object? challengeWithJoinedTeamStatus, [
  enums.ChallengeWithJoinedTeamStatus? defaultValue,
]) {
  return enums.ChallengeWithJoinedTeamStatus.values.firstWhereOrNull(
        (e) => e.value == challengeWithJoinedTeamStatus,
      ) ??
      defaultValue ??
      enums.ChallengeWithJoinedTeamStatus.swaggerGeneratedUnknown;
}

enums.ChallengeWithJoinedTeamStatus?
challengeWithJoinedTeamStatusNullableFromJson(
  Object? challengeWithJoinedTeamStatus, [
  enums.ChallengeWithJoinedTeamStatus? defaultValue,
]) {
  if (challengeWithJoinedTeamStatus == null) {
    return null;
  }
  return enums.ChallengeWithJoinedTeamStatus.values.firstWhereOrNull(
        (e) => e.value == challengeWithJoinedTeamStatus,
      ) ??
      defaultValue;
}

String challengeWithJoinedTeamStatusExplodedListToJson(
  List<enums.ChallengeWithJoinedTeamStatus>? challengeWithJoinedTeamStatus,
) {
  return challengeWithJoinedTeamStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> challengeWithJoinedTeamStatusListToJson(
  List<enums.ChallengeWithJoinedTeamStatus>? challengeWithJoinedTeamStatus,
) {
  if (challengeWithJoinedTeamStatus == null) {
    return [];
  }

  return challengeWithJoinedTeamStatus.map((e) => e.value!).toList();
}

List<enums.ChallengeWithJoinedTeamStatus>
challengeWithJoinedTeamStatusListFromJson(
  List? challengeWithJoinedTeamStatus, [
  List<enums.ChallengeWithJoinedTeamStatus>? defaultValue,
]) {
  if (challengeWithJoinedTeamStatus == null) {
    return defaultValue ?? [];
  }

  return challengeWithJoinedTeamStatus
      .map((e) => challengeWithJoinedTeamStatusFromJson(e.toString()))
      .toList();
}

List<enums.ChallengeWithJoinedTeamStatus>?
challengeWithJoinedTeamStatusNullableListFromJson(
  List? challengeWithJoinedTeamStatus, [
  List<enums.ChallengeWithJoinedTeamStatus>? defaultValue,
]) {
  if (challengeWithJoinedTeamStatus == null) {
    return defaultValue;
  }

  return challengeWithJoinedTeamStatus
      .map((e) => challengeWithJoinedTeamStatusFromJson(e.toString()))
      .toList();
}

String? createBackOfficeUserInfoRolesNullableToJson(
  enums.CreateBackOfficeUserInfoRoles? createBackOfficeUserInfoRoles,
) {
  return createBackOfficeUserInfoRoles?.value;
}

String? createBackOfficeUserInfoRolesToJson(
  enums.CreateBackOfficeUserInfoRoles createBackOfficeUserInfoRoles,
) {
  return createBackOfficeUserInfoRoles.value;
}

enums.CreateBackOfficeUserInfoRoles createBackOfficeUserInfoRolesFromJson(
  Object? createBackOfficeUserInfoRoles, [
  enums.CreateBackOfficeUserInfoRoles? defaultValue,
]) {
  return enums.CreateBackOfficeUserInfoRoles.values.firstWhereOrNull(
        (e) => e.value == createBackOfficeUserInfoRoles,
      ) ??
      defaultValue ??
      enums.CreateBackOfficeUserInfoRoles.swaggerGeneratedUnknown;
}

enums.CreateBackOfficeUserInfoRoles?
createBackOfficeUserInfoRolesNullableFromJson(
  Object? createBackOfficeUserInfoRoles, [
  enums.CreateBackOfficeUserInfoRoles? defaultValue,
]) {
  if (createBackOfficeUserInfoRoles == null) {
    return null;
  }
  return enums.CreateBackOfficeUserInfoRoles.values.firstWhereOrNull(
        (e) => e.value == createBackOfficeUserInfoRoles,
      ) ??
      defaultValue;
}

String createBackOfficeUserInfoRolesExplodedListToJson(
  List<enums.CreateBackOfficeUserInfoRoles>? createBackOfficeUserInfoRoles,
) {
  return createBackOfficeUserInfoRoles?.map((e) => e.value!).join(',') ?? '';
}

List<String> createBackOfficeUserInfoRolesListToJson(
  List<enums.CreateBackOfficeUserInfoRoles>? createBackOfficeUserInfoRoles,
) {
  if (createBackOfficeUserInfoRoles == null) {
    return [];
  }

  return createBackOfficeUserInfoRoles.map((e) => e.value!).toList();
}

List<enums.CreateBackOfficeUserInfoRoles>
createBackOfficeUserInfoRolesListFromJson(
  List? createBackOfficeUserInfoRoles, [
  List<enums.CreateBackOfficeUserInfoRoles>? defaultValue,
]) {
  if (createBackOfficeUserInfoRoles == null) {
    return defaultValue ?? [];
  }

  return createBackOfficeUserInfoRoles
      .map((e) => createBackOfficeUserInfoRolesFromJson(e.toString()))
      .toList();
}

List<enums.CreateBackOfficeUserInfoRoles>?
createBackOfficeUserInfoRolesNullableListFromJson(
  List? createBackOfficeUserInfoRoles, [
  List<enums.CreateBackOfficeUserInfoRoles>? defaultValue,
]) {
  if (createBackOfficeUserInfoRoles == null) {
    return defaultValue;
  }

  return createBackOfficeUserInfoRoles
      .map((e) => createBackOfficeUserInfoRolesFromJson(e.toString()))
      .toList();
}

String? createOrUpdateCampaignMissionMissionTypeNullableToJson(
  enums.CreateOrUpdateCampaignMissionMissionType?
  createOrUpdateCampaignMissionMissionType,
) {
  return createOrUpdateCampaignMissionMissionType?.value;
}

String? createOrUpdateCampaignMissionMissionTypeToJson(
  enums.CreateOrUpdateCampaignMissionMissionType
  createOrUpdateCampaignMissionMissionType,
) {
  return createOrUpdateCampaignMissionMissionType.value;
}

enums.CreateOrUpdateCampaignMissionMissionType
createOrUpdateCampaignMissionMissionTypeFromJson(
  Object? createOrUpdateCampaignMissionMissionType, [
  enums.CreateOrUpdateCampaignMissionMissionType? defaultValue,
]) {
  return enums.CreateOrUpdateCampaignMissionMissionType.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignMissionMissionType,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateCampaignMissionMissionType.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateCampaignMissionMissionType?
createOrUpdateCampaignMissionMissionTypeNullableFromJson(
  Object? createOrUpdateCampaignMissionMissionType, [
  enums.CreateOrUpdateCampaignMissionMissionType? defaultValue,
]) {
  if (createOrUpdateCampaignMissionMissionType == null) {
    return null;
  }
  return enums.CreateOrUpdateCampaignMissionMissionType.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignMissionMissionType,
      ) ??
      defaultValue;
}

String createOrUpdateCampaignMissionMissionTypeExplodedListToJson(
  List<enums.CreateOrUpdateCampaignMissionMissionType>?
  createOrUpdateCampaignMissionMissionType,
) {
  return createOrUpdateCampaignMissionMissionType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> createOrUpdateCampaignMissionMissionTypeListToJson(
  List<enums.CreateOrUpdateCampaignMissionMissionType>?
  createOrUpdateCampaignMissionMissionType,
) {
  if (createOrUpdateCampaignMissionMissionType == null) {
    return [];
  }

  return createOrUpdateCampaignMissionMissionType.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateCampaignMissionMissionType>
createOrUpdateCampaignMissionMissionTypeListFromJson(
  List? createOrUpdateCampaignMissionMissionType, [
  List<enums.CreateOrUpdateCampaignMissionMissionType>? defaultValue,
]) {
  if (createOrUpdateCampaignMissionMissionType == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateCampaignMissionMissionType
      .map(
        (e) => createOrUpdateCampaignMissionMissionTypeFromJson(e.toString()),
      )
      .toList();
}

List<enums.CreateOrUpdateCampaignMissionMissionType>?
createOrUpdateCampaignMissionMissionTypeNullableListFromJson(
  List? createOrUpdateCampaignMissionMissionType, [
  List<enums.CreateOrUpdateCampaignMissionMissionType>? defaultValue,
]) {
  if (createOrUpdateCampaignMissionMissionType == null) {
    return defaultValue;
  }

  return createOrUpdateCampaignMissionMissionType
      .map(
        (e) => createOrUpdateCampaignMissionMissionTypeFromJson(e.toString()),
      )
      .toList();
}

String? createOrUpdateCampaignMissionStatusNullableToJson(
  enums.CreateOrUpdateCampaignMissionStatus?
  createOrUpdateCampaignMissionStatus,
) {
  return createOrUpdateCampaignMissionStatus?.value;
}

String? createOrUpdateCampaignMissionStatusToJson(
  enums.CreateOrUpdateCampaignMissionStatus createOrUpdateCampaignMissionStatus,
) {
  return createOrUpdateCampaignMissionStatus.value;
}

enums.CreateOrUpdateCampaignMissionStatus
createOrUpdateCampaignMissionStatusFromJson(
  Object? createOrUpdateCampaignMissionStatus, [
  enums.CreateOrUpdateCampaignMissionStatus? defaultValue,
]) {
  return enums.CreateOrUpdateCampaignMissionStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignMissionStatus,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateCampaignMissionStatus.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateCampaignMissionStatus?
createOrUpdateCampaignMissionStatusNullableFromJson(
  Object? createOrUpdateCampaignMissionStatus, [
  enums.CreateOrUpdateCampaignMissionStatus? defaultValue,
]) {
  if (createOrUpdateCampaignMissionStatus == null) {
    return null;
  }
  return enums.CreateOrUpdateCampaignMissionStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignMissionStatus,
      ) ??
      defaultValue;
}

String createOrUpdateCampaignMissionStatusExplodedListToJson(
  List<enums.CreateOrUpdateCampaignMissionStatus>?
  createOrUpdateCampaignMissionStatus,
) {
  return createOrUpdateCampaignMissionStatus?.map((e) => e.value!).join(',') ??
      '';
}

List<String> createOrUpdateCampaignMissionStatusListToJson(
  List<enums.CreateOrUpdateCampaignMissionStatus>?
  createOrUpdateCampaignMissionStatus,
) {
  if (createOrUpdateCampaignMissionStatus == null) {
    return [];
  }

  return createOrUpdateCampaignMissionStatus.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateCampaignMissionStatus>
createOrUpdateCampaignMissionStatusListFromJson(
  List? createOrUpdateCampaignMissionStatus, [
  List<enums.CreateOrUpdateCampaignMissionStatus>? defaultValue,
]) {
  if (createOrUpdateCampaignMissionStatus == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateCampaignMissionStatus
      .map((e) => createOrUpdateCampaignMissionStatusFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateCampaignMissionStatus>?
createOrUpdateCampaignMissionStatusNullableListFromJson(
  List? createOrUpdateCampaignMissionStatus, [
  List<enums.CreateOrUpdateCampaignMissionStatus>? defaultValue,
]) {
  if (createOrUpdateCampaignMissionStatus == null) {
    return defaultValue;
  }

  return createOrUpdateCampaignMissionStatus
      .map((e) => createOrUpdateCampaignMissionStatusFromJson(e.toString()))
      .toList();
}

String? createOrUpdateCampaignTicketStatusNullableToJson(
  enums.CreateOrUpdateCampaignTicketStatus? createOrUpdateCampaignTicketStatus,
) {
  return createOrUpdateCampaignTicketStatus?.value;
}

String? createOrUpdateCampaignTicketStatusToJson(
  enums.CreateOrUpdateCampaignTicketStatus createOrUpdateCampaignTicketStatus,
) {
  return createOrUpdateCampaignTicketStatus.value;
}

enums.CreateOrUpdateCampaignTicketStatus
createOrUpdateCampaignTicketStatusFromJson(
  Object? createOrUpdateCampaignTicketStatus, [
  enums.CreateOrUpdateCampaignTicketStatus? defaultValue,
]) {
  return enums.CreateOrUpdateCampaignTicketStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignTicketStatus,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateCampaignTicketStatus.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateCampaignTicketStatus?
createOrUpdateCampaignTicketStatusNullableFromJson(
  Object? createOrUpdateCampaignTicketStatus, [
  enums.CreateOrUpdateCampaignTicketStatus? defaultValue,
]) {
  if (createOrUpdateCampaignTicketStatus == null) {
    return null;
  }
  return enums.CreateOrUpdateCampaignTicketStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignTicketStatus,
      ) ??
      defaultValue;
}

String createOrUpdateCampaignTicketStatusExplodedListToJson(
  List<enums.CreateOrUpdateCampaignTicketStatus>?
  createOrUpdateCampaignTicketStatus,
) {
  return createOrUpdateCampaignTicketStatus?.map((e) => e.value!).join(',') ??
      '';
}

List<String> createOrUpdateCampaignTicketStatusListToJson(
  List<enums.CreateOrUpdateCampaignTicketStatus>?
  createOrUpdateCampaignTicketStatus,
) {
  if (createOrUpdateCampaignTicketStatus == null) {
    return [];
  }

  return createOrUpdateCampaignTicketStatus.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateCampaignTicketStatus>
createOrUpdateCampaignTicketStatusListFromJson(
  List? createOrUpdateCampaignTicketStatus, [
  List<enums.CreateOrUpdateCampaignTicketStatus>? defaultValue,
]) {
  if (createOrUpdateCampaignTicketStatus == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateCampaignTicketStatus
      .map((e) => createOrUpdateCampaignTicketStatusFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateCampaignTicketStatus>?
createOrUpdateCampaignTicketStatusNullableListFromJson(
  List? createOrUpdateCampaignTicketStatus, [
  List<enums.CreateOrUpdateCampaignTicketStatus>? defaultValue,
]) {
  if (createOrUpdateCampaignTicketStatus == null) {
    return defaultValue;
  }

  return createOrUpdateCampaignTicketStatus
      .map((e) => createOrUpdateCampaignTicketStatusFromJson(e.toString()))
      .toList();
}

String? createOrUpdateCampaignUserRoleRolesNullableToJson(
  enums.CreateOrUpdateCampaignUserRoleRoles?
  createOrUpdateCampaignUserRoleRoles,
) {
  return createOrUpdateCampaignUserRoleRoles?.value;
}

String? createOrUpdateCampaignUserRoleRolesToJson(
  enums.CreateOrUpdateCampaignUserRoleRoles createOrUpdateCampaignUserRoleRoles,
) {
  return createOrUpdateCampaignUserRoleRoles.value;
}

enums.CreateOrUpdateCampaignUserRoleRoles
createOrUpdateCampaignUserRoleRolesFromJson(
  Object? createOrUpdateCampaignUserRoleRoles, [
  enums.CreateOrUpdateCampaignUserRoleRoles? defaultValue,
]) {
  return enums.CreateOrUpdateCampaignUserRoleRoles.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignUserRoleRoles,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateCampaignUserRoleRoles.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateCampaignUserRoleRoles?
createOrUpdateCampaignUserRoleRolesNullableFromJson(
  Object? createOrUpdateCampaignUserRoleRoles, [
  enums.CreateOrUpdateCampaignUserRoleRoles? defaultValue,
]) {
  if (createOrUpdateCampaignUserRoleRoles == null) {
    return null;
  }
  return enums.CreateOrUpdateCampaignUserRoleRoles.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateCampaignUserRoleRoles,
      ) ??
      defaultValue;
}

String createOrUpdateCampaignUserRoleRolesExplodedListToJson(
  List<enums.CreateOrUpdateCampaignUserRoleRoles>?
  createOrUpdateCampaignUserRoleRoles,
) {
  return createOrUpdateCampaignUserRoleRoles?.map((e) => e.value!).join(',') ??
      '';
}

List<String> createOrUpdateCampaignUserRoleRolesListToJson(
  List<enums.CreateOrUpdateCampaignUserRoleRoles>?
  createOrUpdateCampaignUserRoleRoles,
) {
  if (createOrUpdateCampaignUserRoleRoles == null) {
    return [];
  }

  return createOrUpdateCampaignUserRoleRoles.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateCampaignUserRoleRoles>
createOrUpdateCampaignUserRoleRolesListFromJson(
  List? createOrUpdateCampaignUserRoleRoles, [
  List<enums.CreateOrUpdateCampaignUserRoleRoles>? defaultValue,
]) {
  if (createOrUpdateCampaignUserRoleRoles == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateCampaignUserRoleRoles
      .map((e) => createOrUpdateCampaignUserRoleRolesFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateCampaignUserRoleRoles>?
createOrUpdateCampaignUserRoleRolesNullableListFromJson(
  List? createOrUpdateCampaignUserRoleRoles, [
  List<enums.CreateOrUpdateCampaignUserRoleRoles>? defaultValue,
]) {
  if (createOrUpdateCampaignUserRoleRoles == null) {
    return defaultValue;
  }

  return createOrUpdateCampaignUserRoleRoles
      .map((e) => createOrUpdateCampaignUserRoleRolesFromJson(e.toString()))
      .toList();
}

String? createOrUpdateHighlightHighlightTypeNullableToJson(
  enums.CreateOrUpdateHighlightHighlightType?
  createOrUpdateHighlightHighlightType,
) {
  return createOrUpdateHighlightHighlightType?.value;
}

String? createOrUpdateHighlightHighlightTypeToJson(
  enums.CreateOrUpdateHighlightHighlightType
  createOrUpdateHighlightHighlightType,
) {
  return createOrUpdateHighlightHighlightType.value;
}

enums.CreateOrUpdateHighlightHighlightType
createOrUpdateHighlightHighlightTypeFromJson(
  Object? createOrUpdateHighlightHighlightType, [
  enums.CreateOrUpdateHighlightHighlightType? defaultValue,
]) {
  return enums.CreateOrUpdateHighlightHighlightType.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateHighlightHighlightType,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateHighlightHighlightType.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateHighlightHighlightType?
createOrUpdateHighlightHighlightTypeNullableFromJson(
  Object? createOrUpdateHighlightHighlightType, [
  enums.CreateOrUpdateHighlightHighlightType? defaultValue,
]) {
  if (createOrUpdateHighlightHighlightType == null) {
    return null;
  }
  return enums.CreateOrUpdateHighlightHighlightType.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateHighlightHighlightType,
      ) ??
      defaultValue;
}

String createOrUpdateHighlightHighlightTypeExplodedListToJson(
  List<enums.CreateOrUpdateHighlightHighlightType>?
  createOrUpdateHighlightHighlightType,
) {
  return createOrUpdateHighlightHighlightType?.map((e) => e.value!).join(',') ??
      '';
}

List<String> createOrUpdateHighlightHighlightTypeListToJson(
  List<enums.CreateOrUpdateHighlightHighlightType>?
  createOrUpdateHighlightHighlightType,
) {
  if (createOrUpdateHighlightHighlightType == null) {
    return [];
  }

  return createOrUpdateHighlightHighlightType.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateHighlightHighlightType>
createOrUpdateHighlightHighlightTypeListFromJson(
  List? createOrUpdateHighlightHighlightType, [
  List<enums.CreateOrUpdateHighlightHighlightType>? defaultValue,
]) {
  if (createOrUpdateHighlightHighlightType == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateHighlightHighlightType
      .map((e) => createOrUpdateHighlightHighlightTypeFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateHighlightHighlightType>?
createOrUpdateHighlightHighlightTypeNullableListFromJson(
  List? createOrUpdateHighlightHighlightType, [
  List<enums.CreateOrUpdateHighlightHighlightType>? defaultValue,
]) {
  if (createOrUpdateHighlightHighlightType == null) {
    return defaultValue;
  }

  return createOrUpdateHighlightHighlightType
      .map((e) => createOrUpdateHighlightHighlightTypeFromJson(e.toString()))
      .toList();
}

String? createOrUpdateHighlightStatusNullableToJson(
  enums.CreateOrUpdateHighlightStatus? createOrUpdateHighlightStatus,
) {
  return createOrUpdateHighlightStatus?.value;
}

String? createOrUpdateHighlightStatusToJson(
  enums.CreateOrUpdateHighlightStatus createOrUpdateHighlightStatus,
) {
  return createOrUpdateHighlightStatus.value;
}

enums.CreateOrUpdateHighlightStatus createOrUpdateHighlightStatusFromJson(
  Object? createOrUpdateHighlightStatus, [
  enums.CreateOrUpdateHighlightStatus? defaultValue,
]) {
  return enums.CreateOrUpdateHighlightStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateHighlightStatus,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateHighlightStatus.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateHighlightStatus?
createOrUpdateHighlightStatusNullableFromJson(
  Object? createOrUpdateHighlightStatus, [
  enums.CreateOrUpdateHighlightStatus? defaultValue,
]) {
  if (createOrUpdateHighlightStatus == null) {
    return null;
  }
  return enums.CreateOrUpdateHighlightStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateHighlightStatus,
      ) ??
      defaultValue;
}

String createOrUpdateHighlightStatusExplodedListToJson(
  List<enums.CreateOrUpdateHighlightStatus>? createOrUpdateHighlightStatus,
) {
  return createOrUpdateHighlightStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> createOrUpdateHighlightStatusListToJson(
  List<enums.CreateOrUpdateHighlightStatus>? createOrUpdateHighlightStatus,
) {
  if (createOrUpdateHighlightStatus == null) {
    return [];
  }

  return createOrUpdateHighlightStatus.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateHighlightStatus>
createOrUpdateHighlightStatusListFromJson(
  List? createOrUpdateHighlightStatus, [
  List<enums.CreateOrUpdateHighlightStatus>? defaultValue,
]) {
  if (createOrUpdateHighlightStatus == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateHighlightStatus
      .map((e) => createOrUpdateHighlightStatusFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateHighlightStatus>?
createOrUpdateHighlightStatusNullableListFromJson(
  List? createOrUpdateHighlightStatus, [
  List<enums.CreateOrUpdateHighlightStatus>? defaultValue,
]) {
  if (createOrUpdateHighlightStatus == null) {
    return defaultValue;
  }

  return createOrUpdateHighlightStatus
      .map((e) => createOrUpdateHighlightStatusFromJson(e.toString()))
      .toList();
}

String? createOrUpdateTagTagTypeNullableToJson(
  enums.CreateOrUpdateTagTagType? createOrUpdateTagTagType,
) {
  return createOrUpdateTagTagType?.value;
}

String? createOrUpdateTagTagTypeToJson(
  enums.CreateOrUpdateTagTagType createOrUpdateTagTagType,
) {
  return createOrUpdateTagTagType.value;
}

enums.CreateOrUpdateTagTagType createOrUpdateTagTagTypeFromJson(
  Object? createOrUpdateTagTagType, [
  enums.CreateOrUpdateTagTagType? defaultValue,
]) {
  return enums.CreateOrUpdateTagTagType.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateTagTagType,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateTagTagType.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateTagTagType? createOrUpdateTagTagTypeNullableFromJson(
  Object? createOrUpdateTagTagType, [
  enums.CreateOrUpdateTagTagType? defaultValue,
]) {
  if (createOrUpdateTagTagType == null) {
    return null;
  }
  return enums.CreateOrUpdateTagTagType.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateTagTagType,
      ) ??
      defaultValue;
}

String createOrUpdateTagTagTypeExplodedListToJson(
  List<enums.CreateOrUpdateTagTagType>? createOrUpdateTagTagType,
) {
  return createOrUpdateTagTagType?.map((e) => e.value!).join(',') ?? '';
}

List<String> createOrUpdateTagTagTypeListToJson(
  List<enums.CreateOrUpdateTagTagType>? createOrUpdateTagTagType,
) {
  if (createOrUpdateTagTagType == null) {
    return [];
  }

  return createOrUpdateTagTagType.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateTagTagType> createOrUpdateTagTagTypeListFromJson(
  List? createOrUpdateTagTagType, [
  List<enums.CreateOrUpdateTagTagType>? defaultValue,
]) {
  if (createOrUpdateTagTagType == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateTagTagType
      .map((e) => createOrUpdateTagTagTypeFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateTagTagType>?
createOrUpdateTagTagTypeNullableListFromJson(
  List? createOrUpdateTagTagType, [
  List<enums.CreateOrUpdateTagTagType>? defaultValue,
]) {
  if (createOrUpdateTagTagType == null) {
    return defaultValue;
  }

  return createOrUpdateTagTagType
      .map((e) => createOrUpdateTagTagTypeFromJson(e.toString()))
      .toList();
}

String? createOrUpdateTagStatusNullableToJson(
  enums.CreateOrUpdateTagStatus? createOrUpdateTagStatus,
) {
  return createOrUpdateTagStatus?.value;
}

String? createOrUpdateTagStatusToJson(
  enums.CreateOrUpdateTagStatus createOrUpdateTagStatus,
) {
  return createOrUpdateTagStatus.value;
}

enums.CreateOrUpdateTagStatus createOrUpdateTagStatusFromJson(
  Object? createOrUpdateTagStatus, [
  enums.CreateOrUpdateTagStatus? defaultValue,
]) {
  return enums.CreateOrUpdateTagStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateTagStatus,
      ) ??
      defaultValue ??
      enums.CreateOrUpdateTagStatus.swaggerGeneratedUnknown;
}

enums.CreateOrUpdateTagStatus? createOrUpdateTagStatusNullableFromJson(
  Object? createOrUpdateTagStatus, [
  enums.CreateOrUpdateTagStatus? defaultValue,
]) {
  if (createOrUpdateTagStatus == null) {
    return null;
  }
  return enums.CreateOrUpdateTagStatus.values.firstWhereOrNull(
        (e) => e.value == createOrUpdateTagStatus,
      ) ??
      defaultValue;
}

String createOrUpdateTagStatusExplodedListToJson(
  List<enums.CreateOrUpdateTagStatus>? createOrUpdateTagStatus,
) {
  return createOrUpdateTagStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> createOrUpdateTagStatusListToJson(
  List<enums.CreateOrUpdateTagStatus>? createOrUpdateTagStatus,
) {
  if (createOrUpdateTagStatus == null) {
    return [];
  }

  return createOrUpdateTagStatus.map((e) => e.value!).toList();
}

List<enums.CreateOrUpdateTagStatus> createOrUpdateTagStatusListFromJson(
  List? createOrUpdateTagStatus, [
  List<enums.CreateOrUpdateTagStatus>? defaultValue,
]) {
  if (createOrUpdateTagStatus == null) {
    return defaultValue ?? [];
  }

  return createOrUpdateTagStatus
      .map((e) => createOrUpdateTagStatusFromJson(e.toString()))
      .toList();
}

List<enums.CreateOrUpdateTagStatus>?
createOrUpdateTagStatusNullableListFromJson(
  List? createOrUpdateTagStatus, [
  List<enums.CreateOrUpdateTagStatus>? defaultValue,
]) {
  if (createOrUpdateTagStatus == null) {
    return defaultValue;
  }

  return createOrUpdateTagStatus
      .map((e) => createOrUpdateTagStatusFromJson(e.toString()))
      .toList();
}

String? createPopupStatusNullableToJson(
  enums.CreatePopupStatus? createPopupStatus,
) {
  return createPopupStatus?.value;
}

String? createPopupStatusToJson(enums.CreatePopupStatus createPopupStatus) {
  return createPopupStatus.value;
}

enums.CreatePopupStatus createPopupStatusFromJson(
  Object? createPopupStatus, [
  enums.CreatePopupStatus? defaultValue,
]) {
  return enums.CreatePopupStatus.values.firstWhereOrNull(
        (e) => e.value == createPopupStatus,
      ) ??
      defaultValue ??
      enums.CreatePopupStatus.swaggerGeneratedUnknown;
}

enums.CreatePopupStatus? createPopupStatusNullableFromJson(
  Object? createPopupStatus, [
  enums.CreatePopupStatus? defaultValue,
]) {
  if (createPopupStatus == null) {
    return null;
  }
  return enums.CreatePopupStatus.values.firstWhereOrNull(
        (e) => e.value == createPopupStatus,
      ) ??
      defaultValue;
}

String createPopupStatusExplodedListToJson(
  List<enums.CreatePopupStatus>? createPopupStatus,
) {
  return createPopupStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> createPopupStatusListToJson(
  List<enums.CreatePopupStatus>? createPopupStatus,
) {
  if (createPopupStatus == null) {
    return [];
  }

  return createPopupStatus.map((e) => e.value!).toList();
}

List<enums.CreatePopupStatus> createPopupStatusListFromJson(
  List? createPopupStatus, [
  List<enums.CreatePopupStatus>? defaultValue,
]) {
  if (createPopupStatus == null) {
    return defaultValue ?? [];
  }

  return createPopupStatus
      .map((e) => createPopupStatusFromJson(e.toString()))
      .toList();
}

List<enums.CreatePopupStatus>? createPopupStatusNullableListFromJson(
  List? createPopupStatus, [
  List<enums.CreatePopupStatus>? defaultValue,
]) {
  if (createPopupStatus == null) {
    return defaultValue;
  }

  return createPopupStatus
      .map((e) => createPopupStatusFromJson(e.toString()))
      .toList();
}

String? createPurchaseResponseStatusNullableToJson(
  enums.CreatePurchaseResponseStatus? createPurchaseResponseStatus,
) {
  return createPurchaseResponseStatus?.value;
}

String? createPurchaseResponseStatusToJson(
  enums.CreatePurchaseResponseStatus createPurchaseResponseStatus,
) {
  return createPurchaseResponseStatus.value;
}

enums.CreatePurchaseResponseStatus createPurchaseResponseStatusFromJson(
  Object? createPurchaseResponseStatus, [
  enums.CreatePurchaseResponseStatus? defaultValue,
]) {
  return enums.CreatePurchaseResponseStatus.values.firstWhereOrNull(
        (e) => e.value == createPurchaseResponseStatus,
      ) ??
      defaultValue ??
      enums.CreatePurchaseResponseStatus.swaggerGeneratedUnknown;
}

enums.CreatePurchaseResponseStatus?
createPurchaseResponseStatusNullableFromJson(
  Object? createPurchaseResponseStatus, [
  enums.CreatePurchaseResponseStatus? defaultValue,
]) {
  if (createPurchaseResponseStatus == null) {
    return null;
  }
  return enums.CreatePurchaseResponseStatus.values.firstWhereOrNull(
        (e) => e.value == createPurchaseResponseStatus,
      ) ??
      defaultValue;
}

String createPurchaseResponseStatusExplodedListToJson(
  List<enums.CreatePurchaseResponseStatus>? createPurchaseResponseStatus,
) {
  return createPurchaseResponseStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> createPurchaseResponseStatusListToJson(
  List<enums.CreatePurchaseResponseStatus>? createPurchaseResponseStatus,
) {
  if (createPurchaseResponseStatus == null) {
    return [];
  }

  return createPurchaseResponseStatus.map((e) => e.value!).toList();
}

List<enums.CreatePurchaseResponseStatus>
createPurchaseResponseStatusListFromJson(
  List? createPurchaseResponseStatus, [
  List<enums.CreatePurchaseResponseStatus>? defaultValue,
]) {
  if (createPurchaseResponseStatus == null) {
    return defaultValue ?? [];
  }

  return createPurchaseResponseStatus
      .map((e) => createPurchaseResponseStatusFromJson(e.toString()))
      .toList();
}

List<enums.CreatePurchaseResponseStatus>?
createPurchaseResponseStatusNullableListFromJson(
  List? createPurchaseResponseStatus, [
  List<enums.CreatePurchaseResponseStatus>? defaultValue,
]) {
  if (createPurchaseResponseStatus == null) {
    return defaultValue;
  }

  return createPurchaseResponseStatus
      .map((e) => createPurchaseResponseStatusFromJson(e.toString()))
      .toList();
}

String? createShopUserRoleRoleNullableToJson(
  enums.CreateShopUserRoleRole? createShopUserRoleRole,
) {
  return createShopUserRoleRole?.value;
}

String? createShopUserRoleRoleToJson(
  enums.CreateShopUserRoleRole createShopUserRoleRole,
) {
  return createShopUserRoleRole.value;
}

enums.CreateShopUserRoleRole createShopUserRoleRoleFromJson(
  Object? createShopUserRoleRole, [
  enums.CreateShopUserRoleRole? defaultValue,
]) {
  return enums.CreateShopUserRoleRole.values.firstWhereOrNull(
        (e) => e.value == createShopUserRoleRole,
      ) ??
      defaultValue ??
      enums.CreateShopUserRoleRole.swaggerGeneratedUnknown;
}

enums.CreateShopUserRoleRole? createShopUserRoleRoleNullableFromJson(
  Object? createShopUserRoleRole, [
  enums.CreateShopUserRoleRole? defaultValue,
]) {
  if (createShopUserRoleRole == null) {
    return null;
  }
  return enums.CreateShopUserRoleRole.values.firstWhereOrNull(
        (e) => e.value == createShopUserRoleRole,
      ) ??
      defaultValue;
}

String createShopUserRoleRoleExplodedListToJson(
  List<enums.CreateShopUserRoleRole>? createShopUserRoleRole,
) {
  return createShopUserRoleRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> createShopUserRoleRoleListToJson(
  List<enums.CreateShopUserRoleRole>? createShopUserRoleRole,
) {
  if (createShopUserRoleRole == null) {
    return [];
  }

  return createShopUserRoleRole.map((e) => e.value!).toList();
}

List<enums.CreateShopUserRoleRole> createShopUserRoleRoleListFromJson(
  List? createShopUserRoleRole, [
  List<enums.CreateShopUserRoleRole>? defaultValue,
]) {
  if (createShopUserRoleRole == null) {
    return defaultValue ?? [];
  }

  return createShopUserRoleRole
      .map((e) => createShopUserRoleRoleFromJson(e.toString()))
      .toList();
}

List<enums.CreateShopUserRoleRole>? createShopUserRoleRoleNullableListFromJson(
  List? createShopUserRoleRole, [
  List<enums.CreateShopUserRoleRole>? defaultValue,
]) {
  if (createShopUserRoleRole == null) {
    return defaultValue;
  }

  return createShopUserRoleRole
      .map((e) => createShopUserRoleRoleFromJson(e.toString()))
      .toList();
}

String? editShippingInfoStatusNullableToJson(
  enums.EditShippingInfoStatus? editShippingInfoStatus,
) {
  return editShippingInfoStatus?.value;
}

String? editShippingInfoStatusToJson(
  enums.EditShippingInfoStatus editShippingInfoStatus,
) {
  return editShippingInfoStatus.value;
}

enums.EditShippingInfoStatus editShippingInfoStatusFromJson(
  Object? editShippingInfoStatus, [
  enums.EditShippingInfoStatus? defaultValue,
]) {
  return enums.EditShippingInfoStatus.values.firstWhereOrNull(
        (e) => e.value == editShippingInfoStatus,
      ) ??
      defaultValue ??
      enums.EditShippingInfoStatus.swaggerGeneratedUnknown;
}

enums.EditShippingInfoStatus? editShippingInfoStatusNullableFromJson(
  Object? editShippingInfoStatus, [
  enums.EditShippingInfoStatus? defaultValue,
]) {
  if (editShippingInfoStatus == null) {
    return null;
  }
  return enums.EditShippingInfoStatus.values.firstWhereOrNull(
        (e) => e.value == editShippingInfoStatus,
      ) ??
      defaultValue;
}

String editShippingInfoStatusExplodedListToJson(
  List<enums.EditShippingInfoStatus>? editShippingInfoStatus,
) {
  return editShippingInfoStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> editShippingInfoStatusListToJson(
  List<enums.EditShippingInfoStatus>? editShippingInfoStatus,
) {
  if (editShippingInfoStatus == null) {
    return [];
  }

  return editShippingInfoStatus.map((e) => e.value!).toList();
}

List<enums.EditShippingInfoStatus> editShippingInfoStatusListFromJson(
  List? editShippingInfoStatus, [
  List<enums.EditShippingInfoStatus>? defaultValue,
]) {
  if (editShippingInfoStatus == null) {
    return defaultValue ?? [];
  }

  return editShippingInfoStatus
      .map((e) => editShippingInfoStatusFromJson(e.toString()))
      .toList();
}

List<enums.EditShippingInfoStatus>? editShippingInfoStatusNullableListFromJson(
  List? editShippingInfoStatus, [
  List<enums.EditShippingInfoStatus>? defaultValue,
]) {
  if (editShippingInfoStatus == null) {
    return defaultValue;
  }

  return editShippingInfoStatus
      .map((e) => editShippingInfoStatusFromJson(e.toString()))
      .toList();
}

String? gashaponItemItemTypeNullableToJson(
  enums.GashaponItemItemType? gashaponItemItemType,
) {
  return gashaponItemItemType?.value;
}

String? gashaponItemItemTypeToJson(
  enums.GashaponItemItemType gashaponItemItemType,
) {
  return gashaponItemItemType.value;
}

enums.GashaponItemItemType gashaponItemItemTypeFromJson(
  Object? gashaponItemItemType, [
  enums.GashaponItemItemType? defaultValue,
]) {
  return enums.GashaponItemItemType.values.firstWhereOrNull(
        (e) => e.value == gashaponItemItemType,
      ) ??
      defaultValue ??
      enums.GashaponItemItemType.swaggerGeneratedUnknown;
}

enums.GashaponItemItemType? gashaponItemItemTypeNullableFromJson(
  Object? gashaponItemItemType, [
  enums.GashaponItemItemType? defaultValue,
]) {
  if (gashaponItemItemType == null) {
    return null;
  }
  return enums.GashaponItemItemType.values.firstWhereOrNull(
        (e) => e.value == gashaponItemItemType,
      ) ??
      defaultValue;
}

String gashaponItemItemTypeExplodedListToJson(
  List<enums.GashaponItemItemType>? gashaponItemItemType,
) {
  return gashaponItemItemType?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponItemItemTypeListToJson(
  List<enums.GashaponItemItemType>? gashaponItemItemType,
) {
  if (gashaponItemItemType == null) {
    return [];
  }

  return gashaponItemItemType.map((e) => e.value!).toList();
}

List<enums.GashaponItemItemType> gashaponItemItemTypeListFromJson(
  List? gashaponItemItemType, [
  List<enums.GashaponItemItemType>? defaultValue,
]) {
  if (gashaponItemItemType == null) {
    return defaultValue ?? [];
  }

  return gashaponItemItemType
      .map((e) => gashaponItemItemTypeFromJson(e.toString()))
      .toList();
}

List<enums.GashaponItemItemType>? gashaponItemItemTypeNullableListFromJson(
  List? gashaponItemItemType, [
  List<enums.GashaponItemItemType>? defaultValue,
]) {
  if (gashaponItemItemType == null) {
    return defaultValue;
  }

  return gashaponItemItemType
      .map((e) => gashaponItemItemTypeFromJson(e.toString()))
      .toList();
}

String? gashaponItemItemFormatNullableToJson(
  enums.GashaponItemItemFormat? gashaponItemItemFormat,
) {
  return gashaponItemItemFormat?.value;
}

String? gashaponItemItemFormatToJson(
  enums.GashaponItemItemFormat gashaponItemItemFormat,
) {
  return gashaponItemItemFormat.value;
}

enums.GashaponItemItemFormat gashaponItemItemFormatFromJson(
  Object? gashaponItemItemFormat, [
  enums.GashaponItemItemFormat? defaultValue,
]) {
  return enums.GashaponItemItemFormat.values.firstWhereOrNull(
        (e) => e.value == gashaponItemItemFormat,
      ) ??
      defaultValue ??
      enums.GashaponItemItemFormat.swaggerGeneratedUnknown;
}

enums.GashaponItemItemFormat? gashaponItemItemFormatNullableFromJson(
  Object? gashaponItemItemFormat, [
  enums.GashaponItemItemFormat? defaultValue,
]) {
  if (gashaponItemItemFormat == null) {
    return null;
  }
  return enums.GashaponItemItemFormat.values.firstWhereOrNull(
        (e) => e.value == gashaponItemItemFormat,
      ) ??
      defaultValue;
}

String gashaponItemItemFormatExplodedListToJson(
  List<enums.GashaponItemItemFormat>? gashaponItemItemFormat,
) {
  return gashaponItemItemFormat?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponItemItemFormatListToJson(
  List<enums.GashaponItemItemFormat>? gashaponItemItemFormat,
) {
  if (gashaponItemItemFormat == null) {
    return [];
  }

  return gashaponItemItemFormat.map((e) => e.value!).toList();
}

List<enums.GashaponItemItemFormat> gashaponItemItemFormatListFromJson(
  List? gashaponItemItemFormat, [
  List<enums.GashaponItemItemFormat>? defaultValue,
]) {
  if (gashaponItemItemFormat == null) {
    return defaultValue ?? [];
  }

  return gashaponItemItemFormat
      .map((e) => gashaponItemItemFormatFromJson(e.toString()))
      .toList();
}

List<enums.GashaponItemItemFormat>? gashaponItemItemFormatNullableListFromJson(
  List? gashaponItemItemFormat, [
  List<enums.GashaponItemItemFormat>? defaultValue,
]) {
  if (gashaponItemItemFormat == null) {
    return defaultValue;
  }

  return gashaponItemItemFormat
      .map((e) => gashaponItemItemFormatFromJson(e.toString()))
      .toList();
}

String? gashaponItemDeliveryMethodNullableToJson(
  enums.GashaponItemDeliveryMethod? gashaponItemDeliveryMethod,
) {
  return gashaponItemDeliveryMethod?.value;
}

String? gashaponItemDeliveryMethodToJson(
  enums.GashaponItemDeliveryMethod gashaponItemDeliveryMethod,
) {
  return gashaponItemDeliveryMethod.value;
}

enums.GashaponItemDeliveryMethod gashaponItemDeliveryMethodFromJson(
  Object? gashaponItemDeliveryMethod, [
  enums.GashaponItemDeliveryMethod? defaultValue,
]) {
  return enums.GashaponItemDeliveryMethod.values.firstWhereOrNull(
        (e) => e.value == gashaponItemDeliveryMethod,
      ) ??
      defaultValue ??
      enums.GashaponItemDeliveryMethod.swaggerGeneratedUnknown;
}

enums.GashaponItemDeliveryMethod? gashaponItemDeliveryMethodNullableFromJson(
  Object? gashaponItemDeliveryMethod, [
  enums.GashaponItemDeliveryMethod? defaultValue,
]) {
  if (gashaponItemDeliveryMethod == null) {
    return null;
  }
  return enums.GashaponItemDeliveryMethod.values.firstWhereOrNull(
        (e) => e.value == gashaponItemDeliveryMethod,
      ) ??
      defaultValue;
}

String gashaponItemDeliveryMethodExplodedListToJson(
  List<enums.GashaponItemDeliveryMethod>? gashaponItemDeliveryMethod,
) {
  return gashaponItemDeliveryMethod?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponItemDeliveryMethodListToJson(
  List<enums.GashaponItemDeliveryMethod>? gashaponItemDeliveryMethod,
) {
  if (gashaponItemDeliveryMethod == null) {
    return [];
  }

  return gashaponItemDeliveryMethod.map((e) => e.value!).toList();
}

List<enums.GashaponItemDeliveryMethod> gashaponItemDeliveryMethodListFromJson(
  List? gashaponItemDeliveryMethod, [
  List<enums.GashaponItemDeliveryMethod>? defaultValue,
]) {
  if (gashaponItemDeliveryMethod == null) {
    return defaultValue ?? [];
  }

  return gashaponItemDeliveryMethod
      .map((e) => gashaponItemDeliveryMethodFromJson(e.toString()))
      .toList();
}

List<enums.GashaponItemDeliveryMethod>?
gashaponItemDeliveryMethodNullableListFromJson(
  List? gashaponItemDeliveryMethod, [
  List<enums.GashaponItemDeliveryMethod>? defaultValue,
]) {
  if (gashaponItemDeliveryMethod == null) {
    return defaultValue;
  }

  return gashaponItemDeliveryMethod
      .map((e) => gashaponItemDeliveryMethodFromJson(e.toString()))
      .toList();
}

String? gashaponItemPublicViewItemTypeNullableToJson(
  enums.GashaponItemPublicViewItemType? gashaponItemPublicViewItemType,
) {
  return gashaponItemPublicViewItemType?.value;
}

String? gashaponItemPublicViewItemTypeToJson(
  enums.GashaponItemPublicViewItemType gashaponItemPublicViewItemType,
) {
  return gashaponItemPublicViewItemType.value;
}

enums.GashaponItemPublicViewItemType gashaponItemPublicViewItemTypeFromJson(
  Object? gashaponItemPublicViewItemType, [
  enums.GashaponItemPublicViewItemType? defaultValue,
]) {
  return enums.GashaponItemPublicViewItemType.values.firstWhereOrNull(
        (e) => e.value == gashaponItemPublicViewItemType,
      ) ??
      defaultValue ??
      enums.GashaponItemPublicViewItemType.swaggerGeneratedUnknown;
}

enums.GashaponItemPublicViewItemType?
gashaponItemPublicViewItemTypeNullableFromJson(
  Object? gashaponItemPublicViewItemType, [
  enums.GashaponItemPublicViewItemType? defaultValue,
]) {
  if (gashaponItemPublicViewItemType == null) {
    return null;
  }
  return enums.GashaponItemPublicViewItemType.values.firstWhereOrNull(
        (e) => e.value == gashaponItemPublicViewItemType,
      ) ??
      defaultValue;
}

String gashaponItemPublicViewItemTypeExplodedListToJson(
  List<enums.GashaponItemPublicViewItemType>? gashaponItemPublicViewItemType,
) {
  return gashaponItemPublicViewItemType?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponItemPublicViewItemTypeListToJson(
  List<enums.GashaponItemPublicViewItemType>? gashaponItemPublicViewItemType,
) {
  if (gashaponItemPublicViewItemType == null) {
    return [];
  }

  return gashaponItemPublicViewItemType.map((e) => e.value!).toList();
}

List<enums.GashaponItemPublicViewItemType>
gashaponItemPublicViewItemTypeListFromJson(
  List? gashaponItemPublicViewItemType, [
  List<enums.GashaponItemPublicViewItemType>? defaultValue,
]) {
  if (gashaponItemPublicViewItemType == null) {
    return defaultValue ?? [];
  }

  return gashaponItemPublicViewItemType
      .map((e) => gashaponItemPublicViewItemTypeFromJson(e.toString()))
      .toList();
}

List<enums.GashaponItemPublicViewItemType>?
gashaponItemPublicViewItemTypeNullableListFromJson(
  List? gashaponItemPublicViewItemType, [
  List<enums.GashaponItemPublicViewItemType>? defaultValue,
]) {
  if (gashaponItemPublicViewItemType == null) {
    return defaultValue;
  }

  return gashaponItemPublicViewItemType
      .map((e) => gashaponItemPublicViewItemTypeFromJson(e.toString()))
      .toList();
}

String? gashaponItemPublicViewItemFormatNullableToJson(
  enums.GashaponItemPublicViewItemFormat? gashaponItemPublicViewItemFormat,
) {
  return gashaponItemPublicViewItemFormat?.value;
}

String? gashaponItemPublicViewItemFormatToJson(
  enums.GashaponItemPublicViewItemFormat gashaponItemPublicViewItemFormat,
) {
  return gashaponItemPublicViewItemFormat.value;
}

enums.GashaponItemPublicViewItemFormat gashaponItemPublicViewItemFormatFromJson(
  Object? gashaponItemPublicViewItemFormat, [
  enums.GashaponItemPublicViewItemFormat? defaultValue,
]) {
  return enums.GashaponItemPublicViewItemFormat.values.firstWhereOrNull(
        (e) => e.value == gashaponItemPublicViewItemFormat,
      ) ??
      defaultValue ??
      enums.GashaponItemPublicViewItemFormat.swaggerGeneratedUnknown;
}

enums.GashaponItemPublicViewItemFormat?
gashaponItemPublicViewItemFormatNullableFromJson(
  Object? gashaponItemPublicViewItemFormat, [
  enums.GashaponItemPublicViewItemFormat? defaultValue,
]) {
  if (gashaponItemPublicViewItemFormat == null) {
    return null;
  }
  return enums.GashaponItemPublicViewItemFormat.values.firstWhereOrNull(
        (e) => e.value == gashaponItemPublicViewItemFormat,
      ) ??
      defaultValue;
}

String gashaponItemPublicViewItemFormatExplodedListToJson(
  List<enums.GashaponItemPublicViewItemFormat>?
  gashaponItemPublicViewItemFormat,
) {
  return gashaponItemPublicViewItemFormat?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponItemPublicViewItemFormatListToJson(
  List<enums.GashaponItemPublicViewItemFormat>?
  gashaponItemPublicViewItemFormat,
) {
  if (gashaponItemPublicViewItemFormat == null) {
    return [];
  }

  return gashaponItemPublicViewItemFormat.map((e) => e.value!).toList();
}

List<enums.GashaponItemPublicViewItemFormat>
gashaponItemPublicViewItemFormatListFromJson(
  List? gashaponItemPublicViewItemFormat, [
  List<enums.GashaponItemPublicViewItemFormat>? defaultValue,
]) {
  if (gashaponItemPublicViewItemFormat == null) {
    return defaultValue ?? [];
  }

  return gashaponItemPublicViewItemFormat
      .map((e) => gashaponItemPublicViewItemFormatFromJson(e.toString()))
      .toList();
}

List<enums.GashaponItemPublicViewItemFormat>?
gashaponItemPublicViewItemFormatNullableListFromJson(
  List? gashaponItemPublicViewItemFormat, [
  List<enums.GashaponItemPublicViewItemFormat>? defaultValue,
]) {
  if (gashaponItemPublicViewItemFormat == null) {
    return defaultValue;
  }

  return gashaponItemPublicViewItemFormat
      .map((e) => gashaponItemPublicViewItemFormatFromJson(e.toString()))
      .toList();
}

String? gashaponItemPublicViewDeliveryMethodNullableToJson(
  enums.GashaponItemPublicViewDeliveryMethod?
  gashaponItemPublicViewDeliveryMethod,
) {
  return gashaponItemPublicViewDeliveryMethod?.value;
}

String? gashaponItemPublicViewDeliveryMethodToJson(
  enums.GashaponItemPublicViewDeliveryMethod
  gashaponItemPublicViewDeliveryMethod,
) {
  return gashaponItemPublicViewDeliveryMethod.value;
}

enums.GashaponItemPublicViewDeliveryMethod
gashaponItemPublicViewDeliveryMethodFromJson(
  Object? gashaponItemPublicViewDeliveryMethod, [
  enums.GashaponItemPublicViewDeliveryMethod? defaultValue,
]) {
  return enums.GashaponItemPublicViewDeliveryMethod.values.firstWhereOrNull(
        (e) => e.value == gashaponItemPublicViewDeliveryMethod,
      ) ??
      defaultValue ??
      enums.GashaponItemPublicViewDeliveryMethod.swaggerGeneratedUnknown;
}

enums.GashaponItemPublicViewDeliveryMethod?
gashaponItemPublicViewDeliveryMethodNullableFromJson(
  Object? gashaponItemPublicViewDeliveryMethod, [
  enums.GashaponItemPublicViewDeliveryMethod? defaultValue,
]) {
  if (gashaponItemPublicViewDeliveryMethod == null) {
    return null;
  }
  return enums.GashaponItemPublicViewDeliveryMethod.values.firstWhereOrNull(
        (e) => e.value == gashaponItemPublicViewDeliveryMethod,
      ) ??
      defaultValue;
}

String gashaponItemPublicViewDeliveryMethodExplodedListToJson(
  List<enums.GashaponItemPublicViewDeliveryMethod>?
  gashaponItemPublicViewDeliveryMethod,
) {
  return gashaponItemPublicViewDeliveryMethod?.map((e) => e.value!).join(',') ??
      '';
}

List<String> gashaponItemPublicViewDeliveryMethodListToJson(
  List<enums.GashaponItemPublicViewDeliveryMethod>?
  gashaponItemPublicViewDeliveryMethod,
) {
  if (gashaponItemPublicViewDeliveryMethod == null) {
    return [];
  }

  return gashaponItemPublicViewDeliveryMethod.map((e) => e.value!).toList();
}

List<enums.GashaponItemPublicViewDeliveryMethod>
gashaponItemPublicViewDeliveryMethodListFromJson(
  List? gashaponItemPublicViewDeliveryMethod, [
  List<enums.GashaponItemPublicViewDeliveryMethod>? defaultValue,
]) {
  if (gashaponItemPublicViewDeliveryMethod == null) {
    return defaultValue ?? [];
  }

  return gashaponItemPublicViewDeliveryMethod
      .map((e) => gashaponItemPublicViewDeliveryMethodFromJson(e.toString()))
      .toList();
}

List<enums.GashaponItemPublicViewDeliveryMethod>?
gashaponItemPublicViewDeliveryMethodNullableListFromJson(
  List? gashaponItemPublicViewDeliveryMethod, [
  List<enums.GashaponItemPublicViewDeliveryMethod>? defaultValue,
]) {
  if (gashaponItemPublicViewDeliveryMethod == null) {
    return defaultValue;
  }

  return gashaponItemPublicViewDeliveryMethod
      .map((e) => gashaponItemPublicViewDeliveryMethodFromJson(e.toString()))
      .toList();
}

String? gashaponMachineStatusNullableToJson(
  enums.GashaponMachineStatus? gashaponMachineStatus,
) {
  return gashaponMachineStatus?.value;
}

String? gashaponMachineStatusToJson(
  enums.GashaponMachineStatus gashaponMachineStatus,
) {
  return gashaponMachineStatus.value;
}

enums.GashaponMachineStatus gashaponMachineStatusFromJson(
  Object? gashaponMachineStatus, [
  enums.GashaponMachineStatus? defaultValue,
]) {
  return enums.GashaponMachineStatus.values.firstWhereOrNull(
        (e) => e.value == gashaponMachineStatus,
      ) ??
      defaultValue ??
      enums.GashaponMachineStatus.swaggerGeneratedUnknown;
}

enums.GashaponMachineStatus? gashaponMachineStatusNullableFromJson(
  Object? gashaponMachineStatus, [
  enums.GashaponMachineStatus? defaultValue,
]) {
  if (gashaponMachineStatus == null) {
    return null;
  }
  return enums.GashaponMachineStatus.values.firstWhereOrNull(
        (e) => e.value == gashaponMachineStatus,
      ) ??
      defaultValue;
}

String gashaponMachineStatusExplodedListToJson(
  List<enums.GashaponMachineStatus>? gashaponMachineStatus,
) {
  return gashaponMachineStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponMachineStatusListToJson(
  List<enums.GashaponMachineStatus>? gashaponMachineStatus,
) {
  if (gashaponMachineStatus == null) {
    return [];
  }

  return gashaponMachineStatus.map((e) => e.value!).toList();
}

List<enums.GashaponMachineStatus> gashaponMachineStatusListFromJson(
  List? gashaponMachineStatus, [
  List<enums.GashaponMachineStatus>? defaultValue,
]) {
  if (gashaponMachineStatus == null) {
    return defaultValue ?? [];
  }

  return gashaponMachineStatus
      .map((e) => gashaponMachineStatusFromJson(e.toString()))
      .toList();
}

List<enums.GashaponMachineStatus>? gashaponMachineStatusNullableListFromJson(
  List? gashaponMachineStatus, [
  List<enums.GashaponMachineStatus>? defaultValue,
]) {
  if (gashaponMachineStatus == null) {
    return defaultValue;
  }

  return gashaponMachineStatus
      .map((e) => gashaponMachineStatusFromJson(e.toString()))
      .toList();
}

String? gashaponMachinePublicViewStatusNullableToJson(
  enums.GashaponMachinePublicViewStatus? gashaponMachinePublicViewStatus,
) {
  return gashaponMachinePublicViewStatus?.value;
}

String? gashaponMachinePublicViewStatusToJson(
  enums.GashaponMachinePublicViewStatus gashaponMachinePublicViewStatus,
) {
  return gashaponMachinePublicViewStatus.value;
}

enums.GashaponMachinePublicViewStatus gashaponMachinePublicViewStatusFromJson(
  Object? gashaponMachinePublicViewStatus, [
  enums.GashaponMachinePublicViewStatus? defaultValue,
]) {
  return enums.GashaponMachinePublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == gashaponMachinePublicViewStatus,
      ) ??
      defaultValue ??
      enums.GashaponMachinePublicViewStatus.swaggerGeneratedUnknown;
}

enums.GashaponMachinePublicViewStatus?
gashaponMachinePublicViewStatusNullableFromJson(
  Object? gashaponMachinePublicViewStatus, [
  enums.GashaponMachinePublicViewStatus? defaultValue,
]) {
  if (gashaponMachinePublicViewStatus == null) {
    return null;
  }
  return enums.GashaponMachinePublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == gashaponMachinePublicViewStatus,
      ) ??
      defaultValue;
}

String gashaponMachinePublicViewStatusExplodedListToJson(
  List<enums.GashaponMachinePublicViewStatus>? gashaponMachinePublicViewStatus,
) {
  return gashaponMachinePublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> gashaponMachinePublicViewStatusListToJson(
  List<enums.GashaponMachinePublicViewStatus>? gashaponMachinePublicViewStatus,
) {
  if (gashaponMachinePublicViewStatus == null) {
    return [];
  }

  return gashaponMachinePublicViewStatus.map((e) => e.value!).toList();
}

List<enums.GashaponMachinePublicViewStatus>
gashaponMachinePublicViewStatusListFromJson(
  List? gashaponMachinePublicViewStatus, [
  List<enums.GashaponMachinePublicViewStatus>? defaultValue,
]) {
  if (gashaponMachinePublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return gashaponMachinePublicViewStatus
      .map((e) => gashaponMachinePublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.GashaponMachinePublicViewStatus>?
gashaponMachinePublicViewStatusNullableListFromJson(
  List? gashaponMachinePublicViewStatus, [
  List<enums.GashaponMachinePublicViewStatus>? defaultValue,
]) {
  if (gashaponMachinePublicViewStatus == null) {
    return defaultValue;
  }

  return gashaponMachinePublicViewStatus
      .map((e) => gashaponMachinePublicViewStatusFromJson(e.toString()))
      .toList();
}

String? highlightHighlightTypeNullableToJson(
  enums.HighlightHighlightType? highlightHighlightType,
) {
  return highlightHighlightType?.value;
}

String? highlightHighlightTypeToJson(
  enums.HighlightHighlightType highlightHighlightType,
) {
  return highlightHighlightType.value;
}

enums.HighlightHighlightType highlightHighlightTypeFromJson(
  Object? highlightHighlightType, [
  enums.HighlightHighlightType? defaultValue,
]) {
  return enums.HighlightHighlightType.values.firstWhereOrNull(
        (e) => e.value == highlightHighlightType,
      ) ??
      defaultValue ??
      enums.HighlightHighlightType.swaggerGeneratedUnknown;
}

enums.HighlightHighlightType? highlightHighlightTypeNullableFromJson(
  Object? highlightHighlightType, [
  enums.HighlightHighlightType? defaultValue,
]) {
  if (highlightHighlightType == null) {
    return null;
  }
  return enums.HighlightHighlightType.values.firstWhereOrNull(
        (e) => e.value == highlightHighlightType,
      ) ??
      defaultValue;
}

String highlightHighlightTypeExplodedListToJson(
  List<enums.HighlightHighlightType>? highlightHighlightType,
) {
  return highlightHighlightType?.map((e) => e.value!).join(',') ?? '';
}

List<String> highlightHighlightTypeListToJson(
  List<enums.HighlightHighlightType>? highlightHighlightType,
) {
  if (highlightHighlightType == null) {
    return [];
  }

  return highlightHighlightType.map((e) => e.value!).toList();
}

List<enums.HighlightHighlightType> highlightHighlightTypeListFromJson(
  List? highlightHighlightType, [
  List<enums.HighlightHighlightType>? defaultValue,
]) {
  if (highlightHighlightType == null) {
    return defaultValue ?? [];
  }

  return highlightHighlightType
      .map((e) => highlightHighlightTypeFromJson(e.toString()))
      .toList();
}

List<enums.HighlightHighlightType>? highlightHighlightTypeNullableListFromJson(
  List? highlightHighlightType, [
  List<enums.HighlightHighlightType>? defaultValue,
]) {
  if (highlightHighlightType == null) {
    return defaultValue;
  }

  return highlightHighlightType
      .map((e) => highlightHighlightTypeFromJson(e.toString()))
      .toList();
}

String? highlightStatusNullableToJson(enums.HighlightStatus? highlightStatus) {
  return highlightStatus?.value;
}

String? highlightStatusToJson(enums.HighlightStatus highlightStatus) {
  return highlightStatus.value;
}

enums.HighlightStatus highlightStatusFromJson(
  Object? highlightStatus, [
  enums.HighlightStatus? defaultValue,
]) {
  return enums.HighlightStatus.values.firstWhereOrNull(
        (e) => e.value == highlightStatus,
      ) ??
      defaultValue ??
      enums.HighlightStatus.swaggerGeneratedUnknown;
}

enums.HighlightStatus? highlightStatusNullableFromJson(
  Object? highlightStatus, [
  enums.HighlightStatus? defaultValue,
]) {
  if (highlightStatus == null) {
    return null;
  }
  return enums.HighlightStatus.values.firstWhereOrNull(
        (e) => e.value == highlightStatus,
      ) ??
      defaultValue;
}

String highlightStatusExplodedListToJson(
  List<enums.HighlightStatus>? highlightStatus,
) {
  return highlightStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> highlightStatusListToJson(
  List<enums.HighlightStatus>? highlightStatus,
) {
  if (highlightStatus == null) {
    return [];
  }

  return highlightStatus.map((e) => e.value!).toList();
}

List<enums.HighlightStatus> highlightStatusListFromJson(
  List? highlightStatus, [
  List<enums.HighlightStatus>? defaultValue,
]) {
  if (highlightStatus == null) {
    return defaultValue ?? [];
  }

  return highlightStatus
      .map((e) => highlightStatusFromJson(e.toString()))
      .toList();
}

List<enums.HighlightStatus>? highlightStatusNullableListFromJson(
  List? highlightStatus, [
  List<enums.HighlightStatus>? defaultValue,
]) {
  if (highlightStatus == null) {
    return defaultValue;
  }

  return highlightStatus
      .map((e) => highlightStatusFromJson(e.toString()))
      .toList();
}

String? highlightPublicViewHighlightTypeNullableToJson(
  enums.HighlightPublicViewHighlightType? highlightPublicViewHighlightType,
) {
  return highlightPublicViewHighlightType?.value;
}

String? highlightPublicViewHighlightTypeToJson(
  enums.HighlightPublicViewHighlightType highlightPublicViewHighlightType,
) {
  return highlightPublicViewHighlightType.value;
}

enums.HighlightPublicViewHighlightType highlightPublicViewHighlightTypeFromJson(
  Object? highlightPublicViewHighlightType, [
  enums.HighlightPublicViewHighlightType? defaultValue,
]) {
  return enums.HighlightPublicViewHighlightType.values.firstWhereOrNull(
        (e) => e.value == highlightPublicViewHighlightType,
      ) ??
      defaultValue ??
      enums.HighlightPublicViewHighlightType.swaggerGeneratedUnknown;
}

enums.HighlightPublicViewHighlightType?
highlightPublicViewHighlightTypeNullableFromJson(
  Object? highlightPublicViewHighlightType, [
  enums.HighlightPublicViewHighlightType? defaultValue,
]) {
  if (highlightPublicViewHighlightType == null) {
    return null;
  }
  return enums.HighlightPublicViewHighlightType.values.firstWhereOrNull(
        (e) => e.value == highlightPublicViewHighlightType,
      ) ??
      defaultValue;
}

String highlightPublicViewHighlightTypeExplodedListToJson(
  List<enums.HighlightPublicViewHighlightType>?
  highlightPublicViewHighlightType,
) {
  return highlightPublicViewHighlightType?.map((e) => e.value!).join(',') ?? '';
}

List<String> highlightPublicViewHighlightTypeListToJson(
  List<enums.HighlightPublicViewHighlightType>?
  highlightPublicViewHighlightType,
) {
  if (highlightPublicViewHighlightType == null) {
    return [];
  }

  return highlightPublicViewHighlightType.map((e) => e.value!).toList();
}

List<enums.HighlightPublicViewHighlightType>
highlightPublicViewHighlightTypeListFromJson(
  List? highlightPublicViewHighlightType, [
  List<enums.HighlightPublicViewHighlightType>? defaultValue,
]) {
  if (highlightPublicViewHighlightType == null) {
    return defaultValue ?? [];
  }

  return highlightPublicViewHighlightType
      .map((e) => highlightPublicViewHighlightTypeFromJson(e.toString()))
      .toList();
}

List<enums.HighlightPublicViewHighlightType>?
highlightPublicViewHighlightTypeNullableListFromJson(
  List? highlightPublicViewHighlightType, [
  List<enums.HighlightPublicViewHighlightType>? defaultValue,
]) {
  if (highlightPublicViewHighlightType == null) {
    return defaultValue;
  }

  return highlightPublicViewHighlightType
      .map((e) => highlightPublicViewHighlightTypeFromJson(e.toString()))
      .toList();
}

String? highlightPublicViewStatusNullableToJson(
  enums.HighlightPublicViewStatus? highlightPublicViewStatus,
) {
  return highlightPublicViewStatus?.value;
}

String? highlightPublicViewStatusToJson(
  enums.HighlightPublicViewStatus highlightPublicViewStatus,
) {
  return highlightPublicViewStatus.value;
}

enums.HighlightPublicViewStatus highlightPublicViewStatusFromJson(
  Object? highlightPublicViewStatus, [
  enums.HighlightPublicViewStatus? defaultValue,
]) {
  return enums.HighlightPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == highlightPublicViewStatus,
      ) ??
      defaultValue ??
      enums.HighlightPublicViewStatus.swaggerGeneratedUnknown;
}

enums.HighlightPublicViewStatus? highlightPublicViewStatusNullableFromJson(
  Object? highlightPublicViewStatus, [
  enums.HighlightPublicViewStatus? defaultValue,
]) {
  if (highlightPublicViewStatus == null) {
    return null;
  }
  return enums.HighlightPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == highlightPublicViewStatus,
      ) ??
      defaultValue;
}

String highlightPublicViewStatusExplodedListToJson(
  List<enums.HighlightPublicViewStatus>? highlightPublicViewStatus,
) {
  return highlightPublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> highlightPublicViewStatusListToJson(
  List<enums.HighlightPublicViewStatus>? highlightPublicViewStatus,
) {
  if (highlightPublicViewStatus == null) {
    return [];
  }

  return highlightPublicViewStatus.map((e) => e.value!).toList();
}

List<enums.HighlightPublicViewStatus> highlightPublicViewStatusListFromJson(
  List? highlightPublicViewStatus, [
  List<enums.HighlightPublicViewStatus>? defaultValue,
]) {
  if (highlightPublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return highlightPublicViewStatus
      .map((e) => highlightPublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.HighlightPublicViewStatus>?
highlightPublicViewStatusNullableListFromJson(
  List? highlightPublicViewStatus, [
  List<enums.HighlightPublicViewStatus>? defaultValue,
]) {
  if (highlightPublicViewStatus == null) {
    return defaultValue;
  }

  return highlightPublicViewStatus
      .map((e) => highlightPublicViewStatusFromJson(e.toString()))
      .toList();
}

String? introductionMediaTypeNullableToJson(
  enums.IntroductionMediaType? introductionMediaType,
) {
  return introductionMediaType?.value;
}

String? introductionMediaTypeToJson(
  enums.IntroductionMediaType introductionMediaType,
) {
  return introductionMediaType.value;
}

enums.IntroductionMediaType introductionMediaTypeFromJson(
  Object? introductionMediaType, [
  enums.IntroductionMediaType? defaultValue,
]) {
  return enums.IntroductionMediaType.values.firstWhereOrNull(
        (e) => e.value == introductionMediaType,
      ) ??
      defaultValue ??
      enums.IntroductionMediaType.swaggerGeneratedUnknown;
}

enums.IntroductionMediaType? introductionMediaTypeNullableFromJson(
  Object? introductionMediaType, [
  enums.IntroductionMediaType? defaultValue,
]) {
  if (introductionMediaType == null) {
    return null;
  }
  return enums.IntroductionMediaType.values.firstWhereOrNull(
        (e) => e.value == introductionMediaType,
      ) ??
      defaultValue;
}

String introductionMediaTypeExplodedListToJson(
  List<enums.IntroductionMediaType>? introductionMediaType,
) {
  return introductionMediaType?.map((e) => e.value!).join(',') ?? '';
}

List<String> introductionMediaTypeListToJson(
  List<enums.IntroductionMediaType>? introductionMediaType,
) {
  if (introductionMediaType == null) {
    return [];
  }

  return introductionMediaType.map((e) => e.value!).toList();
}

List<enums.IntroductionMediaType> introductionMediaTypeListFromJson(
  List? introductionMediaType, [
  List<enums.IntroductionMediaType>? defaultValue,
]) {
  if (introductionMediaType == null) {
    return defaultValue ?? [];
  }

  return introductionMediaType
      .map((e) => introductionMediaTypeFromJson(e.toString()))
      .toList();
}

List<enums.IntroductionMediaType>? introductionMediaTypeNullableListFromJson(
  List? introductionMediaType, [
  List<enums.IntroductionMediaType>? defaultValue,
]) {
  if (introductionMediaType == null) {
    return defaultValue;
  }

  return introductionMediaType
      .map((e) => introductionMediaTypeFromJson(e.toString()))
      .toList();
}

String? introductionStatusNullableToJson(
  enums.IntroductionStatus? introductionStatus,
) {
  return introductionStatus?.value;
}

String? introductionStatusToJson(enums.IntroductionStatus introductionStatus) {
  return introductionStatus.value;
}

enums.IntroductionStatus introductionStatusFromJson(
  Object? introductionStatus, [
  enums.IntroductionStatus? defaultValue,
]) {
  return enums.IntroductionStatus.values.firstWhereOrNull(
        (e) => e.value == introductionStatus,
      ) ??
      defaultValue ??
      enums.IntroductionStatus.swaggerGeneratedUnknown;
}

enums.IntroductionStatus? introductionStatusNullableFromJson(
  Object? introductionStatus, [
  enums.IntroductionStatus? defaultValue,
]) {
  if (introductionStatus == null) {
    return null;
  }
  return enums.IntroductionStatus.values.firstWhereOrNull(
        (e) => e.value == introductionStatus,
      ) ??
      defaultValue;
}

String introductionStatusExplodedListToJson(
  List<enums.IntroductionStatus>? introductionStatus,
) {
  return introductionStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> introductionStatusListToJson(
  List<enums.IntroductionStatus>? introductionStatus,
) {
  if (introductionStatus == null) {
    return [];
  }

  return introductionStatus.map((e) => e.value!).toList();
}

List<enums.IntroductionStatus> introductionStatusListFromJson(
  List? introductionStatus, [
  List<enums.IntroductionStatus>? defaultValue,
]) {
  if (introductionStatus == null) {
    return defaultValue ?? [];
  }

  return introductionStatus
      .map((e) => introductionStatusFromJson(e.toString()))
      .toList();
}

List<enums.IntroductionStatus>? introductionStatusNullableListFromJson(
  List? introductionStatus, [
  List<enums.IntroductionStatus>? defaultValue,
]) {
  if (introductionStatus == null) {
    return defaultValue;
  }

  return introductionStatus
      .map((e) => introductionStatusFromJson(e.toString()))
      .toList();
}

String? popupStatusNullableToJson(enums.PopupStatus? popupStatus) {
  return popupStatus?.value;
}

String? popupStatusToJson(enums.PopupStatus popupStatus) {
  return popupStatus.value;
}

enums.PopupStatus popupStatusFromJson(
  Object? popupStatus, [
  enums.PopupStatus? defaultValue,
]) {
  return enums.PopupStatus.values.firstWhereOrNull(
        (e) => e.value == popupStatus,
      ) ??
      defaultValue ??
      enums.PopupStatus.swaggerGeneratedUnknown;
}

enums.PopupStatus? popupStatusNullableFromJson(
  Object? popupStatus, [
  enums.PopupStatus? defaultValue,
]) {
  if (popupStatus == null) {
    return null;
  }
  return enums.PopupStatus.values.firstWhereOrNull(
        (e) => e.value == popupStatus,
      ) ??
      defaultValue;
}

String popupStatusExplodedListToJson(List<enums.PopupStatus>? popupStatus) {
  return popupStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> popupStatusListToJson(List<enums.PopupStatus>? popupStatus) {
  if (popupStatus == null) {
    return [];
  }

  return popupStatus.map((e) => e.value!).toList();
}

List<enums.PopupStatus> popupStatusListFromJson(
  List? popupStatus, [
  List<enums.PopupStatus>? defaultValue,
]) {
  if (popupStatus == null) {
    return defaultValue ?? [];
  }

  return popupStatus.map((e) => popupStatusFromJson(e.toString())).toList();
}

List<enums.PopupStatus>? popupStatusNullableListFromJson(
  List? popupStatus, [
  List<enums.PopupStatus>? defaultValue,
]) {
  if (popupStatus == null) {
    return defaultValue;
  }

  return popupStatus.map((e) => popupStatusFromJson(e.toString())).toList();
}

String? purchaseStatusResponseTicketStatusNullableToJson(
  enums.PurchaseStatusResponseTicketStatus? purchaseStatusResponseTicketStatus,
) {
  return purchaseStatusResponseTicketStatus?.value;
}

String? purchaseStatusResponseTicketStatusToJson(
  enums.PurchaseStatusResponseTicketStatus purchaseStatusResponseTicketStatus,
) {
  return purchaseStatusResponseTicketStatus.value;
}

enums.PurchaseStatusResponseTicketStatus
purchaseStatusResponseTicketStatusFromJson(
  Object? purchaseStatusResponseTicketStatus, [
  enums.PurchaseStatusResponseTicketStatus? defaultValue,
]) {
  return enums.PurchaseStatusResponseTicketStatus.values.firstWhereOrNull(
        (e) => e.value == purchaseStatusResponseTicketStatus,
      ) ??
      defaultValue ??
      enums.PurchaseStatusResponseTicketStatus.swaggerGeneratedUnknown;
}

enums.PurchaseStatusResponseTicketStatus?
purchaseStatusResponseTicketStatusNullableFromJson(
  Object? purchaseStatusResponseTicketStatus, [
  enums.PurchaseStatusResponseTicketStatus? defaultValue,
]) {
  if (purchaseStatusResponseTicketStatus == null) {
    return null;
  }
  return enums.PurchaseStatusResponseTicketStatus.values.firstWhereOrNull(
        (e) => e.value == purchaseStatusResponseTicketStatus,
      ) ??
      defaultValue;
}

String purchaseStatusResponseTicketStatusExplodedListToJson(
  List<enums.PurchaseStatusResponseTicketStatus>?
  purchaseStatusResponseTicketStatus,
) {
  return purchaseStatusResponseTicketStatus?.map((e) => e.value!).join(',') ??
      '';
}

List<String> purchaseStatusResponseTicketStatusListToJson(
  List<enums.PurchaseStatusResponseTicketStatus>?
  purchaseStatusResponseTicketStatus,
) {
  if (purchaseStatusResponseTicketStatus == null) {
    return [];
  }

  return purchaseStatusResponseTicketStatus.map((e) => e.value!).toList();
}

List<enums.PurchaseStatusResponseTicketStatus>
purchaseStatusResponseTicketStatusListFromJson(
  List? purchaseStatusResponseTicketStatus, [
  List<enums.PurchaseStatusResponseTicketStatus>? defaultValue,
]) {
  if (purchaseStatusResponseTicketStatus == null) {
    return defaultValue ?? [];
  }

  return purchaseStatusResponseTicketStatus
      .map((e) => purchaseStatusResponseTicketStatusFromJson(e.toString()))
      .toList();
}

List<enums.PurchaseStatusResponseTicketStatus>?
purchaseStatusResponseTicketStatusNullableListFromJson(
  List? purchaseStatusResponseTicketStatus, [
  List<enums.PurchaseStatusResponseTicketStatus>? defaultValue,
]) {
  if (purchaseStatusResponseTicketStatus == null) {
    return defaultValue;
  }

  return purchaseStatusResponseTicketStatus
      .map((e) => purchaseStatusResponseTicketStatusFromJson(e.toString()))
      .toList();
}

String? purchaseStatusResponsePaymentStatusNullableToJson(
  enums.PurchaseStatusResponsePaymentStatus?
  purchaseStatusResponsePaymentStatus,
) {
  return purchaseStatusResponsePaymentStatus?.value;
}

String? purchaseStatusResponsePaymentStatusToJson(
  enums.PurchaseStatusResponsePaymentStatus purchaseStatusResponsePaymentStatus,
) {
  return purchaseStatusResponsePaymentStatus.value;
}

enums.PurchaseStatusResponsePaymentStatus
purchaseStatusResponsePaymentStatusFromJson(
  Object? purchaseStatusResponsePaymentStatus, [
  enums.PurchaseStatusResponsePaymentStatus? defaultValue,
]) {
  return enums.PurchaseStatusResponsePaymentStatus.values.firstWhereOrNull(
        (e) => e.value == purchaseStatusResponsePaymentStatus,
      ) ??
      defaultValue ??
      enums.PurchaseStatusResponsePaymentStatus.swaggerGeneratedUnknown;
}

enums.PurchaseStatusResponsePaymentStatus?
purchaseStatusResponsePaymentStatusNullableFromJson(
  Object? purchaseStatusResponsePaymentStatus, [
  enums.PurchaseStatusResponsePaymentStatus? defaultValue,
]) {
  if (purchaseStatusResponsePaymentStatus == null) {
    return null;
  }
  return enums.PurchaseStatusResponsePaymentStatus.values.firstWhereOrNull(
        (e) => e.value == purchaseStatusResponsePaymentStatus,
      ) ??
      defaultValue;
}

String purchaseStatusResponsePaymentStatusExplodedListToJson(
  List<enums.PurchaseStatusResponsePaymentStatus>?
  purchaseStatusResponsePaymentStatus,
) {
  return purchaseStatusResponsePaymentStatus?.map((e) => e.value!).join(',') ??
      '';
}

List<String> purchaseStatusResponsePaymentStatusListToJson(
  List<enums.PurchaseStatusResponsePaymentStatus>?
  purchaseStatusResponsePaymentStatus,
) {
  if (purchaseStatusResponsePaymentStatus == null) {
    return [];
  }

  return purchaseStatusResponsePaymentStatus.map((e) => e.value!).toList();
}

List<enums.PurchaseStatusResponsePaymentStatus>
purchaseStatusResponsePaymentStatusListFromJson(
  List? purchaseStatusResponsePaymentStatus, [
  List<enums.PurchaseStatusResponsePaymentStatus>? defaultValue,
]) {
  if (purchaseStatusResponsePaymentStatus == null) {
    return defaultValue ?? [];
  }

  return purchaseStatusResponsePaymentStatus
      .map((e) => purchaseStatusResponsePaymentStatusFromJson(e.toString()))
      .toList();
}

List<enums.PurchaseStatusResponsePaymentStatus>?
purchaseStatusResponsePaymentStatusNullableListFromJson(
  List? purchaseStatusResponsePaymentStatus, [
  List<enums.PurchaseStatusResponsePaymentStatus>? defaultValue,
]) {
  if (purchaseStatusResponsePaymentStatus == null) {
    return defaultValue;
  }

  return purchaseStatusResponsePaymentStatus
      .map((e) => purchaseStatusResponsePaymentStatusFromJson(e.toString()))
      .toList();
}

String? redeemInfoMethodNullableToJson(
  enums.RedeemInfoMethod? redeemInfoMethod,
) {
  return redeemInfoMethod?.value;
}

String? redeemInfoMethodToJson(enums.RedeemInfoMethod redeemInfoMethod) {
  return redeemInfoMethod.value;
}

enums.RedeemInfoMethod redeemInfoMethodFromJson(
  Object? redeemInfoMethod, [
  enums.RedeemInfoMethod? defaultValue,
]) {
  return enums.RedeemInfoMethod.values.firstWhereOrNull(
        (e) => e.value == redeemInfoMethod,
      ) ??
      defaultValue ??
      enums.RedeemInfoMethod.swaggerGeneratedUnknown;
}

enums.RedeemInfoMethod? redeemInfoMethodNullableFromJson(
  Object? redeemInfoMethod, [
  enums.RedeemInfoMethod? defaultValue,
]) {
  if (redeemInfoMethod == null) {
    return null;
  }
  return enums.RedeemInfoMethod.values.firstWhereOrNull(
        (e) => e.value == redeemInfoMethod,
      ) ??
      defaultValue;
}

String redeemInfoMethodExplodedListToJson(
  List<enums.RedeemInfoMethod>? redeemInfoMethod,
) {
  return redeemInfoMethod?.map((e) => e.value!).join(',') ?? '';
}

List<String> redeemInfoMethodListToJson(
  List<enums.RedeemInfoMethod>? redeemInfoMethod,
) {
  if (redeemInfoMethod == null) {
    return [];
  }

  return redeemInfoMethod.map((e) => e.value!).toList();
}

List<enums.RedeemInfoMethod> redeemInfoMethodListFromJson(
  List? redeemInfoMethod, [
  List<enums.RedeemInfoMethod>? defaultValue,
]) {
  if (redeemInfoMethod == null) {
    return defaultValue ?? [];
  }

  return redeemInfoMethod
      .map((e) => redeemInfoMethodFromJson(e.toString()))
      .toList();
}

List<enums.RedeemInfoMethod>? redeemInfoMethodNullableListFromJson(
  List? redeemInfoMethod, [
  List<enums.RedeemInfoMethod>? defaultValue,
]) {
  if (redeemInfoMethod == null) {
    return defaultValue;
  }

  return redeemInfoMethod
      .map((e) => redeemInfoMethodFromJson(e.toString()))
      .toList();
}

String? redeemWithScanTypeNullableToJson(
  enums.RedeemWithScanType? redeemWithScanType,
) {
  return redeemWithScanType?.value;
}

String? redeemWithScanTypeToJson(enums.RedeemWithScanType redeemWithScanType) {
  return redeemWithScanType.value;
}

enums.RedeemWithScanType redeemWithScanTypeFromJson(
  Object? redeemWithScanType, [
  enums.RedeemWithScanType? defaultValue,
]) {
  return enums.RedeemWithScanType.values.firstWhereOrNull(
        (e) => e.value == redeemWithScanType,
      ) ??
      defaultValue ??
      enums.RedeemWithScanType.swaggerGeneratedUnknown;
}

enums.RedeemWithScanType? redeemWithScanTypeNullableFromJson(
  Object? redeemWithScanType, [
  enums.RedeemWithScanType? defaultValue,
]) {
  if (redeemWithScanType == null) {
    return null;
  }
  return enums.RedeemWithScanType.values.firstWhereOrNull(
        (e) => e.value == redeemWithScanType,
      ) ??
      defaultValue;
}

String redeemWithScanTypeExplodedListToJson(
  List<enums.RedeemWithScanType>? redeemWithScanType,
) {
  return redeemWithScanType?.map((e) => e.value!).join(',') ?? '';
}

List<String> redeemWithScanTypeListToJson(
  List<enums.RedeemWithScanType>? redeemWithScanType,
) {
  if (redeemWithScanType == null) {
    return [];
  }

  return redeemWithScanType.map((e) => e.value!).toList();
}

List<enums.RedeemWithScanType> redeemWithScanTypeListFromJson(
  List? redeemWithScanType, [
  List<enums.RedeemWithScanType>? defaultValue,
]) {
  if (redeemWithScanType == null) {
    return defaultValue ?? [];
  }

  return redeemWithScanType
      .map((e) => redeemWithScanTypeFromJson(e.toString()))
      .toList();
}

List<enums.RedeemWithScanType>? redeemWithScanTypeNullableListFromJson(
  List? redeemWithScanType, [
  List<enums.RedeemWithScanType>? defaultValue,
]) {
  if (redeemWithScanType == null) {
    return defaultValue;
  }

  return redeemWithScanType
      .map((e) => redeemWithScanTypeFromJson(e.toString()))
      .toList();
}

String? shippingInfoStatusNullableToJson(
  enums.ShippingInfoStatus? shippingInfoStatus,
) {
  return shippingInfoStatus?.value;
}

String? shippingInfoStatusToJson(enums.ShippingInfoStatus shippingInfoStatus) {
  return shippingInfoStatus.value;
}

enums.ShippingInfoStatus shippingInfoStatusFromJson(
  Object? shippingInfoStatus, [
  enums.ShippingInfoStatus? defaultValue,
]) {
  return enums.ShippingInfoStatus.values.firstWhereOrNull(
        (e) => e.value == shippingInfoStatus,
      ) ??
      defaultValue ??
      enums.ShippingInfoStatus.swaggerGeneratedUnknown;
}

enums.ShippingInfoStatus? shippingInfoStatusNullableFromJson(
  Object? shippingInfoStatus, [
  enums.ShippingInfoStatus? defaultValue,
]) {
  if (shippingInfoStatus == null) {
    return null;
  }
  return enums.ShippingInfoStatus.values.firstWhereOrNull(
        (e) => e.value == shippingInfoStatus,
      ) ??
      defaultValue;
}

String shippingInfoStatusExplodedListToJson(
  List<enums.ShippingInfoStatus>? shippingInfoStatus,
) {
  return shippingInfoStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> shippingInfoStatusListToJson(
  List<enums.ShippingInfoStatus>? shippingInfoStatus,
) {
  if (shippingInfoStatus == null) {
    return [];
  }

  return shippingInfoStatus.map((e) => e.value!).toList();
}

List<enums.ShippingInfoStatus> shippingInfoStatusListFromJson(
  List? shippingInfoStatus, [
  List<enums.ShippingInfoStatus>? defaultValue,
]) {
  if (shippingInfoStatus == null) {
    return defaultValue ?? [];
  }

  return shippingInfoStatus
      .map((e) => shippingInfoStatusFromJson(e.toString()))
      .toList();
}

List<enums.ShippingInfoStatus>? shippingInfoStatusNullableListFromJson(
  List? shippingInfoStatus, [
  List<enums.ShippingInfoStatus>? defaultValue,
]) {
  if (shippingInfoStatus == null) {
    return defaultValue;
  }

  return shippingInfoStatus
      .map((e) => shippingInfoStatusFromJson(e.toString()))
      .toList();
}

String? shopCategoriesNullableToJson(enums.ShopCategories? shopCategories) {
  return shopCategories?.value;
}

String? shopCategoriesToJson(enums.ShopCategories shopCategories) {
  return shopCategories.value;
}

enums.ShopCategories shopCategoriesFromJson(
  Object? shopCategories, [
  enums.ShopCategories? defaultValue,
]) {
  return enums.ShopCategories.values.firstWhereOrNull(
        (e) => e.value == shopCategories,
      ) ??
      defaultValue ??
      enums.ShopCategories.swaggerGeneratedUnknown;
}

enums.ShopCategories? shopCategoriesNullableFromJson(
  Object? shopCategories, [
  enums.ShopCategories? defaultValue,
]) {
  if (shopCategories == null) {
    return null;
  }
  return enums.ShopCategories.values.firstWhereOrNull(
        (e) => e.value == shopCategories,
      ) ??
      defaultValue;
}

String shopCategoriesExplodedListToJson(
  List<enums.ShopCategories>? shopCategories,
) {
  return shopCategories?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopCategoriesListToJson(
  List<enums.ShopCategories>? shopCategories,
) {
  if (shopCategories == null) {
    return [];
  }

  return shopCategories.map((e) => e.value!).toList();
}

List<enums.ShopCategories> shopCategoriesListFromJson(
  List? shopCategories, [
  List<enums.ShopCategories>? defaultValue,
]) {
  if (shopCategories == null) {
    return defaultValue ?? [];
  }

  return shopCategories
      .map((e) => shopCategoriesFromJson(e.toString()))
      .toList();
}

List<enums.ShopCategories>? shopCategoriesNullableListFromJson(
  List? shopCategories, [
  List<enums.ShopCategories>? defaultValue,
]) {
  if (shopCategories == null) {
    return defaultValue;
  }

  return shopCategories
      .map((e) => shopCategoriesFromJson(e.toString()))
      .toList();
}

String? shopStatusNullableToJson(enums.ShopStatus? shopStatus) {
  return shopStatus?.value;
}

String? shopStatusToJson(enums.ShopStatus shopStatus) {
  return shopStatus.value;
}

enums.ShopStatus shopStatusFromJson(
  Object? shopStatus, [
  enums.ShopStatus? defaultValue,
]) {
  return enums.ShopStatus.values.firstWhereOrNull(
        (e) => e.value == shopStatus,
      ) ??
      defaultValue ??
      enums.ShopStatus.swaggerGeneratedUnknown;
}

enums.ShopStatus? shopStatusNullableFromJson(
  Object? shopStatus, [
  enums.ShopStatus? defaultValue,
]) {
  if (shopStatus == null) {
    return null;
  }
  return enums.ShopStatus.values.firstWhereOrNull(
        (e) => e.value == shopStatus,
      ) ??
      defaultValue;
}

String shopStatusExplodedListToJson(List<enums.ShopStatus>? shopStatus) {
  return shopStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopStatusListToJson(List<enums.ShopStatus>? shopStatus) {
  if (shopStatus == null) {
    return [];
  }

  return shopStatus.map((e) => e.value!).toList();
}

List<enums.ShopStatus> shopStatusListFromJson(
  List? shopStatus, [
  List<enums.ShopStatus>? defaultValue,
]) {
  if (shopStatus == null) {
    return defaultValue ?? [];
  }

  return shopStatus.map((e) => shopStatusFromJson(e.toString())).toList();
}

List<enums.ShopStatus>? shopStatusNullableListFromJson(
  List? shopStatus, [
  List<enums.ShopStatus>? defaultValue,
]) {
  if (shopStatus == null) {
    return defaultValue;
  }

  return shopStatus.map((e) => shopStatusFromJson(e.toString())).toList();
}

String? shopItemStatusNullableToJson(enums.ShopItemStatus? shopItemStatus) {
  return shopItemStatus?.value;
}

String? shopItemStatusToJson(enums.ShopItemStatus shopItemStatus) {
  return shopItemStatus.value;
}

enums.ShopItemStatus shopItemStatusFromJson(
  Object? shopItemStatus, [
  enums.ShopItemStatus? defaultValue,
]) {
  return enums.ShopItemStatus.values.firstWhereOrNull(
        (e) => e.value == shopItemStatus,
      ) ??
      defaultValue ??
      enums.ShopItemStatus.swaggerGeneratedUnknown;
}

enums.ShopItemStatus? shopItemStatusNullableFromJson(
  Object? shopItemStatus, [
  enums.ShopItemStatus? defaultValue,
]) {
  if (shopItemStatus == null) {
    return null;
  }
  return enums.ShopItemStatus.values.firstWhereOrNull(
        (e) => e.value == shopItemStatus,
      ) ??
      defaultValue;
}

String shopItemStatusExplodedListToJson(
  List<enums.ShopItemStatus>? shopItemStatus,
) {
  return shopItemStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopItemStatusListToJson(
  List<enums.ShopItemStatus>? shopItemStatus,
) {
  if (shopItemStatus == null) {
    return [];
  }

  return shopItemStatus.map((e) => e.value!).toList();
}

List<enums.ShopItemStatus> shopItemStatusListFromJson(
  List? shopItemStatus, [
  List<enums.ShopItemStatus>? defaultValue,
]) {
  if (shopItemStatus == null) {
    return defaultValue ?? [];
  }

  return shopItemStatus
      .map((e) => shopItemStatusFromJson(e.toString()))
      .toList();
}

List<enums.ShopItemStatus>? shopItemStatusNullableListFromJson(
  List? shopItemStatus, [
  List<enums.ShopItemStatus>? defaultValue,
]) {
  if (shopItemStatus == null) {
    return defaultValue;
  }

  return shopItemStatus
      .map((e) => shopItemStatusFromJson(e.toString()))
      .toList();
}

String? shopItemPublicViewStatusNullableToJson(
  enums.ShopItemPublicViewStatus? shopItemPublicViewStatus,
) {
  return shopItemPublicViewStatus?.value;
}

String? shopItemPublicViewStatusToJson(
  enums.ShopItemPublicViewStatus shopItemPublicViewStatus,
) {
  return shopItemPublicViewStatus.value;
}

enums.ShopItemPublicViewStatus shopItemPublicViewStatusFromJson(
  Object? shopItemPublicViewStatus, [
  enums.ShopItemPublicViewStatus? defaultValue,
]) {
  return enums.ShopItemPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == shopItemPublicViewStatus,
      ) ??
      defaultValue ??
      enums.ShopItemPublicViewStatus.swaggerGeneratedUnknown;
}

enums.ShopItemPublicViewStatus? shopItemPublicViewStatusNullableFromJson(
  Object? shopItemPublicViewStatus, [
  enums.ShopItemPublicViewStatus? defaultValue,
]) {
  if (shopItemPublicViewStatus == null) {
    return null;
  }
  return enums.ShopItemPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == shopItemPublicViewStatus,
      ) ??
      defaultValue;
}

String shopItemPublicViewStatusExplodedListToJson(
  List<enums.ShopItemPublicViewStatus>? shopItemPublicViewStatus,
) {
  return shopItemPublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopItemPublicViewStatusListToJson(
  List<enums.ShopItemPublicViewStatus>? shopItemPublicViewStatus,
) {
  if (shopItemPublicViewStatus == null) {
    return [];
  }

  return shopItemPublicViewStatus.map((e) => e.value!).toList();
}

List<enums.ShopItemPublicViewStatus> shopItemPublicViewStatusListFromJson(
  List? shopItemPublicViewStatus, [
  List<enums.ShopItemPublicViewStatus>? defaultValue,
]) {
  if (shopItemPublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return shopItemPublicViewStatus
      .map((e) => shopItemPublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.ShopItemPublicViewStatus>?
shopItemPublicViewStatusNullableListFromJson(
  List? shopItemPublicViewStatus, [
  List<enums.ShopItemPublicViewStatus>? defaultValue,
]) {
  if (shopItemPublicViewStatus == null) {
    return defaultValue;
  }

  return shopItemPublicViewStatus
      .map((e) => shopItemPublicViewStatusFromJson(e.toString()))
      .toList();
}

String? shopPublicViewCategoriesNullableToJson(
  enums.ShopPublicViewCategories? shopPublicViewCategories,
) {
  return shopPublicViewCategories?.value;
}

String? shopPublicViewCategoriesToJson(
  enums.ShopPublicViewCategories shopPublicViewCategories,
) {
  return shopPublicViewCategories.value;
}

enums.ShopPublicViewCategories shopPublicViewCategoriesFromJson(
  Object? shopPublicViewCategories, [
  enums.ShopPublicViewCategories? defaultValue,
]) {
  return enums.ShopPublicViewCategories.values.firstWhereOrNull(
        (e) => e.value == shopPublicViewCategories,
      ) ??
      defaultValue ??
      enums.ShopPublicViewCategories.swaggerGeneratedUnknown;
}

enums.ShopPublicViewCategories? shopPublicViewCategoriesNullableFromJson(
  Object? shopPublicViewCategories, [
  enums.ShopPublicViewCategories? defaultValue,
]) {
  if (shopPublicViewCategories == null) {
    return null;
  }
  return enums.ShopPublicViewCategories.values.firstWhereOrNull(
        (e) => e.value == shopPublicViewCategories,
      ) ??
      defaultValue;
}

String shopPublicViewCategoriesExplodedListToJson(
  List<enums.ShopPublicViewCategories>? shopPublicViewCategories,
) {
  return shopPublicViewCategories?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopPublicViewCategoriesListToJson(
  List<enums.ShopPublicViewCategories>? shopPublicViewCategories,
) {
  if (shopPublicViewCategories == null) {
    return [];
  }

  return shopPublicViewCategories.map((e) => e.value!).toList();
}

List<enums.ShopPublicViewCategories> shopPublicViewCategoriesListFromJson(
  List? shopPublicViewCategories, [
  List<enums.ShopPublicViewCategories>? defaultValue,
]) {
  if (shopPublicViewCategories == null) {
    return defaultValue ?? [];
  }

  return shopPublicViewCategories
      .map((e) => shopPublicViewCategoriesFromJson(e.toString()))
      .toList();
}

List<enums.ShopPublicViewCategories>?
shopPublicViewCategoriesNullableListFromJson(
  List? shopPublicViewCategories, [
  List<enums.ShopPublicViewCategories>? defaultValue,
]) {
  if (shopPublicViewCategories == null) {
    return defaultValue;
  }

  return shopPublicViewCategories
      .map((e) => shopPublicViewCategoriesFromJson(e.toString()))
      .toList();
}

String? shopPublicViewStatusNullableToJson(
  enums.ShopPublicViewStatus? shopPublicViewStatus,
) {
  return shopPublicViewStatus?.value;
}

String? shopPublicViewStatusToJson(
  enums.ShopPublicViewStatus shopPublicViewStatus,
) {
  return shopPublicViewStatus.value;
}

enums.ShopPublicViewStatus shopPublicViewStatusFromJson(
  Object? shopPublicViewStatus, [
  enums.ShopPublicViewStatus? defaultValue,
]) {
  return enums.ShopPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == shopPublicViewStatus,
      ) ??
      defaultValue ??
      enums.ShopPublicViewStatus.swaggerGeneratedUnknown;
}

enums.ShopPublicViewStatus? shopPublicViewStatusNullableFromJson(
  Object? shopPublicViewStatus, [
  enums.ShopPublicViewStatus? defaultValue,
]) {
  if (shopPublicViewStatus == null) {
    return null;
  }
  return enums.ShopPublicViewStatus.values.firstWhereOrNull(
        (e) => e.value == shopPublicViewStatus,
      ) ??
      defaultValue;
}

String shopPublicViewStatusExplodedListToJson(
  List<enums.ShopPublicViewStatus>? shopPublicViewStatus,
) {
  return shopPublicViewStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopPublicViewStatusListToJson(
  List<enums.ShopPublicViewStatus>? shopPublicViewStatus,
) {
  if (shopPublicViewStatus == null) {
    return [];
  }

  return shopPublicViewStatus.map((e) => e.value!).toList();
}

List<enums.ShopPublicViewStatus> shopPublicViewStatusListFromJson(
  List? shopPublicViewStatus, [
  List<enums.ShopPublicViewStatus>? defaultValue,
]) {
  if (shopPublicViewStatus == null) {
    return defaultValue ?? [];
  }

  return shopPublicViewStatus
      .map((e) => shopPublicViewStatusFromJson(e.toString()))
      .toList();
}

List<enums.ShopPublicViewStatus>? shopPublicViewStatusNullableListFromJson(
  List? shopPublicViewStatus, [
  List<enums.ShopPublicViewStatus>? defaultValue,
]) {
  if (shopPublicViewStatus == null) {
    return defaultValue;
  }

  return shopPublicViewStatus
      .map((e) => shopPublicViewStatusFromJson(e.toString()))
      .toList();
}

String? shopUserRoleRoleNullableToJson(
  enums.ShopUserRoleRole? shopUserRoleRole,
) {
  return shopUserRoleRole?.value;
}

String? shopUserRoleRoleToJson(enums.ShopUserRoleRole shopUserRoleRole) {
  return shopUserRoleRole.value;
}

enums.ShopUserRoleRole shopUserRoleRoleFromJson(
  Object? shopUserRoleRole, [
  enums.ShopUserRoleRole? defaultValue,
]) {
  return enums.ShopUserRoleRole.values.firstWhereOrNull(
        (e) => e.value == shopUserRoleRole,
      ) ??
      defaultValue ??
      enums.ShopUserRoleRole.swaggerGeneratedUnknown;
}

enums.ShopUserRoleRole? shopUserRoleRoleNullableFromJson(
  Object? shopUserRoleRole, [
  enums.ShopUserRoleRole? defaultValue,
]) {
  if (shopUserRoleRole == null) {
    return null;
  }
  return enums.ShopUserRoleRole.values.firstWhereOrNull(
        (e) => e.value == shopUserRoleRole,
      ) ??
      defaultValue;
}

String shopUserRoleRoleExplodedListToJson(
  List<enums.ShopUserRoleRole>? shopUserRoleRole,
) {
  return shopUserRoleRole?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopUserRoleRoleListToJson(
  List<enums.ShopUserRoleRole>? shopUserRoleRole,
) {
  if (shopUserRoleRole == null) {
    return [];
  }

  return shopUserRoleRole.map((e) => e.value!).toList();
}

List<enums.ShopUserRoleRole> shopUserRoleRoleListFromJson(
  List? shopUserRoleRole, [
  List<enums.ShopUserRoleRole>? defaultValue,
]) {
  if (shopUserRoleRole == null) {
    return defaultValue ?? [];
  }

  return shopUserRoleRole
      .map((e) => shopUserRoleRoleFromJson(e.toString()))
      .toList();
}

List<enums.ShopUserRoleRole>? shopUserRoleRoleNullableListFromJson(
  List? shopUserRoleRole, [
  List<enums.ShopUserRoleRole>? defaultValue,
]) {
  if (shopUserRoleRole == null) {
    return defaultValue;
  }

  return shopUserRoleRole
      .map((e) => shopUserRoleRoleFromJson(e.toString()))
      .toList();
}

String? shopWithRolesCategoriesNullableToJson(
  enums.ShopWithRolesCategories? shopWithRolesCategories,
) {
  return shopWithRolesCategories?.value;
}

String? shopWithRolesCategoriesToJson(
  enums.ShopWithRolesCategories shopWithRolesCategories,
) {
  return shopWithRolesCategories.value;
}

enums.ShopWithRolesCategories shopWithRolesCategoriesFromJson(
  Object? shopWithRolesCategories, [
  enums.ShopWithRolesCategories? defaultValue,
]) {
  return enums.ShopWithRolesCategories.values.firstWhereOrNull(
        (e) => e.value == shopWithRolesCategories,
      ) ??
      defaultValue ??
      enums.ShopWithRolesCategories.swaggerGeneratedUnknown;
}

enums.ShopWithRolesCategories? shopWithRolesCategoriesNullableFromJson(
  Object? shopWithRolesCategories, [
  enums.ShopWithRolesCategories? defaultValue,
]) {
  if (shopWithRolesCategories == null) {
    return null;
  }
  return enums.ShopWithRolesCategories.values.firstWhereOrNull(
        (e) => e.value == shopWithRolesCategories,
      ) ??
      defaultValue;
}

String shopWithRolesCategoriesExplodedListToJson(
  List<enums.ShopWithRolesCategories>? shopWithRolesCategories,
) {
  return shopWithRolesCategories?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopWithRolesCategoriesListToJson(
  List<enums.ShopWithRolesCategories>? shopWithRolesCategories,
) {
  if (shopWithRolesCategories == null) {
    return [];
  }

  return shopWithRolesCategories.map((e) => e.value!).toList();
}

List<enums.ShopWithRolesCategories> shopWithRolesCategoriesListFromJson(
  List? shopWithRolesCategories, [
  List<enums.ShopWithRolesCategories>? defaultValue,
]) {
  if (shopWithRolesCategories == null) {
    return defaultValue ?? [];
  }

  return shopWithRolesCategories
      .map((e) => shopWithRolesCategoriesFromJson(e.toString()))
      .toList();
}

List<enums.ShopWithRolesCategories>?
shopWithRolesCategoriesNullableListFromJson(
  List? shopWithRolesCategories, [
  List<enums.ShopWithRolesCategories>? defaultValue,
]) {
  if (shopWithRolesCategories == null) {
    return defaultValue;
  }

  return shopWithRolesCategories
      .map((e) => shopWithRolesCategoriesFromJson(e.toString()))
      .toList();
}

String? shopWithRolesStatusNullableToJson(
  enums.ShopWithRolesStatus? shopWithRolesStatus,
) {
  return shopWithRolesStatus?.value;
}

String? shopWithRolesStatusToJson(
  enums.ShopWithRolesStatus shopWithRolesStatus,
) {
  return shopWithRolesStatus.value;
}

enums.ShopWithRolesStatus shopWithRolesStatusFromJson(
  Object? shopWithRolesStatus, [
  enums.ShopWithRolesStatus? defaultValue,
]) {
  return enums.ShopWithRolesStatus.values.firstWhereOrNull(
        (e) => e.value == shopWithRolesStatus,
      ) ??
      defaultValue ??
      enums.ShopWithRolesStatus.swaggerGeneratedUnknown;
}

enums.ShopWithRolesStatus? shopWithRolesStatusNullableFromJson(
  Object? shopWithRolesStatus, [
  enums.ShopWithRolesStatus? defaultValue,
]) {
  if (shopWithRolesStatus == null) {
    return null;
  }
  return enums.ShopWithRolesStatus.values.firstWhereOrNull(
        (e) => e.value == shopWithRolesStatus,
      ) ??
      defaultValue;
}

String shopWithRolesStatusExplodedListToJson(
  List<enums.ShopWithRolesStatus>? shopWithRolesStatus,
) {
  return shopWithRolesStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopWithRolesStatusListToJson(
  List<enums.ShopWithRolesStatus>? shopWithRolesStatus,
) {
  if (shopWithRolesStatus == null) {
    return [];
  }

  return shopWithRolesStatus.map((e) => e.value!).toList();
}

List<enums.ShopWithRolesStatus> shopWithRolesStatusListFromJson(
  List? shopWithRolesStatus, [
  List<enums.ShopWithRolesStatus>? defaultValue,
]) {
  if (shopWithRolesStatus == null) {
    return defaultValue ?? [];
  }

  return shopWithRolesStatus
      .map((e) => shopWithRolesStatusFromJson(e.toString()))
      .toList();
}

List<enums.ShopWithRolesStatus>? shopWithRolesStatusNullableListFromJson(
  List? shopWithRolesStatus, [
  List<enums.ShopWithRolesStatus>? defaultValue,
]) {
  if (shopWithRolesStatus == null) {
    return defaultValue;
  }

  return shopWithRolesStatus
      .map((e) => shopWithRolesStatusFromJson(e.toString()))
      .toList();
}

String? shopWithRolesRolesNullableToJson(
  enums.ShopWithRolesRoles? shopWithRolesRoles,
) {
  return shopWithRolesRoles?.value;
}

String? shopWithRolesRolesToJson(enums.ShopWithRolesRoles shopWithRolesRoles) {
  return shopWithRolesRoles.value;
}

enums.ShopWithRolesRoles shopWithRolesRolesFromJson(
  Object? shopWithRolesRoles, [
  enums.ShopWithRolesRoles? defaultValue,
]) {
  return enums.ShopWithRolesRoles.values.firstWhereOrNull(
        (e) => e.value == shopWithRolesRoles,
      ) ??
      defaultValue ??
      enums.ShopWithRolesRoles.swaggerGeneratedUnknown;
}

enums.ShopWithRolesRoles? shopWithRolesRolesNullableFromJson(
  Object? shopWithRolesRoles, [
  enums.ShopWithRolesRoles? defaultValue,
]) {
  if (shopWithRolesRoles == null) {
    return null;
  }
  return enums.ShopWithRolesRoles.values.firstWhereOrNull(
        (e) => e.value == shopWithRolesRoles,
      ) ??
      defaultValue;
}

String shopWithRolesRolesExplodedListToJson(
  List<enums.ShopWithRolesRoles>? shopWithRolesRoles,
) {
  return shopWithRolesRoles?.map((e) => e.value!).join(',') ?? '';
}

List<String> shopWithRolesRolesListToJson(
  List<enums.ShopWithRolesRoles>? shopWithRolesRoles,
) {
  if (shopWithRolesRoles == null) {
    return [];
  }

  return shopWithRolesRoles.map((e) => e.value!).toList();
}

List<enums.ShopWithRolesRoles> shopWithRolesRolesListFromJson(
  List? shopWithRolesRoles, [
  List<enums.ShopWithRolesRoles>? defaultValue,
]) {
  if (shopWithRolesRoles == null) {
    return defaultValue ?? [];
  }

  return shopWithRolesRoles
      .map((e) => shopWithRolesRolesFromJson(e.toString()))
      .toList();
}

List<enums.ShopWithRolesRoles>? shopWithRolesRolesNullableListFromJson(
  List? shopWithRolesRoles, [
  List<enums.ShopWithRolesRoles>? defaultValue,
]) {
  if (shopWithRolesRoles == null) {
    return defaultValue;
  }

  return shopWithRolesRoles
      .map((e) => shopWithRolesRolesFromJson(e.toString()))
      .toList();
}

String? socialMediaTypeNullableToJson(enums.SocialMediaType? socialMediaType) {
  return socialMediaType?.value;
}

String? socialMediaTypeToJson(enums.SocialMediaType socialMediaType) {
  return socialMediaType.value;
}

enums.SocialMediaType socialMediaTypeFromJson(
  Object? socialMediaType, [
  enums.SocialMediaType? defaultValue,
]) {
  return enums.SocialMediaType.values.firstWhereOrNull(
        (e) => e.value == socialMediaType,
      ) ??
      defaultValue ??
      enums.SocialMediaType.swaggerGeneratedUnknown;
}

enums.SocialMediaType? socialMediaTypeNullableFromJson(
  Object? socialMediaType, [
  enums.SocialMediaType? defaultValue,
]) {
  if (socialMediaType == null) {
    return null;
  }
  return enums.SocialMediaType.values.firstWhereOrNull(
        (e) => e.value == socialMediaType,
      ) ??
      defaultValue;
}

String socialMediaTypeExplodedListToJson(
  List<enums.SocialMediaType>? socialMediaType,
) {
  return socialMediaType?.map((e) => e.value!).join(',') ?? '';
}

List<String> socialMediaTypeListToJson(
  List<enums.SocialMediaType>? socialMediaType,
) {
  if (socialMediaType == null) {
    return [];
  }

  return socialMediaType.map((e) => e.value!).toList();
}

List<enums.SocialMediaType> socialMediaTypeListFromJson(
  List? socialMediaType, [
  List<enums.SocialMediaType>? defaultValue,
]) {
  if (socialMediaType == null) {
    return defaultValue ?? [];
  }

  return socialMediaType
      .map((e) => socialMediaTypeFromJson(e.toString()))
      .toList();
}

List<enums.SocialMediaType>? socialMediaTypeNullableListFromJson(
  List? socialMediaType, [
  List<enums.SocialMediaType>? defaultValue,
]) {
  if (socialMediaType == null) {
    return defaultValue;
  }

  return socialMediaType
      .map((e) => socialMediaTypeFromJson(e.toString()))
      .toList();
}

String? tagTagTypeNullableToJson(enums.TagTagType? tagTagType) {
  return tagTagType?.value;
}

String? tagTagTypeToJson(enums.TagTagType tagTagType) {
  return tagTagType.value;
}

enums.TagTagType tagTagTypeFromJson(
  Object? tagTagType, [
  enums.TagTagType? defaultValue,
]) {
  return enums.TagTagType.values.firstWhereOrNull(
        (e) => e.value == tagTagType,
      ) ??
      defaultValue ??
      enums.TagTagType.swaggerGeneratedUnknown;
}

enums.TagTagType? tagTagTypeNullableFromJson(
  Object? tagTagType, [
  enums.TagTagType? defaultValue,
]) {
  if (tagTagType == null) {
    return null;
  }
  return enums.TagTagType.values.firstWhereOrNull(
        (e) => e.value == tagTagType,
      ) ??
      defaultValue;
}

String tagTagTypeExplodedListToJson(List<enums.TagTagType>? tagTagType) {
  return tagTagType?.map((e) => e.value!).join(',') ?? '';
}

List<String> tagTagTypeListToJson(List<enums.TagTagType>? tagTagType) {
  if (tagTagType == null) {
    return [];
  }

  return tagTagType.map((e) => e.value!).toList();
}

List<enums.TagTagType> tagTagTypeListFromJson(
  List? tagTagType, [
  List<enums.TagTagType>? defaultValue,
]) {
  if (tagTagType == null) {
    return defaultValue ?? [];
  }

  return tagTagType.map((e) => tagTagTypeFromJson(e.toString())).toList();
}

List<enums.TagTagType>? tagTagTypeNullableListFromJson(
  List? tagTagType, [
  List<enums.TagTagType>? defaultValue,
]) {
  if (tagTagType == null) {
    return defaultValue;
  }

  return tagTagType.map((e) => tagTagTypeFromJson(e.toString())).toList();
}

String? tagStatusNullableToJson(enums.TagStatus? tagStatus) {
  return tagStatus?.value;
}

String? tagStatusToJson(enums.TagStatus tagStatus) {
  return tagStatus.value;
}

enums.TagStatus tagStatusFromJson(
  Object? tagStatus, [
  enums.TagStatus? defaultValue,
]) {
  return enums.TagStatus.values.firstWhereOrNull((e) => e.value == tagStatus) ??
      defaultValue ??
      enums.TagStatus.swaggerGeneratedUnknown;
}

enums.TagStatus? tagStatusNullableFromJson(
  Object? tagStatus, [
  enums.TagStatus? defaultValue,
]) {
  if (tagStatus == null) {
    return null;
  }
  return enums.TagStatus.values.firstWhereOrNull((e) => e.value == tagStatus) ??
      defaultValue;
}

String tagStatusExplodedListToJson(List<enums.TagStatus>? tagStatus) {
  return tagStatus?.map((e) => e.value!).join(',') ?? '';
}

List<String> tagStatusListToJson(List<enums.TagStatus>? tagStatus) {
  if (tagStatus == null) {
    return [];
  }

  return tagStatus.map((e) => e.value!).toList();
}

List<enums.TagStatus> tagStatusListFromJson(
  List? tagStatus, [
  List<enums.TagStatus>? defaultValue,
]) {
  if (tagStatus == null) {
    return defaultValue ?? [];
  }

  return tagStatus.map((e) => tagStatusFromJson(e.toString())).toList();
}

List<enums.TagStatus>? tagStatusNullableListFromJson(
  List? tagStatus, [
  List<enums.TagStatus>? defaultValue,
]) {
  if (tagStatus == null) {
    return defaultValue;
  }

  return tagStatus.map((e) => tagStatusFromJson(e.toString())).toList();
}

String? updateBackOfficeUserInfoRolesNullableToJson(
  enums.UpdateBackOfficeUserInfoRoles? updateBackOfficeUserInfoRoles,
) {
  return updateBackOfficeUserInfoRoles?.value;
}

String? updateBackOfficeUserInfoRolesToJson(
  enums.UpdateBackOfficeUserInfoRoles updateBackOfficeUserInfoRoles,
) {
  return updateBackOfficeUserInfoRoles.value;
}

enums.UpdateBackOfficeUserInfoRoles updateBackOfficeUserInfoRolesFromJson(
  Object? updateBackOfficeUserInfoRoles, [
  enums.UpdateBackOfficeUserInfoRoles? defaultValue,
]) {
  return enums.UpdateBackOfficeUserInfoRoles.values.firstWhereOrNull(
        (e) => e.value == updateBackOfficeUserInfoRoles,
      ) ??
      defaultValue ??
      enums.UpdateBackOfficeUserInfoRoles.swaggerGeneratedUnknown;
}

enums.UpdateBackOfficeUserInfoRoles?
updateBackOfficeUserInfoRolesNullableFromJson(
  Object? updateBackOfficeUserInfoRoles, [
  enums.UpdateBackOfficeUserInfoRoles? defaultValue,
]) {
  if (updateBackOfficeUserInfoRoles == null) {
    return null;
  }
  return enums.UpdateBackOfficeUserInfoRoles.values.firstWhereOrNull(
        (e) => e.value == updateBackOfficeUserInfoRoles,
      ) ??
      defaultValue;
}

String updateBackOfficeUserInfoRolesExplodedListToJson(
  List<enums.UpdateBackOfficeUserInfoRoles>? updateBackOfficeUserInfoRoles,
) {
  return updateBackOfficeUserInfoRoles?.map((e) => e.value!).join(',') ?? '';
}

List<String> updateBackOfficeUserInfoRolesListToJson(
  List<enums.UpdateBackOfficeUserInfoRoles>? updateBackOfficeUserInfoRoles,
) {
  if (updateBackOfficeUserInfoRoles == null) {
    return [];
  }

  return updateBackOfficeUserInfoRoles.map((e) => e.value!).toList();
}

List<enums.UpdateBackOfficeUserInfoRoles>
updateBackOfficeUserInfoRolesListFromJson(
  List? updateBackOfficeUserInfoRoles, [
  List<enums.UpdateBackOfficeUserInfoRoles>? defaultValue,
]) {
  if (updateBackOfficeUserInfoRoles == null) {
    return defaultValue ?? [];
  }

  return updateBackOfficeUserInfoRoles
      .map((e) => updateBackOfficeUserInfoRolesFromJson(e.toString()))
      .toList();
}

List<enums.UpdateBackOfficeUserInfoRoles>?
updateBackOfficeUserInfoRolesNullableListFromJson(
  List? updateBackOfficeUserInfoRoles, [
  List<enums.UpdateBackOfficeUserInfoRoles>? defaultValue,
]) {
  if (updateBackOfficeUserInfoRoles == null) {
    return defaultValue;
  }

  return updateBackOfficeUserInfoRoles
      .map((e) => updateBackOfficeUserInfoRolesFromJson(e.toString()))
      .toList();
}

String? userCampaignProgressPublicViewJoinedTypeNullableToJson(
  enums.UserCampaignProgressPublicViewJoinedType?
  userCampaignProgressPublicViewJoinedType,
) {
  return userCampaignProgressPublicViewJoinedType?.value;
}

String? userCampaignProgressPublicViewJoinedTypeToJson(
  enums.UserCampaignProgressPublicViewJoinedType
  userCampaignProgressPublicViewJoinedType,
) {
  return userCampaignProgressPublicViewJoinedType.value;
}

enums.UserCampaignProgressPublicViewJoinedType
userCampaignProgressPublicViewJoinedTypeFromJson(
  Object? userCampaignProgressPublicViewJoinedType, [
  enums.UserCampaignProgressPublicViewJoinedType? defaultValue,
]) {
  return enums.UserCampaignProgressPublicViewJoinedType.values.firstWhereOrNull(
        (e) => e.value == userCampaignProgressPublicViewJoinedType,
      ) ??
      defaultValue ??
      enums.UserCampaignProgressPublicViewJoinedType.swaggerGeneratedUnknown;
}

enums.UserCampaignProgressPublicViewJoinedType?
userCampaignProgressPublicViewJoinedTypeNullableFromJson(
  Object? userCampaignProgressPublicViewJoinedType, [
  enums.UserCampaignProgressPublicViewJoinedType? defaultValue,
]) {
  if (userCampaignProgressPublicViewJoinedType == null) {
    return null;
  }
  return enums.UserCampaignProgressPublicViewJoinedType.values.firstWhereOrNull(
        (e) => e.value == userCampaignProgressPublicViewJoinedType,
      ) ??
      defaultValue;
}

String userCampaignProgressPublicViewJoinedTypeExplodedListToJson(
  List<enums.UserCampaignProgressPublicViewJoinedType>?
  userCampaignProgressPublicViewJoinedType,
) {
  return userCampaignProgressPublicViewJoinedType
          ?.map((e) => e.value!)
          .join(',') ??
      '';
}

List<String> userCampaignProgressPublicViewJoinedTypeListToJson(
  List<enums.UserCampaignProgressPublicViewJoinedType>?
  userCampaignProgressPublicViewJoinedType,
) {
  if (userCampaignProgressPublicViewJoinedType == null) {
    return [];
  }

  return userCampaignProgressPublicViewJoinedType.map((e) => e.value!).toList();
}

List<enums.UserCampaignProgressPublicViewJoinedType>
userCampaignProgressPublicViewJoinedTypeListFromJson(
  List? userCampaignProgressPublicViewJoinedType, [
  List<enums.UserCampaignProgressPublicViewJoinedType>? defaultValue,
]) {
  if (userCampaignProgressPublicViewJoinedType == null) {
    return defaultValue ?? [];
  }

  return userCampaignProgressPublicViewJoinedType
      .map(
        (e) => userCampaignProgressPublicViewJoinedTypeFromJson(e.toString()),
      )
      .toList();
}

List<enums.UserCampaignProgressPublicViewJoinedType>?
userCampaignProgressPublicViewJoinedTypeNullableListFromJson(
  List? userCampaignProgressPublicViewJoinedType, [
  List<enums.UserCampaignProgressPublicViewJoinedType>? defaultValue,
]) {
  if (userCampaignProgressPublicViewJoinedType == null) {
    return defaultValue;
  }

  return userCampaignProgressPublicViewJoinedType
      .map(
        (e) => userCampaignProgressPublicViewJoinedTypeFromJson(e.toString()),
      )
      .toList();
}

String? walletTransactionTransactionTypeNullableToJson(
  enums.WalletTransactionTransactionType? walletTransactionTransactionType,
) {
  return walletTransactionTransactionType?.value;
}

String? walletTransactionTransactionTypeToJson(
  enums.WalletTransactionTransactionType walletTransactionTransactionType,
) {
  return walletTransactionTransactionType.value;
}

enums.WalletTransactionTransactionType walletTransactionTransactionTypeFromJson(
  Object? walletTransactionTransactionType, [
  enums.WalletTransactionTransactionType? defaultValue,
]) {
  return enums.WalletTransactionTransactionType.values.firstWhereOrNull(
        (e) => e.value == walletTransactionTransactionType,
      ) ??
      defaultValue ??
      enums.WalletTransactionTransactionType.swaggerGeneratedUnknown;
}

enums.WalletTransactionTransactionType?
walletTransactionTransactionTypeNullableFromJson(
  Object? walletTransactionTransactionType, [
  enums.WalletTransactionTransactionType? defaultValue,
]) {
  if (walletTransactionTransactionType == null) {
    return null;
  }
  return enums.WalletTransactionTransactionType.values.firstWhereOrNull(
        (e) => e.value == walletTransactionTransactionType,
      ) ??
      defaultValue;
}

String walletTransactionTransactionTypeExplodedListToJson(
  List<enums.WalletTransactionTransactionType>?
  walletTransactionTransactionType,
) {
  return walletTransactionTransactionType?.map((e) => e.value!).join(',') ?? '';
}

List<String> walletTransactionTransactionTypeListToJson(
  List<enums.WalletTransactionTransactionType>?
  walletTransactionTransactionType,
) {
  if (walletTransactionTransactionType == null) {
    return [];
  }

  return walletTransactionTransactionType.map((e) => e.value!).toList();
}

List<enums.WalletTransactionTransactionType>
walletTransactionTransactionTypeListFromJson(
  List? walletTransactionTransactionType, [
  List<enums.WalletTransactionTransactionType>? defaultValue,
]) {
  if (walletTransactionTransactionType == null) {
    return defaultValue ?? [];
  }

  return walletTransactionTransactionType
      .map((e) => walletTransactionTransactionTypeFromJson(e.toString()))
      .toList();
}

List<enums.WalletTransactionTransactionType>?
walletTransactionTransactionTypeNullableListFromJson(
  List? walletTransactionTransactionType, [
  List<enums.WalletTransactionTransactionType>? defaultValue,
]) {
  if (walletTransactionTransactionType == null) {
    return defaultValue;
  }

  return walletTransactionTransactionType
      .map((e) => walletTransactionTransactionTypeFromJson(e.toString()))
      .toList();
}

String? apiV1HighlightsGetHighlightTypeNullableToJson(
  enums.ApiV1HighlightsGetHighlightType? apiV1HighlightsGetHighlightType,
) {
  return apiV1HighlightsGetHighlightType?.value;
}

String? apiV1HighlightsGetHighlightTypeToJson(
  enums.ApiV1HighlightsGetHighlightType apiV1HighlightsGetHighlightType,
) {
  return apiV1HighlightsGetHighlightType.value;
}

enums.ApiV1HighlightsGetHighlightType apiV1HighlightsGetHighlightTypeFromJson(
  Object? apiV1HighlightsGetHighlightType, [
  enums.ApiV1HighlightsGetHighlightType? defaultValue,
]) {
  return enums.ApiV1HighlightsGetHighlightType.values.firstWhereOrNull(
        (e) => e.value == apiV1HighlightsGetHighlightType,
      ) ??
      defaultValue ??
      enums.ApiV1HighlightsGetHighlightType.swaggerGeneratedUnknown;
}

enums.ApiV1HighlightsGetHighlightType?
apiV1HighlightsGetHighlightTypeNullableFromJson(
  Object? apiV1HighlightsGetHighlightType, [
  enums.ApiV1HighlightsGetHighlightType? defaultValue,
]) {
  if (apiV1HighlightsGetHighlightType == null) {
    return null;
  }
  return enums.ApiV1HighlightsGetHighlightType.values.firstWhereOrNull(
        (e) => e.value == apiV1HighlightsGetHighlightType,
      ) ??
      defaultValue;
}

String apiV1HighlightsGetHighlightTypeExplodedListToJson(
  List<enums.ApiV1HighlightsGetHighlightType>? apiV1HighlightsGetHighlightType,
) {
  return apiV1HighlightsGetHighlightType?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1HighlightsGetHighlightTypeListToJson(
  List<enums.ApiV1HighlightsGetHighlightType>? apiV1HighlightsGetHighlightType,
) {
  if (apiV1HighlightsGetHighlightType == null) {
    return [];
  }

  return apiV1HighlightsGetHighlightType.map((e) => e.value!).toList();
}

List<enums.ApiV1HighlightsGetHighlightType>
apiV1HighlightsGetHighlightTypeListFromJson(
  List? apiV1HighlightsGetHighlightType, [
  List<enums.ApiV1HighlightsGetHighlightType>? defaultValue,
]) {
  if (apiV1HighlightsGetHighlightType == null) {
    return defaultValue ?? [];
  }

  return apiV1HighlightsGetHighlightType
      .map((e) => apiV1HighlightsGetHighlightTypeFromJson(e.toString()))
      .toList();
}

List<enums.ApiV1HighlightsGetHighlightType>?
apiV1HighlightsGetHighlightTypeNullableListFromJson(
  List? apiV1HighlightsGetHighlightType, [
  List<enums.ApiV1HighlightsGetHighlightType>? defaultValue,
]) {
  if (apiV1HighlightsGetHighlightType == null) {
    return defaultValue;
  }

  return apiV1HighlightsGetHighlightType
      .map((e) => apiV1HighlightsGetHighlightTypeFromJson(e.toString()))
      .toList();
}

String? apiV1BackOfficeTagsGetTagTypeNullableToJson(
  enums.ApiV1BackOfficeTagsGetTagType? apiV1BackOfficeTagsGetTagType,
) {
  return apiV1BackOfficeTagsGetTagType?.value;
}

String? apiV1BackOfficeTagsGetTagTypeToJson(
  enums.ApiV1BackOfficeTagsGetTagType apiV1BackOfficeTagsGetTagType,
) {
  return apiV1BackOfficeTagsGetTagType.value;
}

enums.ApiV1BackOfficeTagsGetTagType apiV1BackOfficeTagsGetTagTypeFromJson(
  Object? apiV1BackOfficeTagsGetTagType, [
  enums.ApiV1BackOfficeTagsGetTagType? defaultValue,
]) {
  return enums.ApiV1BackOfficeTagsGetTagType.values.firstWhereOrNull(
        (e) => e.value == apiV1BackOfficeTagsGetTagType,
      ) ??
      defaultValue ??
      enums.ApiV1BackOfficeTagsGetTagType.swaggerGeneratedUnknown;
}

enums.ApiV1BackOfficeTagsGetTagType?
apiV1BackOfficeTagsGetTagTypeNullableFromJson(
  Object? apiV1BackOfficeTagsGetTagType, [
  enums.ApiV1BackOfficeTagsGetTagType? defaultValue,
]) {
  if (apiV1BackOfficeTagsGetTagType == null) {
    return null;
  }
  return enums.ApiV1BackOfficeTagsGetTagType.values.firstWhereOrNull(
        (e) => e.value == apiV1BackOfficeTagsGetTagType,
      ) ??
      defaultValue;
}

String apiV1BackOfficeTagsGetTagTypeExplodedListToJson(
  List<enums.ApiV1BackOfficeTagsGetTagType>? apiV1BackOfficeTagsGetTagType,
) {
  return apiV1BackOfficeTagsGetTagType?.map((e) => e.value!).join(',') ?? '';
}

List<String> apiV1BackOfficeTagsGetTagTypeListToJson(
  List<enums.ApiV1BackOfficeTagsGetTagType>? apiV1BackOfficeTagsGetTagType,
) {
  if (apiV1BackOfficeTagsGetTagType == null) {
    return [];
  }

  return apiV1BackOfficeTagsGetTagType.map((e) => e.value!).toList();
}

List<enums.ApiV1BackOfficeTagsGetTagType>
apiV1BackOfficeTagsGetTagTypeListFromJson(
  List? apiV1BackOfficeTagsGetTagType, [
  List<enums.ApiV1BackOfficeTagsGetTagType>? defaultValue,
]) {
  if (apiV1BackOfficeTagsGetTagType == null) {
    return defaultValue ?? [];
  }

  return apiV1BackOfficeTagsGetTagType
      .map((e) => apiV1BackOfficeTagsGetTagTypeFromJson(e.toString()))
      .toList();
}

List<enums.ApiV1BackOfficeTagsGetTagType>?
apiV1BackOfficeTagsGetTagTypeNullableListFromJson(
  List? apiV1BackOfficeTagsGetTagType, [
  List<enums.ApiV1BackOfficeTagsGetTagType>? defaultValue,
]) {
  if (apiV1BackOfficeTagsGetTagType == null) {
    return defaultValue;
  }

  return apiV1BackOfficeTagsGetTagType
      .map((e) => apiV1BackOfficeTagsGetTagTypeFromJson(e.toString()))
      .toList();
}

typedef $JsonFactory<T> = T Function(Map<String, dynamic> json);

class $CustomJsonDecoder {
  $CustomJsonDecoder(this.factories);

  final Map<Type, $JsonFactory> factories;

  dynamic decode<T>(dynamic entity) {
    if (entity is Iterable) {
      return _decodeList<T>(entity);
    }

    if (entity is T) {
      return entity;
    }

    if (isTypeOf<T, Map>()) {
      return entity;
    }

    if (isTypeOf<T, Iterable>()) {
      return entity;
    }

    if (entity is Map<String, dynamic>) {
      return _decodeMap<T>(entity);
    }

    return entity;
  }

  T _decodeMap<T>(Map<String, dynamic> values) {
    final jsonFactory = factories[T];
    if (jsonFactory == null || jsonFactory is! $JsonFactory<T>) {
      return throw "Could not find factory for type $T. Is '$T: $T.fromJsonFactory' included in the CustomJsonDecoder instance creation in bootstrapper.dart?";
    }

    return jsonFactory(values);
  }

  List<T> _decodeList<T>(Iterable values) =>
      values.where((v) => v != null).map<T>((v) => decode<T>(v) as T).toList();
}

class $JsonSerializableConverter extends chopper.JsonConverter {
  @override
  FutureOr<chopper.Response<ResultType>> convertResponse<ResultType, Item>(
    chopper.Response response,
  ) async {
    if (response.bodyString.isEmpty) {
      // In rare cases, when let's say 204 (no content) is returned -
      // we cannot decode the missing json with the result type specified
      return chopper.Response(response.base, null, error: response.error);
    }

    if (ResultType == String) {
      return response.copyWith();
    }

    if (ResultType == DateTime) {
      return response.copyWith(
        body:
            DateTime.parse((response.body as String).replaceAll('"', ''))
                as ResultType,
      );
    }

    final jsonRes = await super.convertResponse(response);
    return jsonRes.copyWith<ResultType>(
      body: $jsonDecoder.decode<Item>(jsonRes.body) as ResultType,
    );
  }
}

final $jsonDecoder = $CustomJsonDecoder(generatedMapping);

// ignore: unused_element
String? _dateToJson(DateTime? date) {
  if (date == null) {
    return null;
  }

  final year = date.year.toString();
  final month = date.month < 10 ? '0${date.month}' : date.month.toString();
  final day = date.day < 10 ? '0${date.day}' : date.day.toString();

  return '$year-$month-$day';
}

class Wrapped<T> {
  final T value;
  const Wrapped.value(this.value);
}
