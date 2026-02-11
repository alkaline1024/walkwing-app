// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'walkwingapi.swagger.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccessTokenResponse _$AccessTokenResponseFromJson(Map<String, dynamic> json) =>
    AccessTokenResponse(
      accessToken: json['access_token'] as String,
      accessTokenExpires:
          DateTime.parse(json['access_token_expires'] as String),
      refreshToken: json['refresh_token'] as String,
      refreshTokenExpires:
          DateTime.parse(json['refresh_token_expires'] as String),
    );

Map<String, dynamic> _$AccessTokenResponseToJson(
        AccessTokenResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'access_token_expires': instance.accessTokenExpires.toIso8601String(),
      'refresh_token': instance.refreshToken,
      'refresh_token_expires': instance.refreshTokenExpires.toIso8601String(),
    };

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
      country: json['country'] as String,
      city: json['city'],
      state: json['state'],
      zipCode: json['zip_code'],
      address1: json['address_1'],
      address2: json['address_2'],
    );

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
      'country': instance.country,
      'city': instance.city,
      'state': instance.state,
      'zip_code': instance.zipCode,
      'address_1': instance.address1,
      'address_2': instance.address2,
    };

AppleMobileSignIn _$AppleMobileSignInFromJson(Map<String, dynamic> json) =>
    AppleMobileSignIn(
      identityToken: json['identity_token'] as String,
      authorizationCode: json['authorization_code'],
      appleUserId: json['apple_user_id'],
      email: json['email'],
      fullName: json['full_name'],
    );

Map<String, dynamic> _$AppleMobileSignInToJson(AppleMobileSignIn instance) =>
    <String, dynamic>{
      'identity_token': instance.identityToken,
      'authorization_code': instance.authorizationCode,
      'apple_user_id': instance.appleUserId,
      'email': instance.email,
      'full_name': instance.fullName,
    };

BackOfficeUser _$BackOfficeUserFromJson(Map<String, dynamic> json) =>
    BackOfficeUser(
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'],
      countryCode: json['country_code'],
      roles: backOfficeUserRolesListFromJson(json['roles'] as List?),
      username: json['username'] as String,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      isActive: json['is_active'] as bool,
      isPasswordSetup: json['is_password_setup'] as bool,
      lastLoginDate: DateTime.parse(json['last_login_date'] as String),
    );

Map<String, dynamic> _$BackOfficeUserToJson(BackOfficeUser instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'roles': backOfficeUserRolesListToJson(instance.roles),
      'username': instance.username,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'is_active': instance.isActive,
      'is_password_setup': instance.isPasswordSetup,
      'last_login_date': instance.lastLoginDate.toIso8601String(),
    };

BackOfficeUserListItem _$BackOfficeUserListItemFromJson(
        Map<String, dynamic> json) =>
    BackOfficeUserListItem(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      username: json['username'] as String,
      firstName: json['first_name'],
      lastName: json['last_name'],
    );

Map<String, dynamic> _$BackOfficeUserListItemToJson(
        BackOfficeUserListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'username': instance.username,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
    };

BackOfficeUserSetupPassword _$BackOfficeUserSetupPasswordFromJson(
        Map<String, dynamic> json) =>
    BackOfficeUserSetupPassword(
      password: json['password'] as String,
      confirmPassword: json['confirm_password'] as String,
    );

Map<String, dynamic> _$BackOfficeUserSetupPasswordToJson(
        BackOfficeUserSetupPassword instance) =>
    <String, dynamic>{
      'password': instance.password,
      'confirm_password': instance.confirmPassword,
    };

BackOfficeUserSignIn _$BackOfficeUserSignInFromJson(
        Map<String, dynamic> json) =>
    BackOfficeUserSignIn(
      username: json['username'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$BackOfficeUserSignInToJson(
        BackOfficeUserSignIn instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
    };

BackOfficeUserSignInResponse _$BackOfficeUserSignInResponseFromJson(
        Map<String, dynamic> json) =>
    BackOfficeUserSignInResponse(
      accessToken: json['access_token'] as String,
      accessTokenExpires:
          DateTime.parse(json['access_token_expires'] as String),
      refreshToken: json['refresh_token'] as String,
      refreshTokenExpires:
          DateTime.parse(json['refresh_token_expires'] as String),
      userInfo:
          BackOfficeUser.fromJson(json['user_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BackOfficeUserSignInResponseToJson(
        BackOfficeUserSignInResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'access_token_expires': instance.accessTokenExpires.toIso8601String(),
      'refresh_token': instance.refreshToken,
      'refresh_token_expires': instance.refreshTokenExpires.toIso8601String(),
      'user_info': instance.userInfo.toJson(),
    };

BackOfficeUserSignUp _$BackOfficeUserSignUpFromJson(
        Map<String, dynamic> json) =>
    BackOfficeUserSignUp(
      username: json['username'] as String,
      password: json['password'] as String,
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'],
    );

Map<String, dynamic> _$BackOfficeUserSignUpToJson(
        BackOfficeUserSignUp instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'phone': instance.phone,
    };

Banner _$BannerFromJson(Map<String, dynamic> json) => Banner(
      name: json['name'] as String,
      url: json['url'] as String,
      position: bannerPositionFromJson(json['position']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      status: bannerStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$BannerToJson(Banner instance) => <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
      'position': bannerPositionToJson(instance.position),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'status': bannerStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

BodyCreateBannerApiV1BackOfficeBannersPost
    _$BodyCreateBannerApiV1BackOfficeBannersPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateBannerApiV1BackOfficeBannersPost(
          bannerData: json['banner_data'] as String,
          bannerImage: json['banner_image'] as String,
        );

Map<String, dynamic> _$BodyCreateBannerApiV1BackOfficeBannersPostToJson(
        BodyCreateBannerApiV1BackOfficeBannersPost instance) =>
    <String, dynamic>{
      'banner_data': instance.bannerData,
      'banner_image': instance.bannerImage,
    };

BodyCreateCampaignApiV1BackOfficeCampaignsPost
    _$BodyCreateCampaignApiV1BackOfficeCampaignsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateCampaignApiV1BackOfficeCampaignsPost(
          campaignData: json['campaign_data'] as String,
          campaignImage: json['campaign_image'] as String,
          bannerImage: json['banner_image'] as String?,
          bannerImage: json['banner_image'] as String?,
        );

Map<String, dynamic> _$BodyCreateCampaignApiV1BackOfficeCampaignsPostToJson(
        BodyCreateCampaignApiV1BackOfficeCampaignsPost instance) =>
    <String, dynamic>{
      'campaign_data': instance.campaignData,
      'campaign_image': instance.campaignImage,
      'banner_image': instance.bannerImage,
      'banner_image': instance.bannerImage,
    };

BodyCreateChallengeApiV1BackOfficeChallengesPost
    _$BodyCreateChallengeApiV1BackOfficeChallengesPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateChallengeApiV1BackOfficeChallengesPost(
          challengeData: json['challenge_data'] as String,
          challengeImage: json['challenge_image'] as String,
          bannerImage: json['banner_image'] as String,
        );

Map<String, dynamic> _$BodyCreateChallengeApiV1BackOfficeChallengesPostToJson(
        BodyCreateChallengeApiV1BackOfficeChallengesPost instance) =>
    <String, dynamic>{
      'challenge_data': instance.challengeData,
      'challenge_image': instance.challengeImage,
      'banner_image': instance.bannerImage,
    };

BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
    _$BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost(
          teamData: json['team_data'] as String,
          teamImage: json['team_image'] as String,
        );

Map<String, dynamic>
    _$BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPostToJson(
            BodyCreateChallengeTeamApiV1BackOfficeChallengesChallengeIdChallengeTeamsPost
                instance) =>
        <String, dynamic>{
          'team_data': instance.teamData,
          'team_image': instance.teamImage,
        };

BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost
    _$BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost(
          gashaponItemData: json['gashapon_item_data'] as String,
          gashaponItemImage: json['gashapon_item_image'] as String?,
        );

Map<String, dynamic>
    _$BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPostToJson(
            BodyCreateGashaponItemApiV1BackOfficeGashaponItemsPost instance) =>
        <String, dynamic>{
          'gashapon_item_data': instance.gashaponItemData,
          'gashapon_item_image': instance.gashaponItemImage,
        };

BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost
    _$BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost(
          gashaponMachineData: json['gashapon_machine_data'] as String,
          gashaponMachineImage: json['gashapon_machine_image'] as String?,
        );

Map<String, dynamic>
    _$BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPostToJson(
            BodyCreateGashaponMachineApiV1BackOfficeGashaponMachinesPost
                instance) =>
        <String, dynamic>{
          'gashapon_machine_data': instance.gashaponMachineData,
          'gashapon_machine_image': instance.gashaponMachineImage,
        };

BodyCreateIntroductionApiV1BackOfficeIntroductionsPost
    _$BodyCreateIntroductionApiV1BackOfficeIntroductionsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateIntroductionApiV1BackOfficeIntroductionsPost(
          introductionData: json['introduction_data'] as String,
          introductionFile: json['introduction_file'] as String,
        );

Map<String, dynamic>
    _$BodyCreateIntroductionApiV1BackOfficeIntroductionsPostToJson(
            BodyCreateIntroductionApiV1BackOfficeIntroductionsPost instance) =>
        <String, dynamic>{
          'introduction_data': instance.introductionData,
          'introduction_file': instance.introductionFile,
        };

BodyCreateProfileImageApiV1UsersProfileImagePost
    _$BodyCreateProfileImageApiV1UsersProfileImagePostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateProfileImageApiV1UsersProfileImagePost(
          profileImage: json['profile_image'] as String,
        );

Map<String, dynamic> _$BodyCreateProfileImageApiV1UsersProfileImagePostToJson(
        BodyCreateProfileImageApiV1UsersProfileImagePost instance) =>
    <String, dynamic>{
      'profile_image': instance.profileImage,
    };

BodyCreateQrLocationApiV1BackOfficeQrLocationsPost
    _$BodyCreateQrLocationApiV1BackOfficeQrLocationsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateQrLocationApiV1BackOfficeQrLocationsPost(
          qrLocationData: json['qr_location_data'] as String,
          locationImage: json['location_image'] as String?,
        );

Map<String, dynamic> _$BodyCreateQrLocationApiV1BackOfficeQrLocationsPostToJson(
        BodyCreateQrLocationApiV1BackOfficeQrLocationsPost instance) =>
    <String, dynamic>{
      'qr_location_data': instance.qrLocationData,
      'location_image': instance.locationImage,
    };

BodyCreateShopApiV1BackOfficeShopsPost
    _$BodyCreateShopApiV1BackOfficeShopsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateShopApiV1BackOfficeShopsPost(
          shopData: json['shop_data'] as String,
          shopImage: json['shop_image'] as String?,
          shopItemCatalog: json['shop_item_catalog'] as String?,
        );

Map<String, dynamic> _$BodyCreateShopApiV1BackOfficeShopsPostToJson(
        BodyCreateShopApiV1BackOfficeShopsPost instance) =>
    <String, dynamic>{
      'shop_data': instance.shopData,
      'shop_image': instance.shopImage,
      'shop_item_catalog': instance.shopItemCatalog,
    };

BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost
    _$BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostFromJson(
            Map<String, dynamic> json) =>
        BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost(
          shopItemData: json['shop_item_data'] as String,
          shopItemImage: json['shop_item_image'] as String,
        );

Map<String,
    dynamic> _$BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPostToJson(
        BodyCreateShopItemApiV1BackOfficeShopsShopIdShopItemsPost instance) =>
    <String, dynamic>{
      'shop_item_data': instance.shopItemData,
      'shop_item_image': instance.shopItemImage,
    };

BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut
    _$BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut(
          bannerData: json['banner_data'] as String,
          bannerImage: json['banner_image'] as String?,
        );

Map<String, dynamic> _$BodyUpdateBannerApiV1BackOfficeBannersBannerIdPutToJson(
        BodyUpdateBannerApiV1BackOfficeBannersBannerIdPut instance) =>
    <String, dynamic>{
      'banner_data': instance.bannerData,
      'banner_image': instance.bannerImage,
    };

BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut
    _$BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut(
          campaignData: json['campaign_data'] as String,
          campaignImage: json['campaign_image'] as String?,
          bannerImage: json['banner_image'] as String?,
          bannerImage: json['banner_image'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPutToJson(
            BodyUpdateCampaignApiV1BackOfficeCampaignsCampaignIdPut instance) =>
        <String, dynamic>{
          'campaign_data': instance.campaignData,
          'campaign_image': instance.campaignImage,
          'banner_image': instance.bannerImage,
          'banner_image': instance.bannerImage,
        };

BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut
    _$BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut(
          challengeData: json['challenge_data'] as String,
          challengeImage: json['challenge_image'] as String?,
          bannerImage: json['banner_image'] as String?,
        );

Map<String,
    dynamic> _$BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPutToJson(
        BodyUpdateChallengeApiV1BackOfficeChallengesChallengeIdPut instance) =>
    <String, dynamic>{
      'challenge_data': instance.challengeData,
      'challenge_image': instance.challengeImage,
      'banner_image': instance.bannerImage,
    };

BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
    _$BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut(
          teamData: json['team_data'] as String,
          teamImage: json['team_image'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPutToJson(
            BodyUpdateChallengeTeamApiV1BackOfficeChallengeTeamsChallengeTeamIdPut
                instance) =>
        <String, dynamic>{
          'team_data': instance.teamData,
          'team_image': instance.teamImage,
        };

BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut
    _$BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut(
          gashaponItemData: json['gashapon_item_data'] as String,
          gashaponItemImage: json['gashapon_item_image'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPutToJson(
            BodyUpdateGashaponItemApiV1BackOfficeGashaponItemsGashaponItemIdPut
                instance) =>
        <String, dynamic>{
          'gashapon_item_data': instance.gashaponItemData,
          'gashapon_item_image': instance.gashaponItemImage,
        };

BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
    _$BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut(
          gashaponMachineData: json['gashapon_machine_data'] as String,
          gashaponMachineImage: json['gashapon_machine_image'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPutToJson(
            BodyUpdateGashaponMachineApiV1BackOfficeGashaponMachinesGashaponMachineIdPut
                instance) =>
        <String, dynamic>{
          'gashapon_machine_data': instance.gashaponMachineData,
          'gashapon_machine_image': instance.gashaponMachineImage,
        };

BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut
    _$BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut(
          introductionData: json['introduction_data'] as String,
          introductionFile: json['introduction_file'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPutToJson(
            BodyUpdateIntroductionApiV1BackOfficeIntroductionsIntroductionIdPut
                instance) =>
        <String, dynamic>{
          'introduction_data': instance.introductionData,
          'introduction_file': instance.introductionFile,
        };

BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut
    _$BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut(
          qrLocationData: json['qr_location_data'] as String,
          locationImage: json['location_image'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPutToJson(
            BodyUpdateQrLocationApiV1BackOfficeQrLocationsQrLocationIdPut
                instance) =>
        <String, dynamic>{
          'qr_location_data': instance.qrLocationData,
          'location_image': instance.locationImage,
        };

BodyUpdateShopApiV1BackOfficeShopsShopIdPut
    _$BodyUpdateShopApiV1BackOfficeShopsShopIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateShopApiV1BackOfficeShopsShopIdPut(
          shopData: json['shop_data'] as String,
          shopImage: json['shop_image'] as String?,
          shopItemCatalog: json['shop_item_catalog'] as String?,
        );

Map<String, dynamic> _$BodyUpdateShopApiV1BackOfficeShopsShopIdPutToJson(
        BodyUpdateShopApiV1BackOfficeShopsShopIdPut instance) =>
    <String, dynamic>{
      'shop_data': instance.shopData,
      'shop_image': instance.shopImage,
      'shop_item_catalog': instance.shopItemCatalog,
    };

BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut
    _$BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutFromJson(
            Map<String, dynamic> json) =>
        BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut(
          shopItemData: json['shop_item_data'] as String,
          shopItemImage: json['shop_item_image'] as String?,
        );

Map<String, dynamic>
    _$BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPutToJson(
            BodyUpdateShopItemApiV1BackOfficeShopItemsShopItemIdPut instance) =>
        <String, dynamic>{
          'shop_item_data': instance.shopItemData,
          'shop_item_image': instance.shopItemImage,
        };

BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost
    _$BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostFromJson(
            Map<String, dynamic> json) =>
        BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost(
          popupImage: json['popup_image'] as String,
        );

Map<String, dynamic>
    _$BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePostToJson(
            BodyUploadPopupImageApiV1BackOfficePopupsPopupIdPopupImagePost
                instance) =>
        <String, dynamic>{
          'popup_image': instance.popupImage,
        };

Campaign _$CampaignFromJson(Map<String, dynamic> json) => Campaign(
      name: json['name'] as Object,
      description: json['description'] as Object,
      campaignType: campaignCampaignTypeFromJson(json['campaign_type']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      campaignStartedDate:
          DateTime.parse(json['campaign_started_date'] as String),
      campaignEndedDate: DateTime.parse(json['campaign_ended_date'] as String),
      maximumParticipants: (json['maximum_participants'] as num).toInt(),
      completeCondition:
          campaignCompleteConditionFromJson(json['complete_condition']),
      minimumCompletedMissions: json['minimum_completed_missions'],
      campaignRewards: (json['campaign_rewards'] as List<dynamic>?)
              ?.map((e) => CampaignReward.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      status: campaignStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CampaignToJson(Campaign instance) => <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'campaign_type': campaignCampaignTypeToJson(instance.campaignType),
      'location': instance.location.toJson(),
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'campaign_started_date': instance.campaignStartedDate.toIso8601String(),
      'campaign_ended_date': instance.campaignEndedDate.toIso8601String(),
      'maximum_participants': instance.maximumParticipants,
      'complete_condition':
          campaignCompleteConditionToJson(instance.completeCondition),
      'minimum_completed_missions': instance.minimumCompletedMissions,
      'campaign_rewards':
          instance.campaignRewards?.map((e) => e.toJson()).toList(),
      'status': campaignStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

CampaignMission _$CampaignMissionFromJson(Map<String, dynamic> json) =>
    CampaignMission(
      name: json['name'] as Object,
      description: json['description'] as Object,
      missionType: campaignMissionMissionTypeFromJson(json['mission_type']),
      isRequired: json['is_required'] as bool? ?? false,
      qrLocation: json['qr_location'],
      status: campaignMissionStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      campaign: Campaign.fromJson(json['campaign'] as Map<String, dynamic>),
      order: (json['order'] as num).toInt(),
    );

Map<String, dynamic> _$CampaignMissionToJson(CampaignMission instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'mission_type': campaignMissionMissionTypeToJson(instance.missionType),
      'is_required': instance.isRequired,
      'qr_location': instance.qrLocation,
      'status': campaignMissionStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'campaign': instance.campaign.toJson(),
      'order': instance.order,
    };

CampaignMissionPublicViewWithProgress
    _$CampaignMissionPublicViewWithProgressFromJson(
            Map<String, dynamic> json) =>
        CampaignMissionPublicViewWithProgress(
          name: json['name'] as Object,
          description: json['description'] as Object,
          missionType: campaignMissionPublicViewWithProgressMissionTypeFromJson(
              json['mission_type']),
          isRequired: json['is_required'] as bool? ?? false,
          qrLocation: json['qr_location'],
          status: campaignMissionPublicViewWithProgressStatusFromJson(
              json['status']),
          id: json['id'] as String,
          createdDate: DateTime.parse(json['created_date'] as String),
          updatedDate: DateTime.parse(json['updated_date'] as String),
          order: (json['order'] as num).toInt(),
          isCompleted: json['is_completed'] as bool? ?? false,
          completedDate: json['completed_date'],
          answer: json['answer'],
        );

Map<String, dynamic> _$CampaignMissionPublicViewWithProgressToJson(
        CampaignMissionPublicViewWithProgress instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'mission_type': campaignMissionPublicViewWithProgressMissionTypeToJson(
          instance.missionType),
      'is_required': instance.isRequired,
      'qr_location': instance.qrLocation,
      'status':
          campaignMissionPublicViewWithProgressStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'order': instance.order,
      'is_completed': instance.isCompleted,
      'completed_date': instance.completedDate,
      'answer': instance.answer,
    };

CampaignPublicView _$CampaignPublicViewFromJson(Map<String, dynamic> json) =>
    CampaignPublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      campaignType:
          campaignPublicViewCampaignTypeFromJson(json['campaign_type']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      campaignStartedDate:
          DateTime.parse(json['campaign_started_date'] as String),
      campaignEndedDate: DateTime.parse(json['campaign_ended_date'] as String),
      maximumParticipants: (json['maximum_participants'] as num).toInt(),
      completeCondition: campaignPublicViewCompleteConditionFromJson(
          json['complete_condition']),
      minimumCompletedMissions: json['minimum_completed_missions'],
      campaignRewards: (json['campaign_rewards'] as List<dynamic>?)
              ?.map((e) =>
                  CampaignRewardPublicView.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      status: campaignPublicViewStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      campaignStatus: json['campaign_status'],
    );

Map<String, dynamic> _$CampaignPublicViewToJson(CampaignPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'campaign_type':
          campaignPublicViewCampaignTypeToJson(instance.campaignType),
      'location': instance.location.toJson(),
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'campaign_started_date': instance.campaignStartedDate.toIso8601String(),
      'campaign_ended_date': instance.campaignEndedDate.toIso8601String(),
      'maximum_participants': instance.maximumParticipants,
      'complete_condition':
          campaignPublicViewCompleteConditionToJson(instance.completeCondition),
      'minimum_completed_missions': instance.minimumCompletedMissions,
      'campaign_rewards':
          instance.campaignRewards?.map((e) => e.toJson()).toList(),
      'status': campaignPublicViewStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'campaign_status': instance.campaignStatus,
    };

CampaignPublicView _$CampaignPublicViewFromJson(Map<String, dynamic> json) =>
    CampaignPublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      campaignType:
          campaignPublicViewCampaignTypeFromJson(json['campaign_type']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      campaignStartedDate:
          DateTime.parse(json['campaign_started_date'] as String),
      campaignEndedDate: DateTime.parse(json['campaign_ended_date'] as String),
      maximumParticipants: (json['maximum_participants'] as num).toInt(),
      completeCondition: campaignPublicViewCompleteConditionFromJson(
          json['complete_condition']),
      minimumCompletedMissions: json['minimum_completed_missions'],
      campaignRewards: (json['campaign_rewards'] as List<dynamic>?)
              ?.map((e) =>
                  CampaignRewardPublicView.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      status: campaignPublicViewStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      campaignStatus: json['campaign_status'],
    );

Map<String, dynamic> _$CampaignPublicViewToJson(CampaignPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'campaign_type':
          campaignPublicViewCampaignTypeToJson(instance.campaignType),
      'location': instance.location.toJson(),
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'campaign_started_date': instance.campaignStartedDate.toIso8601String(),
      'campaign_ended_date': instance.campaignEndedDate.toIso8601String(),
      'maximum_participants': instance.maximumParticipants,
      'complete_condition':
          campaignPublicViewCompleteConditionToJson(instance.completeCondition),
      'minimum_completed_missions': instance.minimumCompletedMissions,
      'campaign_rewards':
          instance.campaignRewards?.map((e) => e.toJson()).toList(),
      'status': campaignPublicViewStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'campaign_status': instance.campaignStatus,
    };

CampaignPublicViewWithMeta _$CampaignPublicViewWithMetaFromJson(
        Map<String, dynamic> json) =>
    CampaignPublicViewWithMeta(
      name: json['name'] as Object,
      description: json['description'] as Object,
      campaignType:
          campaignPublicViewWithMetaCampaignTypeFromJson(json['campaign_type']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      campaignStartedDate:
          DateTime.parse(json['campaign_started_date'] as String),
      campaignEndedDate: DateTime.parse(json['campaign_ended_date'] as String),
      maximumParticipants: (json['maximum_participants'] as num).toInt(),
      completeCondition: campaignPublicViewWithMetaCompleteConditionFromJson(
          json['complete_condition']),
      minimumCompletedMissions: json['minimum_completed_missions'],
      campaignRewards: (json['campaign_rewards'] as List<dynamic>?)
              ?.map((e) =>
                  CampaignRewardPublicView.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      status: campaignPublicViewWithMetaStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      campaignStatus: json['campaign_status'],
      startingPrice: json['starting_price'],
      participantsCount: json['participants_count'],
      participantsCount: json['participants_count'],
    );

Map<String, dynamic> _$CampaignPublicViewWithMetaToJson(
        CampaignPublicViewWithMeta instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'campaign_type':
          campaignPublicViewWithMetaCampaignTypeToJson(instance.campaignType),
      'location': instance.location.toJson(),
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'campaign_started_date': instance.campaignStartedDate.toIso8601String(),
      'campaign_ended_date': instance.campaignEndedDate.toIso8601String(),
      'maximum_participants': instance.maximumParticipants,
      'complete_condition': campaignPublicViewWithMetaCompleteConditionToJson(
          instance.completeCondition),
      'minimum_completed_missions': instance.minimumCompletedMissions,
      'campaign_rewards':
          instance.campaignRewards?.map((e) => e.toJson()).toList(),
      'status': campaignPublicViewWithMetaStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'campaign_status': instance.campaignStatus,
      'starting_price': instance.startingPrice,
      'participants_count': instance.participantsCount,
      'participants_count': instance.participantsCount,
    };

CampaignReward _$CampaignRewardFromJson(Map<String, dynamic> json) =>
    CampaignReward(
      gashaponMachine: GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      gashaponMachineRolls: (json['gashapon_machine_rolls'] as num).toInt(),
    );

Map<String, dynamic> _$CampaignRewardToJson(CampaignReward instance) =>
    <String, dynamic>{
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'gashapon_machine_rolls': instance.gashaponMachineRolls,
    };

CampaignRewardPublicView _$CampaignRewardPublicViewFromJson(
        Map<String, dynamic> json) =>
    CampaignRewardPublicView(
      gashaponMachine: GashaponMachinePublicView.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      gashaponMachineRolls: (json['gashapon_machine_rolls'] as num).toInt(),
    );

Map<String, dynamic> _$CampaignRewardPublicViewToJson(
        CampaignRewardPublicView instance) =>
    <String, dynamic>{
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'gashapon_machine_rolls': instance.gashaponMachineRolls,
    };

CampaignTicket _$CampaignTicketFromJson(Map<String, dynamic> json) =>
    CampaignTicket(
      name: json['name'] as Object,
      description: json['description'] as Object,
      saleStartedDate: DateTime.parse(json['sale_started_date'] as String),
      saleEndedDate: DateTime.parse(json['sale_ended_date'] as String),
      salePrice: (json['sale_price'] as num).toInt(),
      pointDiscount: json['point_discount'] == null
          ? null
          : CampaignTicketPointDiscount.fromJson(
              json['point_discount'] as Map<String, dynamic>),
      carbonPointDiscount: json['carbon_point_discount'] == null
          ? null
          : CampaignTicketCarbonPointDiscount.fromJson(
              json['carbon_point_discount'] as Map<String, dynamic>),
      status: campaignTicketStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$CampaignTicketToJson(CampaignTicket instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'sale_started_date': instance.saleStartedDate.toIso8601String(),
      'sale_ended_date': instance.saleEndedDate.toIso8601String(),
      'sale_price': instance.salePrice,
      'point_discount': instance.pointDiscount?.toJson(),
      'carbon_point_discount': instance.carbonPointDiscount?.toJson(),
      'status': campaignTicketStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

CampaignTicketCarbonPointDiscount _$CampaignTicketCarbonPointDiscountFromJson(
        Map<String, dynamic> json) =>
    CampaignTicketCarbonPointDiscount(
      enabled: json['enabled'] as bool? ?? false,
      requiredCarbonPoint: (json['required_carbon_point'] as num?)?.toDouble(),
      discountAmount: (json['discount_amount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CampaignTicketCarbonPointDiscountToJson(
        CampaignTicketCarbonPointDiscount instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'required_carbon_point': instance.requiredCarbonPoint,
      'discount_amount': instance.discountAmount,
    };

CampaignTicketPointDiscount _$CampaignTicketPointDiscountFromJson(
        Map<String, dynamic> json) =>
    CampaignTicketPointDiscount(
      enabled: json['enabled'] as bool? ?? false,
      requiredPoint: (json['required_point'] as num?)?.toInt(),
      discountAmount: (json['discount_amount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CampaignTicketPointDiscountToJson(
        CampaignTicketPointDiscount instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'required_point': instance.requiredPoint,
      'discount_amount': instance.discountAmount,
    };

CampaignTicketPublicView _$CampaignTicketPublicViewFromJson(
        Map<String, dynamic> json) =>
    CampaignTicketPublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      saleStartedDate: DateTime.parse(json['sale_started_date'] as String),
      saleEndedDate: DateTime.parse(json['sale_ended_date'] as String),
      salePrice: (json['sale_price'] as num).toInt(),
      pointDiscount: json['point_discount'] == null
          ? null
          : CampaignTicketPointDiscount.fromJson(
              json['point_discount'] as Map<String, dynamic>),
      carbonPointDiscount: json['carbon_point_discount'] == null
          ? null
          : CampaignTicketCarbonPointDiscount.fromJson(
              json['carbon_point_discount'] as Map<String, dynamic>),
      status: campaignTicketPublicViewStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$CampaignTicketPublicViewToJson(
        CampaignTicketPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'sale_started_date': instance.saleStartedDate.toIso8601String(),
      'sale_ended_date': instance.saleEndedDate.toIso8601String(),
      'sale_price': instance.salePrice,
      'point_discount': instance.pointDiscount?.toJson(),
      'carbon_point_discount': instance.carbonPointDiscount?.toJson(),
      'status': campaignTicketPublicViewStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

CampaignUserRole _$CampaignUserRoleFromJson(Map<String, dynamic> json) =>
    CampaignUserRole(
      roles: campaignUserRoleRolesListFromJson(json['roles'] as List?),
      backOfficeUser: BackOfficeUser.fromJson(
          json['back_office_user'] as Map<String, dynamic>),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      campaign: Campaign.fromJson(json['campaign'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CampaignUserRoleToJson(CampaignUserRole instance) =>
    <String, dynamic>{
      'roles': campaignUserRoleRolesListToJson(instance.roles),
      'back_office_user': instance.backOfficeUser.toJson(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'campaign': instance.campaign.toJson(),
    };

Challenge _$ChallengeFromJson(Map<String, dynamic> json) => Challenge(
      name: json['name'] as Object,
      description: json['description'] as Object,
      slug: json['slug'] as String,
      additionalRewardInfo:
          json['additional_reward_info'] as Map<String, dynamic>,
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      challengeStartedDate:
          DateTime.parse(json['challenge_started_date'] as String),
      challengeEndedDate:
          DateTime.parse(json['challenge_ended_date'] as String),
      status: challengeStatusFromJson(json['status']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      rewardTiers: (json['reward_tiers'] as List<dynamic>?)
              ?.map((e) => RewardTier.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChallengeToJson(Challenge instance) => <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'slug': instance.slug,
      'additional_reward_info': instance.additionalRewardInfo,
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'challenge_started_date': instance.challengeStartedDate.toIso8601String(),
      'challenge_ended_date': instance.challengeEndedDate.toIso8601String(),
      'status': challengeStatusToJson(instance.status),
      'location': instance.location.toJson(),
      'reward_tiers': instance.rewardTiers.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

ChallengePublicView _$ChallengePublicViewFromJson(Map<String, dynamic> json) =>
    ChallengePublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      slug: json['slug'] as String,
      additionalRewardInfo:
          json['additional_reward_info'] as Map<String, dynamic>,
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      challengeStartedDate:
          DateTime.parse(json['challenge_started_date'] as String),
      challengeEndedDate:
          DateTime.parse(json['challenge_ended_date'] as String),
      status: challengePublicViewStatusFromJson(json['status']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      rewardTiers: (json['reward_tiers'] as List<dynamic>?)
              ?.map((e) => RewardTier.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      challengeStatus: json['challenge_status'],
    );

Map<String, dynamic> _$ChallengePublicViewToJson(
        ChallengePublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'slug': instance.slug,
      'additional_reward_info': instance.additionalRewardInfo,
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'challenge_started_date': instance.challengeStartedDate.toIso8601String(),
      'challenge_ended_date': instance.challengeEndedDate.toIso8601String(),
      'status': challengePublicViewStatusToJson(instance.status),
      'location': instance.location.toJson(),
      'reward_tiers': instance.rewardTiers.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'challenge_status': instance.challengeStatus,
    };

ChallengeTeam _$ChallengeTeamFromJson(Map<String, dynamic> json) =>
    ChallengeTeam(
      name: json['name'] as String,
      memberLimit: (json['member_limit'] as num).toInt(),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      challenge: Challenge.fromJson(json['challenge'] as Map<String, dynamic>),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChallengeTeamToJson(ChallengeTeam instance) =>
    <String, dynamic>{
      'name': instance.name,
      'member_limit': instance.memberLimit,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'challenge': instance.challenge.toJson(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

ChallengeTeamMember _$ChallengeTeamMemberFromJson(Map<String, dynamic> json) =>
    ChallengeTeamMember(
      id: json['_id'] as String,
      user: UserPublicView.fromJson(json['user'] as Map<String, dynamic>),
      team: ChallengeTeam.fromJson(json['team'] as Map<String, dynamic>),
      joinedDate: DateTime.parse(json['joined_date'] as String),
      leftDate: json['left_date'],
    );

Map<String, dynamic> _$ChallengeTeamMemberToJson(
        ChallengeTeamMember instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'user': instance.user.toJson(),
      'team': instance.team.toJson(),
      'joined_date': instance.joinedDate.toIso8601String(),
      'left_date': instance.leftDate,
    };

ChallengeTeamProgressPublicView _$ChallengeTeamProgressPublicViewFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeamProgressPublicView(
      team: TeamPublicView.fromJson(json['team'] as Map<String, dynamic>),
      totalSteps: json['total_steps'],
      totalMembers: json['total_members'],
      topMembers: (json['top_members'] as List<dynamic>?)
              ?.map((e) => UserChallengeProgressPublicView.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$ChallengeTeamProgressPublicViewToJson(
        ChallengeTeamProgressPublicView instance) =>
    <String, dynamic>{
      'team': instance.team.toJson(),
      'total_steps': instance.totalSteps,
      'total_members': instance.totalMembers,
      'top_members': instance.topMembers?.map((e) => e.toJson()).toList(),
    };

ChallengeTeamPublicView _$ChallengeTeamPublicViewFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeamPublicView(
      name: json['name'] as String,
      memberLimit: (json['member_limit'] as num).toInt(),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$ChallengeTeamPublicViewToJson(
        ChallengeTeamPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'member_limit': instance.memberLimit,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

ChallengeWithJoinedTeam _$ChallengeWithJoinedTeamFromJson(
        Map<String, dynamic> json) =>
    ChallengeWithJoinedTeam(
      name: json['name'] as Object,
      description: json['description'] as Object,
      slug: json['slug'] as String,
      additionalRewardInfo:
          json['additional_reward_info'] as Map<String, dynamic>,
      registrationStartedDate:
          DateTime.parse(json['registration_started_date'] as String),
      registrationEndedDate:
          DateTime.parse(json['registration_ended_date'] as String),
      challengeStartedDate:
          DateTime.parse(json['challenge_started_date'] as String),
      challengeEndedDate:
          DateTime.parse(json['challenge_ended_date'] as String),
      status: challengeWithJoinedTeamStatusFromJson(json['status']),
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      rewardTiers: (json['reward_tiers'] as List<dynamic>?)
              ?.map((e) => RewardTier.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      challengeStatus: json['challenge_status'],
      joinedTeam: json['joined_team'],
      joinedDate: json['joined_date'],
    );

Map<String, dynamic> _$ChallengeWithJoinedTeamToJson(
        ChallengeWithJoinedTeam instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'slug': instance.slug,
      'additional_reward_info': instance.additionalRewardInfo,
      'registration_started_date':
          instance.registrationStartedDate.toIso8601String(),
      'registration_ended_date':
          instance.registrationEndedDate.toIso8601String(),
      'challenge_started_date': instance.challengeStartedDate.toIso8601String(),
      'challenge_ended_date': instance.challengeEndedDate.toIso8601String(),
      'status': challengeWithJoinedTeamStatusToJson(instance.status),
      'location': instance.location.toJson(),
      'reward_tiers': instance.rewardTiers.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'challenge_status': instance.challengeStatus,
      'joined_team': instance.joinedTeam,
      'joined_date': instance.joinedDate,
    };

ChangeBackOfficeUserPassword _$ChangeBackOfficeUserPasswordFromJson(
        Map<String, dynamic> json) =>
    ChangeBackOfficeUserPassword(
      currentPassword: json['current_password'] as String,
      newPassword: json['new_password'] as String,
    );

Map<String, dynamic> _$ChangeBackOfficeUserPasswordToJson(
        ChangeBackOfficeUserPassword instance) =>
    <String, dynamic>{
      'current_password': instance.currentPassword,
      'new_password': instance.newPassword,
    };

ChangeUserPassword _$ChangeUserPasswordFromJson(Map<String, dynamic> json) =>
    ChangeUserPassword(
      currentPassword: json['current_password'] as String,
      newPassword: json['new_password'] as String,
      confirmNewPassword: json['confirm_new_password'] as String,
    );

Map<String, dynamic> _$ChangeUserPasswordToJson(ChangeUserPassword instance) =>
    <String, dynamic>{
      'current_password': instance.currentPassword,
      'new_password': instance.newPassword,
      'confirm_new_password': instance.confirmNewPassword,
    };

ClaimedCampaignReward _$ClaimedCampaignRewardFromJson(
        Map<String, dynamic> json) =>
    ClaimedCampaignReward(
      gashaponMachine: GashaponMachinePublicView.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      totalRolls: (json['total_rolls'] as num).toInt(),
      remainingRolls: (json['remaining_rolls'] as num).toInt(),
      claimedDate: DateTime.parse(json['claimed_date'] as String),
    );

Map<String, dynamic> _$ClaimedCampaignRewardToJson(
        ClaimedCampaignReward instance) =>
    <String, dynamic>{
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'total_rolls': instance.totalRolls,
      'remaining_rolls': instance.remainingRolls,
      'claimed_date': instance.claimedDate.toIso8601String(),
    };

ClaimedCampaignReward _$ClaimedCampaignRewardFromJson(
        Map<String, dynamic> json) =>
    ClaimedCampaignReward(
      gashaponMachine: GashaponMachinePublicView.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      totalRolls: (json['total_rolls'] as num).toInt(),
      remainingRolls: (json['remaining_rolls'] as num).toInt(),
      claimedDate: DateTime.parse(json['claimed_date'] as String),
    );

Map<String, dynamic> _$ClaimedCampaignRewardToJson(
        ClaimedCampaignReward instance) =>
    <String, dynamic>{
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'total_rolls': instance.totalRolls,
      'remaining_rolls': instance.remainingRolls,
      'claimed_date': instance.claimedDate.toIso8601String(),
    };

CreateBackOfficeUserInfo _$CreateBackOfficeUserInfoFromJson(
        Map<String, dynamic> json) =>
    CreateBackOfficeUserInfo(
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'],
      countryCode: json['country_code'],
      roles: createBackOfficeUserInfoRolesListFromJson(json['roles'] as List?),
      username: json['username'] as String,
    );

Map<String, dynamic> _$CreateBackOfficeUserInfoToJson(
        CreateBackOfficeUserInfo instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'roles': createBackOfficeUserInfoRolesListToJson(instance.roles),
      'username': instance.username,
    };

CreateGashaponReward _$CreateGashaponRewardFromJson(
        Map<String, dynamic> json) =>
    CreateGashaponReward(
      gashaponItem: json['gashapon_item'] as String,
      amount: (json['amount'] as num).toInt(),
      stockAmount: (json['stock_amount'] as num).toInt(),
    );

Map<String, dynamic> _$CreateGashaponRewardToJson(
        CreateGashaponReward instance) =>
    <String, dynamic>{
      'gashapon_item': instance.gashaponItem,
      'amount': instance.amount,
      'stock_amount': instance.stockAmount,
    };

CreateOrUpdateCampaignMission _$CreateOrUpdateCampaignMissionFromJson(
        Map<String, dynamic> json) =>
    CreateOrUpdateCampaignMission(
      name: json['name'] as Object,
      description: json['description'] as Object,
      missionType: createOrUpdateCampaignMissionMissionTypeFromJson(
          json['mission_type']),
      isRequired: json['is_required'] as bool? ?? false,
      qrLocation: json['qr_location'],
      status: createOrUpdateCampaignMissionStatusFromJson(json['status']),
    );

Map<String, dynamic> _$CreateOrUpdateCampaignMissionToJson(
        CreateOrUpdateCampaignMission instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'mission_type':
          createOrUpdateCampaignMissionMissionTypeToJson(instance.missionType),
      'is_required': instance.isRequired,
      'qr_location': instance.qrLocation,
      'status': createOrUpdateCampaignMissionStatusToJson(instance.status),
    };

CreateOrUpdateCampaignTicket _$CreateOrUpdateCampaignTicketFromJson(
        Map<String, dynamic> json) =>
    CreateOrUpdateCampaignTicket(
      name: json['name'] as Object,
      description: json['description'] as Object,
      saleStartedDate: DateTime.parse(json['sale_started_date'] as String),
      saleEndedDate: DateTime.parse(json['sale_ended_date'] as String),
      salePrice: (json['sale_price'] as num).toInt(),
      pointDiscount: json['point_discount'] == null
          ? null
          : CampaignTicketPointDiscount.fromJson(
              json['point_discount'] as Map<String, dynamic>),
      carbonPointDiscount: json['carbon_point_discount'] == null
          ? null
          : CampaignTicketCarbonPointDiscount.fromJson(
              json['carbon_point_discount'] as Map<String, dynamic>),
      status: createOrUpdateCampaignTicketStatusFromJson(json['status']),
    );

Map<String, dynamic> _$CreateOrUpdateCampaignTicketToJson(
        CreateOrUpdateCampaignTicket instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'sale_started_date': instance.saleStartedDate.toIso8601String(),
      'sale_ended_date': instance.saleEndedDate.toIso8601String(),
      'sale_price': instance.salePrice,
      'point_discount': instance.pointDiscount?.toJson(),
      'carbon_point_discount': instance.carbonPointDiscount?.toJson(),
      'status': createOrUpdateCampaignTicketStatusToJson(instance.status),
    };

CreateOrUpdateCampaignUserRole _$CreateOrUpdateCampaignUserRoleFromJson(
        Map<String, dynamic> json) =>
    CreateOrUpdateCampaignUserRole(
      roles: createOrUpdateCampaignUserRoleRolesListFromJson(
          json['roles'] as List?),
      backOfficeUser: json['back_office_user'] as String,
    );

Map<String, dynamic> _$CreateOrUpdateCampaignUserRoleToJson(
        CreateOrUpdateCampaignUserRole instance) =>
    <String, dynamic>{
      'roles': createOrUpdateCampaignUserRoleRolesListToJson(instance.roles),
      'back_office_user': instance.backOfficeUser,
    };

CreateOrUpdateHighlight _$CreateOrUpdateHighlightFromJson(
        Map<String, dynamic> json) =>
    CreateOrUpdateHighlight(
      name: json['name'] as String,
      link: json['link'] as String,
      highlightType:
          createOrUpdateHighlightHighlightTypeFromJson(json['highlight_type']),
      highlightType:
          createOrUpdateHighlightHighlightTypeFromJson(json['highlight_type']),
      status: createOrUpdateHighlightStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      challenge: json['challenge'],
      campaign: json['campaign'],
      challenge: json['challenge'],
      campaign: json['campaign'],
    );

Map<String, dynamic> _$CreateOrUpdateHighlightToJson(
        CreateOrUpdateHighlight instance) =>
    <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'highlight_type':
          createOrUpdateHighlightHighlightTypeToJson(instance.highlightType),
      'highlight_type':
          createOrUpdateHighlightHighlightTypeToJson(instance.highlightType),
      'status': createOrUpdateHighlightStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'challenge': instance.challenge,
      'campaign': instance.campaign,
      'campaign': instance.campaign,
    };

CreateOrUpdateTag _$CreateOrUpdateTagFromJson(Map<String, dynamic> json) =>
    CreateOrUpdateTag(
      name: json['name'] as String,
      tagType: createOrUpdateTagTagTypeFromJson(json['tag_type']),
      status: createOrUpdateTagStatusFromJson(json['status']),
    );

Map<String, dynamic> _$CreateOrUpdateTagToJson(CreateOrUpdateTag instance) =>
    <String, dynamic>{
      'name': instance.name,
      'tag_type': createOrUpdateTagTagTypeToJson(instance.tagType),
      'status': createOrUpdateTagStatusToJson(instance.status),
    };

CreateOrUpdateTermAndCondition _$CreateOrUpdateTermAndConditionFromJson(
        Map<String, dynamic> json) =>
    CreateOrUpdateTermAndCondition(
      content: json['content'] as String,
    );

Map<String, dynamic> _$CreateOrUpdateTermAndConditionToJson(
        CreateOrUpdateTermAndCondition instance) =>
    <String, dynamic>{
      'content': instance.content,
    };

CreatePopup _$CreatePopupFromJson(Map<String, dynamic> json) => CreatePopup(
      name: json['name'] as String,
      link: json['link'] as String,
      status: createPopupStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
    );

Map<String, dynamic> _$CreatePopupToJson(CreatePopup instance) =>
    <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'status': createPopupStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
    };

CreatePurchaseResponse _$CreatePurchaseResponseFromJson(
        Map<String, dynamic> json) =>
    CreatePurchaseResponse(
      userCampaignTicketId: json['user_campaign_ticket_id'] as String,
      paymentTransactionId: json['payment_transaction_id'] as String,
      status: createPurchaseResponseStatusFromJson(json['status']),
      amount: (json['amount'] as num).toInt(),
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$CreatePurchaseResponseToJson(
        CreatePurchaseResponse instance) =>
    <String, dynamic>{
      'user_campaign_ticket_id': instance.userCampaignTicketId,
      'payment_transaction_id': instance.paymentTransactionId,
      'status': createPurchaseResponseStatusToJson(instance.status),
      'amount': instance.amount,
      'currency': instance.currency,
    };

CreateShopUserRole _$CreateShopUserRoleFromJson(Map<String, dynamic> json) =>
    CreateShopUserRole(
      role: createShopUserRoleRoleFromJson(json['role']),
      backOfficeUser: json['back_office_user'] as String,
    );

Map<String, dynamic> _$CreateShopUserRoleToJson(CreateShopUserRole instance) =>
    <String, dynamic>{
      'role': createShopUserRoleRoleToJson(instance.role),
      'back_office_user': instance.backOfficeUser,
    };

CreateStepMission _$CreateStepMissionFromJson(Map<String, dynamic> json) =>
    CreateStepMission(
      type: json['type'] as String,
      targetSteps: (json['target_steps'] as num).toInt(),
      rewardPoint: (json['reward_point'] as num).toInt(),
      startedDate: json['started_date'],
      endedDate: json['ended_date'],
    );

Map<String, dynamic> _$CreateStepMissionToJson(CreateStepMission instance) =>
    <String, dynamic>{
      'type': instance.type,
      'target_steps': instance.targetSteps,
      'reward_point': instance.rewardPoint,
      'started_date': instance.startedDate,
      'ended_date': instance.endedDate,
    };

CreateStepTransaction _$CreateStepTransactionFromJson(
        Map<String, dynamic> json) =>
    CreateStepTransaction(
      steps: (json['steps'] as num).toInt(),
      speed: (json['speed'] as num).toDouble(),
      sourceId: json['source_id'] as String,
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
    );

Map<String, dynamic> _$CreateStepTransactionToJson(
        CreateStepTransaction instance) =>
    <String, dynamic>{
      'steps': instance.steps,
      'speed': instance.speed,
      'source_id': instance.sourceId,
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
    };

CreateStripePaymentIntentResponse _$CreateStripePaymentIntentResponseFromJson(
        Map<String, dynamic> json) =>
    CreateStripePaymentIntentResponse(
      publishableKey: json['publishable_key'] as String,
      customerId: json['customer_id'] as String,
      ephemeralKeySecret: json['ephemeral_key_secret'] as String,
      paymentIntentId: json['payment_intent_id'] as String,
      clientSecret: json['client_secret'] as String,
    );

Map<String, dynamic> _$CreateStripePaymentIntentResponseToJson(
        CreateStripePaymentIntentResponse instance) =>
    <String, dynamic>{
      'publishable_key': instance.publishableKey,
      'customer_id': instance.customerId,
      'ephemeral_key_secret': instance.ephemeralKeySecret,
      'payment_intent_id': instance.paymentIntentId,
      'client_secret': instance.clientSecret,
    };

CustomizedPageBackOfficeUser _$CustomizedPageBackOfficeUserFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageBackOfficeUser(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => BackOfficeUser.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageBackOfficeUserToJson(
        CustomizedPageBackOfficeUser instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageBanner _$CustomizedPageBannerFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageBanner(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Banner.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageBannerToJson(
        CustomizedPageBanner instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageCampaign _$CustomizedPageCampaignFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageCampaign(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Campaign.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageCampaignToJson(
        CustomizedPageCampaign instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageChallengeTeamMember _$CustomizedPageChallengeTeamMemberFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageChallengeTeamMember(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  ChallengeTeamMember.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageChallengeTeamMemberToJson(
        CustomizedPageChallengeTeamMember instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageChallenge _$CustomizedPageChallengeFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageChallenge(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Challenge.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageChallengeToJson(
        CustomizedPageChallenge instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageDailyStepTransaction _$CustomizedPageDailyStepTransactionFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageDailyStepTransaction(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) =>
                  DailyStepTransaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageDailyStepTransactionToJson(
        CustomizedPageDailyStepTransaction instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageGashaponItem _$CustomizedPageGashaponItemFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageGashaponItem(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => GashaponItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageGashaponItemToJson(
        CustomizedPageGashaponItem instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageGashaponMachine _$CustomizedPageGashaponMachineFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageGashaponMachine(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => GashaponMachine.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageGashaponMachineToJson(
        CustomizedPageGashaponMachine instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageHighlight _$CustomizedPageHighlightFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageHighlight(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Highlight.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageHighlightToJson(
        CustomizedPageHighlight instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageIntroduction _$CustomizedPageIntroductionFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageIntroduction(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Introduction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageIntroductionToJson(
        CustomizedPageIntroduction instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageQrLocation _$CustomizedPageQrLocationFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageQrLocation(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => QrLocation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageQrLocationToJson(
        CustomizedPageQrLocation instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageShopItem _$CustomizedPageShopItemFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageShopItem(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => ShopItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageShopItemToJson(
        CustomizedPageShopItem instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageShop _$CustomizedPageShopFromJson(Map<String, dynamic> json) =>
    CustomizedPageShop(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Shop.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageShopToJson(CustomizedPageShop instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageStepTransaction _$CustomizedPageStepTransactionFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageStepTransaction(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => StepTransaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageStepTransactionToJson(
        CustomizedPageStepTransaction instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageTag _$CustomizedPageTagFromJson(Map<String, dynamic> json) =>
    CustomizedPageTag(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => Tag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageTagToJson(CustomizedPageTag instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageUserGashaponRewardPublicView
    _$CustomizedPageUserGashaponRewardPublicViewFromJson(
            Map<String, dynamic> json) =>
        CustomizedPageUserGashaponRewardPublicView(
          items: (json['items'] as List<dynamic>?)
                  ?.map((e) => UserGashaponRewardPublicView.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              [],
          total: json['total'],
          page: json['page'],
          size: json['size'],
          pages: json['pages'],
        );

Map<String, dynamic> _$CustomizedPageUserGashaponRewardPublicViewToJson(
        CustomizedPageUserGashaponRewardPublicView instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageUserGashaponReward _$CustomizedPageUserGashaponRewardFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageUserGashaponReward(
      items: (json['items'] as List<dynamic>?)
              ?.map(
                  (e) => UserGashaponReward.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageUserGashaponRewardToJson(
        CustomizedPageUserGashaponReward instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageUserShopItemPublicView
    _$CustomizedPageUserShopItemPublicViewFromJson(Map<String, dynamic> json) =>
        CustomizedPageUserShopItemPublicView(
          items: (json['items'] as List<dynamic>?)
                  ?.map((e) => UserShopItemPublicView.fromJson(
                      e as Map<String, dynamic>))
                  .toList() ??
              [],
          total: json['total'],
          page: json['page'],
          size: json['size'],
          pages: json['pages'],
        );

Map<String, dynamic> _$CustomizedPageUserShopItemPublicViewToJson(
        CustomizedPageUserShopItemPublicView instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageUserShopItem _$CustomizedPageUserShopItemFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageUserShopItem(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => UserShopItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageUserShopItemToJson(
        CustomizedPageUserShopItem instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageUser _$CustomizedPageUserFromJson(Map<String, dynamic> json) =>
    CustomizedPageUser(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => User.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageUserToJson(CustomizedPageUser instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

CustomizedPageWalletTransaction _$CustomizedPageWalletTransactionFromJson(
        Map<String, dynamic> json) =>
    CustomizedPageWalletTransaction(
      items: (json['items'] as List<dynamic>?)
              ?.map(
                  (e) => WalletTransaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'],
      page: json['page'],
      size: json['size'],
      pages: json['pages'],
    );

Map<String, dynamic> _$CustomizedPageWalletTransactionToJson(
        CustomizedPageWalletTransaction instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
      'page': instance.page,
      'size': instance.size,
      'pages': instance.pages,
    };

DailyStepTransaction _$DailyStepTransactionFromJson(
        Map<String, dynamic> json) =>
    DailyStepTransaction(
      date: DateTime.parse(json['date'] as String),
      steps: (json['steps'] as num).toInt(),
      caloriesBurned: (json['calories_burned'] as num).toDouble(),
      carbonFootprint: (json['carbon_footprint'] as num).toDouble(),
      distanceMeters: (json['distance_meters'] as num).toDouble(),
      transactionCount: (json['transaction_count'] as num).toInt(),
    );

Map<String, dynamic> _$DailyStepTransactionToJson(
        DailyStepTransaction instance) =>
    <String, dynamic>{
      'date': _dateToJson(instance.date),
      'steps': instance.steps,
      'calories_burned': instance.caloriesBurned,
      'carbon_footprint': instance.carbonFootprint,
      'distance_meters': instance.distanceMeters,
      'transaction_count': instance.transactionCount,
    };

DeleteAccount _$DeleteAccountFromJson(Map<String, dynamic> json) =>
    DeleteAccount(
      password: json['password'] as String,
    );

Map<String, dynamic> _$DeleteAccountToJson(DeleteAccount instance) =>
    <String, dynamic>{
      'password': instance.password,
    };

EditShippingInfo _$EditShippingInfoFromJson(Map<String, dynamic> json) =>
    EditShippingInfo(
      status: editShippingInfoStatusFromJson(json['status']),
      shippedDate: DateTime.parse(json['shipped_date'] as String),
      provider: json['provider'] as String,
      trackingNumber: json['tracking_number'] as String,
    );

Map<String, dynamic> _$EditShippingInfoToJson(EditShippingInfo instance) =>
    <String, dynamic>{
      'status': editShippingInfoStatusToJson(instance.status),
      'shipped_date': instance.shippedDate.toIso8601String(),
      'provider': instance.provider,
      'tracking_number': instance.trackingNumber,
    };

GashaponItem _$GashaponItemFromJson(Map<String, dynamic> json) => GashaponItem(
      name: json['name'] as Object,
      description: json['description'] as Object,
      itemType: gashaponItemItemTypeFromJson(json['item_type']),
      itemFormat: gashaponItemItemFormatFromJson(json['item_format']),
      deliveryMethod:
          gashaponItemDeliveryMethodFromJson(json['delivery_method']),
      redeemInfo: json['redeem_info'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponItemToJson(GashaponItem instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'item_type': gashaponItemItemTypeToJson(instance.itemType),
      'item_format': gashaponItemItemFormatToJson(instance.itemFormat),
      'delivery_method':
          gashaponItemDeliveryMethodToJson(instance.deliveryMethod),
      'redeem_info': instance.redeemInfo,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

GashaponItemPublicView _$GashaponItemPublicViewFromJson(
        Map<String, dynamic> json) =>
    GashaponItemPublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      itemType: gashaponItemPublicViewItemTypeFromJson(json['item_type']),
      itemFormat: gashaponItemPublicViewItemFormatFromJson(json['item_format']),
      deliveryMethod:
          gashaponItemPublicViewDeliveryMethodFromJson(json['delivery_method']),
      redeemInfo: json['redeem_info'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$GashaponItemPublicViewToJson(
        GashaponItemPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'item_type': gashaponItemPublicViewItemTypeToJson(instance.itemType),
      'item_format':
          gashaponItemPublicViewItemFormatToJson(instance.itemFormat),
      'delivery_method':
          gashaponItemPublicViewDeliveryMethodToJson(instance.deliveryMethod),
      'redeem_info': instance.redeemInfo,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

GashaponMachine _$GashaponMachineFromJson(Map<String, dynamic> json) =>
    GashaponMachine(
      name: json['name'] as Object,
      description: json['description'] as Object,
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      status: gashaponMachineStatusFromJson(json['status']),
      gashaponItem: json['gashapon_item'],
      challenge: json['challenge'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponMachineToJson(GashaponMachine instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
      'purchase_limit': instance.purchaseLimit,
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'status': gashaponMachineStatusToJson(instance.status),
      'gashapon_item': instance.gashaponItem,
      'challenge': instance.challenge,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

GashaponMachinePublicView _$GashaponMachinePublicViewFromJson(
        Map<String, dynamic> json) =>
    GashaponMachinePublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      status: gashaponMachinePublicViewStatusFromJson(json['status']),
      gashaponItem: json['gashapon_item'],
      challenge: json['challenge'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      remainingRolls: json['remaining_rolls'],
      remainingRolls: json['remaining_rolls'],
    );

Map<String, dynamic> _$GashaponMachinePublicViewToJson(
        GashaponMachinePublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
      'purchase_limit': instance.purchaseLimit,
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'status': gashaponMachinePublicViewStatusToJson(instance.status),
      'gashapon_item': instance.gashaponItem,
      'challenge': instance.challenge,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'remaining_rolls': instance.remainingRolls,
      'remaining_rolls': instance.remainingRolls,
    };

GashaponReward _$GashaponRewardFromJson(Map<String, dynamic> json) =>
    GashaponReward(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      amount: (json['amount'] as num).toInt(),
      stockAmount: (json['stock_amount'] as num).toInt(),
      gashaponItem:
          GashaponItem.fromJson(json['gashapon_item'] as Map<String, dynamic>),
      gashaponMachine: GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponRewardToJson(GashaponReward instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'amount': instance.amount,
      'stock_amount': instance.stockAmount,
      'gashapon_item': instance.gashaponItem.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
    };

GashaponRewardPublicView _$GashaponRewardPublicViewFromJson(
        Map<String, dynamic> json) =>
    GashaponRewardPublicView(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      gashaponItem: GashaponItemPublicView.fromJson(
          json['gashapon_item'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponRewardPublicViewToJson(
        GashaponRewardPublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'gashapon_item': instance.gashaponItem.toJson(),
    };

GashaponRewardWithChancePercentage _$GashaponRewardWithChancePercentageFromJson(
        Map<String, dynamic> json) =>
    GashaponRewardWithChancePercentage(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      amount: (json['amount'] as num).toInt(),
      stockAmount: (json['stock_amount'] as num).toInt(),
      gashaponItem:
          GashaponItem.fromJson(json['gashapon_item'] as Map<String, dynamic>),
      gashaponMachine: GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      chancePercentage: (json['chance_percentage'] as num).toDouble(),
    );

Map<String, dynamic> _$GashaponRewardWithChancePercentageToJson(
        GashaponRewardWithChancePercentage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'amount': instance.amount,
      'stock_amount': instance.stockAmount,
      'gashapon_item': instance.gashaponItem.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'chance_percentage': instance.chancePercentage,
    };

GashaponRewardWithChancePercentagePublicView
    _$GashaponRewardWithChancePercentagePublicViewFromJson(
            Map<String, dynamic> json) =>
        GashaponRewardWithChancePercentagePublicView(
          id: json['id'] as String,
          createdDate: DateTime.parse(json['created_date'] as String),
          updatedDate: DateTime.parse(json['updated_date'] as String),
          gashaponItem: GashaponItemPublicView.fromJson(
              json['gashapon_item'] as Map<String, dynamic>),
          chancePercentage: (json['chance_percentage'] as num).toDouble(),
        );

Map<String, dynamic> _$GashaponRewardWithChancePercentagePublicViewToJson(
        GashaponRewardWithChancePercentagePublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'gashapon_item': instance.gashaponItem.toJson(),
      'chance_percentage': instance.chancePercentage,
    };

GoogleBrowserSignIn _$GoogleBrowserSignInFromJson(Map<String, dynamic> json) =>
    GoogleBrowserSignIn(
      code: json['code'] as String,
    );

Map<String, dynamic> _$GoogleBrowserSignInToJson(
        GoogleBrowserSignIn instance) =>
    <String, dynamic>{
      'code': instance.code,
    };

GoogleMobileSignIn _$GoogleMobileSignInFromJson(Map<String, dynamic> json) =>
    GoogleMobileSignIn(
      idToken: json['id_token'] as String,
    );

Map<String, dynamic> _$GoogleMobileSignInToJson(GoogleMobileSignIn instance) =>
    <String, dynamic>{
      'id_token': instance.idToken,
    };

HTTPValidationError _$HTTPValidationErrorFromJson(Map<String, dynamic> json) =>
    HTTPValidationError(
      detail: (json['detail'] as List<dynamic>?)
              ?.map((e) => ValidationError.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$HTTPValidationErrorToJson(
        HTTPValidationError instance) =>
    <String, dynamic>{
      'detail': instance.detail?.map((e) => e.toJson()).toList(),
    };

Highlight _$HighlightFromJson(Map<String, dynamic> json) => Highlight(
      name: json['name'] as String,
      link: json['link'] as String,
      highlightType: highlightHighlightTypeFromJson(json['highlight_type']),
      highlightType: highlightHighlightTypeFromJson(json['highlight_type']),
      status: highlightStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      challenge: json['challenge'],
      campaign: json['campaign'],
      campaign: json['campaign'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$HighlightToJson(Highlight instance) => <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'highlight_type': highlightHighlightTypeToJson(instance.highlightType),
      'highlight_type': highlightHighlightTypeToJson(instance.highlightType),
      'status': highlightStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'challenge': instance.challenge,
      'campaign': instance.campaign,
      'campaign': instance.campaign,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

HighlightPublicView _$HighlightPublicViewFromJson(Map<String, dynamic> json) =>
    HighlightPublicView(
      name: json['name'] as String,
      link: json['link'] as String,
      highlightType:
          highlightPublicViewHighlightTypeFromJson(json['highlight_type']),
      highlightType:
          highlightPublicViewHighlightTypeFromJson(json['highlight_type']),
      status: highlightPublicViewStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      challenge: json['challenge'],
      campaign: json['campaign'],
      campaign: json['campaign'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$HighlightPublicViewToJson(
        HighlightPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'highlight_type':
          highlightPublicViewHighlightTypeToJson(instance.highlightType),
      'highlight_type':
          highlightPublicViewHighlightTypeToJson(instance.highlightType),
      'status': highlightPublicViewStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'challenge': instance.challenge,
      'campaign': instance.campaign,
      'campaign': instance.campaign,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

Introduction _$IntroductionFromJson(Map<String, dynamic> json) => Introduction(
      name: json['name'] as String,
      mediaType: introductionMediaTypeFromJson(json['media_type']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      status: introductionStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$IntroductionToJson(Introduction instance) =>
    <String, dynamic>{
      'name': instance.name,
      'media_type': introductionMediaTypeToJson(instance.mediaType),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'status': introductionStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

LineSignIn _$LineSignInFromJson(Map<String, dynamic> json) => LineSignIn(
      code: json['code'] as String,
    );

Map<String, dynamic> _$LineSignInToJson(LineSignIn instance) =>
    <String, dynamic>{
      'code': instance.code,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      latitude: json['latitude'],
      longitude: json['longitude'],
      address: json['address'],
      radius: json['radius'],
      locationUrl: json['location_url'],
      provinces: json['provinces'],
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'radius': instance.radius,
      'location_url': instance.locationUrl,
      'provinces': instance.provinces,
    };

Popup _$PopupFromJson(Map<String, dynamic> json) => Popup(
      name: json['name'] as String,
      link: json['link'] as String,
      status: popupStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PopupToJson(Popup instance) => <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'status': popupStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

PurchaseStatusResponse _$PurchaseStatusResponseFromJson(
        Map<String, dynamic> json) =>
    PurchaseStatusResponse(
      ticketStatus:
          purchaseStatusResponseTicketStatusFromJson(json['ticket_status']),
      paymentStatus:
          purchaseStatusResponsePaymentStatusFromJson(json['payment_status']),
    );

Map<String, dynamic> _$PurchaseStatusResponseToJson(
        PurchaseStatusResponse instance) =>
    <String, dynamic>{
      'ticket_status':
          purchaseStatusResponseTicketStatusToJson(instance.ticketStatus),
      'payment_status':
          purchaseStatusResponsePaymentStatusToJson(instance.paymentStatus),
    };

QrLocation _$QrLocationFromJson(Map<String, dynamic> json) => QrLocation(
      name: json['name'] as Object,
      description: json['description'] as Object,
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      shops: (json['shops'] as List<dynamic>?)
              ?.map((e) => ShopPublicView.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$QrLocationToJson(QrLocation instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'location': instance.location.toJson(),
      'shops': instance.shops.map((e) => e.toJson()).toList(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

RecipientInfo _$RecipientInfoFromJson(Map<String, dynamic> json) =>
    RecipientInfo(
      name: json['name'] as String,
      phone: json['phone'] as String,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecipientInfoToJson(RecipientInfo instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'address': instance.address.toJson(),
    };

RedeemInfo _$RedeemInfoFromJson(Map<String, dynamic> json) => RedeemInfo(
      method: redeemInfoMethodFromJson(json['method']),
      location: json['location'],
    );

Map<String, dynamic> _$RedeemInfoToJson(RedeemInfo instance) =>
    <String, dynamic>{
      'method': redeemInfoMethodToJson(instance.method),
      'location': instance.location,
    };

RedeemWithCode _$RedeemWithCodeFromJson(Map<String, dynamic> json) =>
    RedeemWithCode(
      code: json['code'] as String,
    );

Map<String, dynamic> _$RedeemWithCodeToJson(RedeemWithCode instance) =>
    <String, dynamic>{
      'code': instance.code,
    };

RedeemWithScan _$RedeemWithScanFromJson(Map<String, dynamic> json) =>
    RedeemWithScan(
      type: redeemWithScanTypeFromJson(json['type']),
      id: json['id'] as String,
      token: json['token'] as String,
      referenceId: json['reference_id'],
    );

Map<String, dynamic> _$RedeemWithScanToJson(RedeemWithScan instance) =>
    <String, dynamic>{
      'type': redeemWithScanTypeToJson(instance.type),
      'id': instance.id,
      'token': instance.token,
      'reference_id': instance.referenceId,
    };

RefreshToken _$RefreshTokenFromJson(Map<String, dynamic> json) => RefreshToken(
      grantType: json['grant_type'] as String,
      refreshToken: json['refresh_token'] as String,
    );

Map<String, dynamic> _$RefreshTokenToJson(RefreshToken instance) =>
    <String, dynamic>{
      'grant_type': instance.grantType,
      'refresh_token': instance.refreshToken,
    };

RequestForgotPasswordEmail _$RequestForgotPasswordEmailFromJson(
        Map<String, dynamic> json) =>
    RequestForgotPasswordEmail(
      email: json['email'] as String,
    );

Map<String, dynamic> _$RequestForgotPasswordEmailToJson(
        RequestForgotPasswordEmail instance) =>
    <String, dynamic>{
      'email': instance.email,
    };

RequestOTP _$RequestOTPFromJson(Map<String, dynamic> json) => RequestOTP(
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
    );

Map<String, dynamic> _$RequestOTPToJson(RequestOTP instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'country_code': instance.countryCode,
    };

RequestOTPResponse _$RequestOTPResponseFromJson(Map<String, dynamic> json) =>
    RequestOTPResponse(
      requestId: json['request_id'] as String,
      timeRemaining: (json['time_remaining'] as num).toInt(),
    );

Map<String, dynamic> _$RequestOTPResponseToJson(RequestOTPResponse instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'time_remaining': instance.timeRemaining,
    };

ResetBackOfficeUserPassword _$ResetBackOfficeUserPasswordFromJson(
        Map<String, dynamic> json) =>
    ResetBackOfficeUserPassword(
      newPassword: json['new_password'] as String,
    );

Map<String, dynamic> _$ResetBackOfficeUserPasswordToJson(
        ResetBackOfficeUserPassword instance) =>
    <String, dynamic>{
      'new_password': instance.newPassword,
    };

ResetPassword _$ResetPasswordFromJson(Map<String, dynamic> json) =>
    ResetPassword(
      token: json['token'] as String,
      newPassword: json['new_password'] as String,
    );

Map<String, dynamic> _$ResetPasswordToJson(ResetPassword instance) =>
    <String, dynamic>{
      'token': instance.token,
      'new_password': instance.newPassword,
    };

RewardTier _$RewardTierFromJson(Map<String, dynamic> json) => RewardTier(
      rankFromPercent: (json['rank_from_percent'] as num).toDouble(),
      rankToPercent: (json['rank_to_percent'] as num).toDouble(),
      rollAmount: (json['roll_amount'] as num).toInt(),
    );

Map<String, dynamic> _$RewardTierToJson(RewardTier instance) =>
    <String, dynamic>{
      'rank_from_percent': instance.rankFromPercent,
      'rank_to_percent': instance.rankToPercent,
      'roll_amount': instance.rollAmount,
    };

ScanQrCampaignMissionBody _$ScanQrCampaignMissionBodyFromJson(
        Map<String, dynamic> json) =>
    ScanQrCampaignMissionBody(
      qrLocationId: json['qr_location_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$ScanQrCampaignMissionBodyToJson(
        ScanQrCampaignMissionBody instance) =>
    <String, dynamic>{
      'qr_location_id': instance.qrLocationId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

ScanQrCampaignMissionBody _$ScanQrCampaignMissionBodyFromJson(
        Map<String, dynamic> json) =>
    ScanQrCampaignMissionBody(
      qrLocationId: json['qr_location_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$ScanQrCampaignMissionBodyToJson(
        ScanQrCampaignMissionBody instance) =>
    <String, dynamic>{
      'qr_location_id': instance.qrLocationId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

ShippingInfo _$ShippingInfoFromJson(Map<String, dynamic> json) => ShippingInfo(
      orderId: json['order_id'] as String,
      recipientInfo: RecipientInfo.fromJson(
          json['recipient_info'] as Map<String, dynamic>),
      status: shippingInfoStatusFromJson(json['status']),
      shippedDate: json['shipped_date'],
      provider: json['provider'],
      trackingNumber: json['tracking_number'],
      updatedDate: DateTime.parse(json['updated_date'] as String),
      updatedBy: json['updated_by'],
    );

Map<String, dynamic> _$ShippingInfoToJson(ShippingInfo instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'recipient_info': instance.recipientInfo.toJson(),
      'status': shippingInfoStatusToJson(instance.status),
      'shipped_date': instance.shippedDate,
      'provider': instance.provider,
      'tracking_number': instance.trackingNumber,
      'updated_date': instance.updatedDate.toIso8601String(),
      'updated_by': instance.updatedBy,
    };

Shop _$ShopFromJson(Map<String, dynamic> json) => Shop(
      name: json['name'] as Object,
      description: json['description'] as Object,
      categories: shopCategoriesListFromJson(json['categories'] as List?),
      status: shopStatusFromJson(json['status']),
      socialMedias: (json['social_medias'] as List<dynamic>?)
              ?.map((e) => SocialMedia.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      location: json['location'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopToJson(Shop instance) => <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categories': shopCategoriesListToJson(instance.categories),
      'status': shopStatusToJson(instance.status),
      'social_medias': instance.socialMedias.map((e) => e.toJson()).toList(),
      'location': instance.location,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

ShopItem _$ShopItemFromJson(Map<String, dynamic> json) => ShopItem(
      name: json['name'] as Object,
      description: json['description'] as Object,
      stockAmount: (json['stock_amount'] as num).toInt(),
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      deliveryMethod: json['delivery_method'] as String,
      redeemInfo: json['redeem_info'],
      status: shopItemStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      shop: Shop.fromJson(json['shop'] as Map<String, dynamic>),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopItemToJson(ShopItem instance) => <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'stock_amount': instance.stockAmount,
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
      'purchase_limit': instance.purchaseLimit,
      'delivery_method': instance.deliveryMethod,
      'redeem_info': instance.redeemInfo,
      'status': shopItemStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'shop': instance.shop.toJson(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

ShopItemListItem _$ShopItemListItemFromJson(Map<String, dynamic> json) =>
    ShopItemListItem(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      name: json['name'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$ShopItemListItemToJson(ShopItemListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'name': instance.name,
    };

ShopItemPublicView _$ShopItemPublicViewFromJson(Map<String, dynamic> json) =>
    ShopItemPublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      stockAmount: (json['stock_amount'] as num).toInt(),
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      deliveryMethod: json['delivery_method'] as String,
      redeemInfo: json['redeem_info'],
      status: shopItemPublicViewStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$ShopItemPublicViewToJson(ShopItemPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'stock_amount': instance.stockAmount,
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
      'purchase_limit': instance.purchaseLimit,
      'delivery_method': instance.deliveryMethod,
      'redeem_info': instance.redeemInfo,
      'status': shopItemPublicViewStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

ShopItemSnapshot _$ShopItemSnapshotFromJson(Map<String, dynamic> json) =>
    ShopItemSnapshot(
      name: json['name'] as Map<String, dynamic>,
      description: json['description'] as Map<String, dynamic>,
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
    );

Map<String, dynamic> _$ShopItemSnapshotToJson(ShopItemSnapshot instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
    };

ShopPublicView _$ShopPublicViewFromJson(Map<String, dynamic> json) =>
    ShopPublicView(
      name: json['name'] as Object,
      description: json['description'] as Object,
      categories:
          shopPublicViewCategoriesListFromJson(json['categories'] as List?),
      status: shopPublicViewStatusFromJson(json['status']),
      socialMedias: (json['social_medias'] as List<dynamic>?)
              ?.map((e) => SocialMedia.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      location: json['location'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      hasShopItemCatalog: json['has_shop_item_catalog'] as bool? ?? false,
    );

Map<String, dynamic> _$ShopPublicViewToJson(ShopPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categories': shopPublicViewCategoriesListToJson(instance.categories),
      'status': shopPublicViewStatusToJson(instance.status),
      'social_medias': instance.socialMedias.map((e) => e.toJson()).toList(),
      'location': instance.location,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'has_shop_item_catalog': instance.hasShopItemCatalog,
    };

ShopUserRole _$ShopUserRoleFromJson(Map<String, dynamic> json) => ShopUserRole(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      role: shopUserRoleRoleFromJson(json['role']),
      backOfficeUser: BackOfficeUser.fromJson(
          json['back_office_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopUserRoleToJson(ShopUserRole instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'role': shopUserRoleRoleToJson(instance.role),
      'back_office_user': instance.backOfficeUser.toJson(),
    };

ShopWithRoles _$ShopWithRolesFromJson(Map<String, dynamic> json) =>
    ShopWithRoles(
      name: json['name'] as Object,
      description: json['description'] as Object,
      categories:
          shopWithRolesCategoriesListFromJson(json['categories'] as List?),
      status: shopWithRolesStatusFromJson(json['status']),
      socialMedias: (json['social_medias'] as List<dynamic>?)
              ?.map((e) => SocialMedia.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      location: json['location'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
      roles: shopWithRolesRolesListFromJson(json['roles'] as List?),
    );

Map<String, dynamic> _$ShopWithRolesToJson(ShopWithRoles instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categories': shopWithRolesCategoriesListToJson(instance.categories),
      'status': shopWithRolesStatusToJson(instance.status),
      'social_medias': instance.socialMedias.map((e) => e.toJson()).toList(),
      'location': instance.location,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
      'roles': shopWithRolesRolesListToJson(instance.roles),
    };

SignIn _$SignInFromJson(Map<String, dynamic> json) => SignIn(
      username: json['username'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$SignInToJson(SignIn instance) => <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
    };

SignInResponse _$SignInResponseFromJson(Map<String, dynamic> json) =>
    SignInResponse(
      accessToken: json['access_token'] as String,
      accessTokenExpires:
          DateTime.parse(json['access_token_expires'] as String),
      refreshToken: json['refresh_token'] as String,
      refreshTokenExpires:
          DateTime.parse(json['refresh_token_expires'] as String),
      userInfo: User.fromJson(json['user_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignInResponseToJson(SignInResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'access_token_expires': instance.accessTokenExpires.toIso8601String(),
      'refresh_token': instance.refreshToken,
      'refresh_token_expires': instance.refreshTokenExpires.toIso8601String(),
      'user_info': instance.userInfo.toJson(),
    };

SignUp _$SignUpFromJson(Map<String, dynamic> json) => SignUp(
      username: json['username'] as String,
      password: json['password'] as String,
      phone: json['phone'],
      countryCode: json['country_code'],
      email: json['email'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      birthdate: json['birthdate'],
      gender: json['gender'],
      address: json['address'],
    );

Map<String, dynamic> _$SignUpToJson(SignUp instance) => <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'birthdate': instance.birthdate,
      'gender': instance.gender,
      'address': instance.address,
    };

SocialMedia _$SocialMediaFromJson(Map<String, dynamic> json) => SocialMedia(
      type: socialMediaTypeFromJson(json['type']),
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$SocialMediaToJson(SocialMedia instance) =>
    <String, dynamic>{
      'type': socialMediaTypeToJson(instance.type),
      'name': instance.name,
      'url': instance.url,
    };

StepMission _$StepMissionFromJson(Map<String, dynamic> json) => StepMission(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      type: json['type'] as String,
      targetSteps: (json['target_steps'] as num).toInt(),
      rewardPoint: (json['reward_point'] as num).toInt(),
      startedDate: json['started_date'],
      endedDate: json['ended_date'],
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StepMissionToJson(StepMission instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'type': instance.type,
      'target_steps': instance.targetSteps,
      'reward_point': instance.rewardPoint,
      'started_date': instance.startedDate,
      'ended_date': instance.endedDate,
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

StepTransaction _$StepTransactionFromJson(Map<String, dynamic> json) =>
    StepTransaction(
      id: json['id'] as String,
      steps: (json['steps'] as num).toInt(),
      speed: (json['speed'] as num).toDouble(),
      sourceId: json['source_id'] as String,
      caloriesBurned: (json['calories_burned'] as num).toDouble(),
      distanceMeters: (json['distance_meters'] as num).toDouble(),
      carbonFootprint: (json['carbon_footprint'] as num).toDouble(),
      carbonFootprint: (json['carbon_footprint'] as num).toDouble(),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      isBackdated: json['is_backdated'],
    );

Map<String, dynamic> _$StepTransactionToJson(StepTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'steps': instance.steps,
      'speed': instance.speed,
      'source_id': instance.sourceId,
      'calories_burned': instance.caloriesBurned,
      'distance_meters': instance.distanceMeters,
      'carbon_footprint': instance.carbonFootprint,
      'carbon_footprint': instance.carbonFootprint,
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'is_backdated': instance.isBackdated,
    };

SubmitAnswerCampaignMissionBody _$SubmitAnswerCampaignMissionBodyFromJson(
        Map<String, dynamic> json) =>
    SubmitAnswerCampaignMissionBody(
      answer: json['answer'] as String,
    );

Map<String, dynamic> _$SubmitAnswerCampaignMissionBodyToJson(
        SubmitAnswerCampaignMissionBody instance) =>
    <String, dynamic>{
      'answer': instance.answer,
    };

SubmitAnswerCampaignMissionBody _$SubmitAnswerCampaignMissionBodyFromJson(
        Map<String, dynamic> json) =>
    SubmitAnswerCampaignMissionBody(
      answer: json['answer'] as String,
    );

Map<String, dynamic> _$SubmitAnswerCampaignMissionBodyToJson(
        SubmitAnswerCampaignMissionBody instance) =>
    <String, dynamic>{
      'answer': instance.answer,
    };

Tag _$TagFromJson(Map<String, dynamic> json) => Tag(
      name: json['name'] as String,
      tagType: tagTagTypeFromJson(json['tag_type']),
      status: tagStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TagToJson(Tag instance) => <String, dynamic>{
      'name': instance.name,
      'tag_type': tagTagTypeToJson(instance.tagType),
      'status': tagStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

TagPublicView _$TagPublicViewFromJson(Map<String, dynamic> json) =>
    TagPublicView(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      name: json['name'] as String,
    );

Map<String, dynamic> _$TagPublicViewToJson(TagPublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'name': instance.name,
    };

TeamPublicView _$TeamPublicViewFromJson(Map<String, dynamic> json) =>
    TeamPublicView(
      name: json['name'] as String,
      memberLimit: (json['member_limit'] as num).toInt(),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$TeamPublicViewToJson(TeamPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'member_limit': instance.memberLimit,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

TermAndCondition _$TermAndConditionFromJson(Map<String, dynamic> json) =>
    TermAndCondition(
      content: json['content'] as String,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          BackOfficeUser.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          BackOfficeUser.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TermAndConditionToJson(TermAndCondition instance) =>
    <String, dynamic>{
      'content': instance.content,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'created_by': instance.createdBy.toJson(),
      'updated_by': instance.updatedBy.toJson(),
    };

TermAndConditionPublicView _$TermAndConditionPublicViewFromJson(
        Map<String, dynamic> json) =>
    TermAndConditionPublicView(
      content: json['content'] as String,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$TermAndConditionPublicViewToJson(
        TermAndConditionPublicView instance) =>
    <String, dynamic>{
      'content': instance.content,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

UpdateBackOfficeUserInfo _$UpdateBackOfficeUserInfoFromJson(
        Map<String, dynamic> json) =>
    UpdateBackOfficeUserInfo(
      firstName: json['first_name'],
      lastName: json['last_name'],
      email: json['email'],
      phone: json['phone'],
      countryCode: json['country_code'],
      roles: updateBackOfficeUserInfoRolesListFromJson(json['roles'] as List?),
    );

Map<String, dynamic> _$UpdateBackOfficeUserInfoToJson(
        UpdateBackOfficeUserInfo instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'roles': updateBackOfficeUserInfoRolesListToJson(instance.roles),
    };

UpdateGashaponReward _$UpdateGashaponRewardFromJson(
        Map<String, dynamic> json) =>
    UpdateGashaponReward(
      amount: (json['amount'] as num).toInt(),
      stockAmount: (json['stock_amount'] as num).toInt(),
    );

Map<String, dynamic> _$UpdateGashaponRewardToJson(
        UpdateGashaponReward instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'stock_amount': instance.stockAmount,
    };

UpdateUserDisplayBadges _$UpdateUserDisplayBadgesFromJson(
        Map<String, dynamic> json) =>
    UpdateUserDisplayBadges(
      badgeIds: (json['badge_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$UpdateUserDisplayBadgesToJson(
        UpdateUserDisplayBadges instance) =>
    <String, dynamic>{
      'badge_ids': instance.badgeIds,
    };

UpdateUserDisplayTag _$UpdateUserDisplayTagFromJson(
        Map<String, dynamic> json) =>
    UpdateUserDisplayTag(
      tagId: json['tag_id'] as String,
    );

Map<String, dynamic> _$UpdateUserDisplayTagToJson(
        UpdateUserDisplayTag instance) =>
    <String, dynamic>{
      'tag_id': instance.tagId,
    };

UpdateUserInfo _$UpdateUserInfoFromJson(Map<String, dynamic> json) =>
    UpdateUserInfo(
      username: json['username'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      email: json['email'],
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      birthdate: DateTime.parse(json['birthdate'] as String),
      gender: json['gender'] as String,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UpdateUserInfoToJson(UpdateUserInfo instance) =>
    <String, dynamic>{
      'username': instance.username,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'birthdate': _dateToJson(instance.birthdate),
      'gender': instance.gender,
      'address': instance.address.toJson(),
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      username: json['username'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      isActive: json['is_active'] as bool,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      address: json['address'],
      phone: json['phone'],
      countryCode: json['country_code'],
      email: json['email'],
      gender: json['gender'],
      birthdate: json['birthdate'],
      wallet: json['wallet'] as String,
      healthTracker: json['health_tracker'] as String,
      isCompletedSignup: json['is_completed_signup'] as bool,
      isVerify: json['is_verify'] as bool,
      lastLoginDate: DateTime.parse(json['last_login_date'] as String),
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'username': instance.username,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'is_active': instance.isActive,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'address': instance.address,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'gender': instance.gender,
      'birthdate': instance.birthdate,
      'wallet': instance.wallet,
      'health_tracker': instance.healthTracker,
      'is_completed_signup': instance.isCompletedSignup,
      'is_verify': instance.isVerify,
      'last_login_date': instance.lastLoginDate.toIso8601String(),
    };

UserCampaignMissionProgressPublicView
    _$UserCampaignMissionProgressPublicViewFromJson(
            Map<String, dynamic> json) =>
        UserCampaignMissionProgressPublicView(
          id: json['id'] as String,
          createdDate: DateTime.parse(json['created_date'] as String),
          updatedDate: DateTime.parse(json['updated_date'] as String),
          latitude: json['latitude'],
          longitude: json['longitude'],
          answer: json['answer'],
        );

Map<String, dynamic> _$UserCampaignMissionProgressPublicViewToJson(
        UserCampaignMissionProgressPublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'answer': instance.answer,
    };

UserCampaignMissionProgressPublicView
    _$UserCampaignMissionProgressPublicViewFromJson(
            Map<String, dynamic> json) =>
        UserCampaignMissionProgressPublicView(
          id: json['id'] as String,
          createdDate: DateTime.parse(json['created_date'] as String),
          updatedDate: DateTime.parse(json['updated_date'] as String),
          latitude: json['latitude'],
          longitude: json['longitude'],
          answer: json['answer'],
        );

Map<String, dynamic> _$UserCampaignMissionProgressPublicViewToJson(
        UserCampaignMissionProgressPublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'answer': instance.answer,
    };

UserCampaignProgressPublicView _$UserCampaignProgressPublicViewFromJson(
        Map<String, dynamic> json) =>
    UserCampaignProgressPublicView(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      joinedDate: DateTime.parse(json['joined_date'] as String),
      joinedType:
          userCampaignProgressPublicViewJoinedTypeFromJson(json['joined_type']),
      userCampaignTicket: json['user_campaign_ticket'],
      claimedReward: (json['claimed_reward'] as List<dynamic>?)
              ?.map((e) =>
                  ClaimedCampaignReward.fromJson(e as Map<String, dynamic>))
                  ClaimedCampaignReward.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      claimedDate: json['claimed_date'],
      hasCompleted: json['has_completed'] as bool? ?? false,
    );

Map<String, dynamic> _$UserCampaignProgressPublicViewToJson(
        UserCampaignProgressPublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'joined_date': instance.joinedDate.toIso8601String(),
      'joined_type':
          userCampaignProgressPublicViewJoinedTypeToJson(instance.joinedType),
      'user_campaign_ticket': instance.userCampaignTicket,
      'claimed_reward': instance.claimedReward?.map((e) => e.toJson()).toList(),
      'claimed_date': instance.claimedDate,
      'has_completed': instance.hasCompleted,
    };

UserCampaignTicket _$UserCampaignTicketFromJson(Map<String, dynamic> json) =>
    UserCampaignTicket(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      campaignTicket: CampaignTicketPublicView.fromJson(
          json['campaign_ticket'] as Map<String, dynamic>),
      purchaseDate: DateTime.parse(json['purchase_date'] as String),
    );

Map<String, dynamic> _$UserCampaignTicketToJson(UserCampaignTicket instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'campaign_ticket': instance.campaignTicket.toJson(),
      'purchase_date': instance.purchaseDate.toIso8601String(),
    };

UserChallengeProgressPublicView _$UserChallengeProgressPublicViewFromJson(
        Map<String, dynamic> json) =>
    UserChallengeProgressPublicView(
      user: UserPublicView.fromJson(json['user'] as Map<String, dynamic>),
      totalSteps: (json['total_steps'] as num).toInt(),
    );

Map<String, dynamic> _$UserChallengeProgressPublicViewToJson(
        UserChallengeProgressPublicView instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'total_steps': instance.totalSteps,
    };

UserChallengeSummary _$UserChallengeSummaryFromJson(
        Map<String, dynamic> json) =>
    UserChallengeSummary(
      team: json['team'],
      rank: json['rank'],
      totalSteps: (json['total_steps'] as num).toInt(),
      claimedReward: json['claimed_reward'],
      claimedDate: json['claimed_date'],
      remainingRolls: json['remaining_rolls'],
    );

Map<String, dynamic> _$UserChallengeSummaryToJson(
        UserChallengeSummary instance) =>
    <String, dynamic>{
      'team': instance.team,
      'rank': instance.rank,
      'total_steps': instance.totalSteps,
      'claimed_reward': instance.claimedReward,
      'claimed_date': instance.claimedDate,
      'remaining_rolls': instance.remainingRolls,
    };

UserGashaponReward _$UserGashaponRewardFromJson(Map<String, dynamic> json) =>
    UserGashaponReward(
      user: UserPublicView.fromJson(json['user'] as Map<String, dynamic>),
      redeemed: json['redeemed'] as bool,
      redeemedDate: json['redeemed_date'],
      redeemCode: json['redeem_code'],
      redeemCodeExpiredDate: json['redeem_code_expired_date'],
      redeemToken: json['redeem_token'],
      shippingInfo: json['shipping_info'],
      requestedShipDate: json['requested_ship_date'],
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      id: json['id'] as String,
      gashaponReward: GashaponReward.fromJson(
          json['gashapon_reward'] as Map<String, dynamic>),
      gashaponMachine: GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      redeemedBy: json['redeemed_by'],
    );

Map<String, dynamic> _$UserGashaponRewardToJson(UserGashaponReward instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'redeemed': instance.redeemed,
      'redeemed_date': instance.redeemedDate,
      'redeem_code': instance.redeemCode,
      'redeem_code_expired_date': instance.redeemCodeExpiredDate,
      'redeem_token': instance.redeemToken,
      'shipping_info': instance.shippingInfo,
      'requested_ship_date': instance.requestedShipDate,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'id': instance.id,
      'gashapon_reward': instance.gashaponReward.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'redeemed_by': instance.redeemedBy,
    };

UserGashaponRewardPublicView _$UserGashaponRewardPublicViewFromJson(
        Map<String, dynamic> json) =>
    UserGashaponRewardPublicView(
      user: UserPublicView.fromJson(json['user'] as Map<String, dynamic>),
      redeemed: json['redeemed'] as bool,
      redeemedDate: json['redeemed_date'],
      redeemCode: json['redeem_code'],
      redeemCodeExpiredDate: json['redeem_code_expired_date'],
      redeemToken: json['redeem_token'],
      shippingInfo: json['shipping_info'],
      requestedShipDate: json['requested_ship_date'],
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      id: json['id'] as String,
      gashaponReward: GashaponRewardPublicView.fromJson(
          json['gashapon_reward'] as Map<String, dynamic>),
      gashaponMachine: GashaponMachinePublicView.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserGashaponRewardPublicViewToJson(
        UserGashaponRewardPublicView instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'redeemed': instance.redeemed,
      'redeemed_date': instance.redeemedDate,
      'redeem_code': instance.redeemCode,
      'redeem_code_expired_date': instance.redeemCodeExpiredDate,
      'redeem_token': instance.redeemToken,
      'shipping_info': instance.shippingInfo,
      'requested_ship_date': instance.requestedShipDate,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'id': instance.id,
      'gashapon_reward': instance.gashaponReward.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
    };

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => UserProfile(
      username: json['username'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      isActive: json['is_active'] as bool,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      address: json['address'],
      phone: json['phone'],
      countryCode: json['country_code'],
      email: json['email'],
      gender: json['gender'],
      birthdate: json['birthdate'],
      wallet: json['wallet'] as String,
      healthTracker: json['health_tracker'] as String,
      isCompletedSignup: json['is_completed_signup'] as bool,
      isVerify: json['is_verify'] as bool,
      lastLoginDate: DateTime.parse(json['last_login_date'] as String),
      totalSteps: (json['total_steps'] as num).toInt(),
      displayTag: json['display_tag'],
      displayBadges: (json['display_badges'] as List<dynamic>?)
              ?.map((e) => UserGashaponRewardPublicView.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$UserProfileToJson(UserProfile instance) =>
    <String, dynamic>{
      'username': instance.username,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'is_active': instance.isActive,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'address': instance.address,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'gender': instance.gender,
      'birthdate': instance.birthdate,
      'wallet': instance.wallet,
      'health_tracker': instance.healthTracker,
      'is_completed_signup': instance.isCompletedSignup,
      'is_verify': instance.isVerify,
      'last_login_date': instance.lastLoginDate.toIso8601String(),
      'total_steps': instance.totalSteps,
      'display_tag': instance.displayTag,
      'display_badges': instance.displayBadges?.map((e) => e.toJson()).toList(),
    };

UserPublicView _$UserPublicViewFromJson(Map<String, dynamic> json) =>
    UserPublicView(
      username: json['username'] as String,
    );

Map<String, dynamic> _$UserPublicViewToJson(UserPublicView instance) =>
    <String, dynamic>{
      'username': instance.username,
    };

UserPublicViewWithId _$UserPublicViewWithIdFromJson(
        Map<String, dynamic> json) =>
    UserPublicViewWithId(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      username: json['username'] as String,
    );

Map<String, dynamic> _$UserPublicViewWithIdToJson(
        UserPublicViewWithId instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'username': instance.username,
    };

UserShopItem _$UserShopItemFromJson(Map<String, dynamic> json) => UserShopItem(
      user: UserPublicView.fromJson(json['user'] as Map<String, dynamic>),
      redeemed: json['redeemed'] as bool,
      redeemedDate: json['redeemed_date'],
      redeemCode: json['redeem_code'],
      redeemCodeExpiredDate: json['redeem_code_expired_date'],
      redeemToken: json['redeem_token'],
      shippingInfo: json['shipping_info'],
      requestedShipDate: json['requested_ship_date'],
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      id: json['id'] as String,
      shop: Shop.fromJson(json['shop'] as Map<String, dynamic>),
      shopItem: ShopItem.fromJson(json['shop_item'] as Map<String, dynamic>),
      shopItemSnapshot: ShopItemSnapshot.fromJson(
          json['shop_item_snapshot'] as Map<String, dynamic>),
      redeemedBy: json['redeemed_by'],
    );

Map<String, dynamic> _$UserShopItemToJson(UserShopItem instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'redeemed': instance.redeemed,
      'redeemed_date': instance.redeemedDate,
      'redeem_code': instance.redeemCode,
      'redeem_code_expired_date': instance.redeemCodeExpiredDate,
      'redeem_token': instance.redeemToken,
      'shipping_info': instance.shippingInfo,
      'requested_ship_date': instance.requestedShipDate,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'id': instance.id,
      'shop': instance.shop.toJson(),
      'shop_item': instance.shopItem.toJson(),
      'shop_item_snapshot': instance.shopItemSnapshot.toJson(),
      'redeemed_by': instance.redeemedBy,
    };

UserShopItemPublicView _$UserShopItemPublicViewFromJson(
        Map<String, dynamic> json) =>
    UserShopItemPublicView(
      user: UserPublicView.fromJson(json['user'] as Map<String, dynamic>),
      redeemed: json['redeemed'] as bool,
      redeemedDate: json['redeemed_date'],
      redeemCode: json['redeem_code'],
      redeemCodeExpiredDate: json['redeem_code_expired_date'],
      redeemToken: json['redeem_token'],
      shippingInfo: json['shipping_info'],
      requestedShipDate: json['requested_ship_date'],
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      id: json['id'] as String,
      shop: ShopPublicView.fromJson(json['shop'] as Map<String, dynamic>),
      shopItem: ShopItemPublicView.fromJson(
          json['shop_item'] as Map<String, dynamic>),
      shopItemSnapshot: ShopItemSnapshot.fromJson(
          json['shop_item_snapshot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserShopItemPublicViewToJson(
        UserShopItemPublicView instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'redeemed': instance.redeemed,
      'redeemed_date': instance.redeemedDate,
      'redeem_code': instance.redeemCode,
      'redeem_code_expired_date': instance.redeemCodeExpiredDate,
      'redeem_token': instance.redeemToken,
      'shipping_info': instance.shippingInfo,
      'requested_ship_date': instance.requestedShipDate,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'id': instance.id,
      'shop': instance.shop.toJson(),
      'shop_item': instance.shopItem.toJson(),
      'shop_item_snapshot': instance.shopItemSnapshot.toJson(),
    };

ValidationError _$ValidationErrorFromJson(Map<String, dynamic> json) =>
    ValidationError(
      loc: (json['loc'] as List<dynamic>?)?.map((e) => e as Object).toList() ??
          [],
      msg: json['msg'] as String,
      type: json['type'] as String,
    );

Map<String, dynamic> _$ValidationErrorToJson(ValidationError instance) =>
    <String, dynamic>{
      'loc': instance.loc,
      'msg': instance.msg,
      'type': instance.type,
    };

VerifyOTP _$VerifyOTPFromJson(Map<String, dynamic> json) => VerifyOTP(
      requestId: json['request_id'] as String,
      otp: json['otp'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
    );

Map<String, dynamic> _$VerifyOTPToJson(VerifyOTP instance) => <String, dynamic>{
      'request_id': instance.requestId,
      'otp': instance.otp,
      'phone': instance.phone,
      'country_code': instance.countryCode,
    };

VerifyOTPResponse _$VerifyOTPResponseFromJson(Map<String, dynamic> json) =>
    VerifyOTPResponse(
      isVerify: json['is_verify'] as bool,
    );

Map<String, dynamic> _$VerifyOTPResponseToJson(VerifyOTPResponse instance) =>
    <String, dynamic>{
      'is_verify': instance.isVerify,
    };

VerifyResetPasswordToken _$VerifyResetPasswordTokenFromJson(
        Map<String, dynamic> json) =>
    VerifyResetPasswordToken(
      token: json['token'] as String,
    );

Map<String, dynamic> _$VerifyResetPasswordTokenToJson(
        VerifyResetPasswordToken instance) =>
    <String, dynamic>{
      'token': instance.token,
    };

Wallet _$WalletFromJson(Map<String, dynamic> json) => Wallet(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
    );

Map<String, dynamic> _$WalletToJson(Wallet instance) => <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
    };

WalletTransaction _$WalletTransactionFromJson(Map<String, dynamic> json) =>
    WalletTransaction(
      point: (json['point'] as num).toInt(),
      carbonPoint: (json['carbon_point'] as num).toDouble(),
      transactionType:
          walletTransactionTransactionTypeFromJson(json['transaction_type']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
    );

Map<String, dynamic> _$WalletTransactionToJson(WalletTransaction instance) =>
    <String, dynamic>{
      'point': instance.point,
      'carbon_point': instance.carbonPoint,
      'transaction_type':
          walletTransactionTransactionTypeToJson(instance.transactionType),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
    };
