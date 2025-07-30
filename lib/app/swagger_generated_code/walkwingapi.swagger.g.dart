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
          gashaponMachineImage: json['gashapon_machine_image'] as String,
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

Challenge _$ChallengeFromJson(Map<String, dynamic> json) => Challenge(
      name: json['name'] as Object,
      description: json['description'] as Object,
      slug: json['slug'] as String,
      additionalRewardInfo: json['additional_reward_info'] as Object,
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
      createdBy: Challenge$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: Challenge$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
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
      additionalRewardInfo: json['additional_reward_info'] as Object,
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
    };

ChallengeTeam _$ChallengeTeamFromJson(Map<String, dynamic> json) =>
    ChallengeTeam(
      name: json['name'] as String,
      memberLimit: (json['member_limit'] as num).toInt(),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      challenge: ChallengeTeam$Challenge.fromJson(
          json['challenge'] as Map<String, dynamic>),
      createdBy: ChallengeTeam$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: ChallengeTeam$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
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
      id: json['id'] as String,
      user: ChallengeTeamMember$User.fromJson(
          json['user'] as Map<String, dynamic>),
      team: ChallengeTeamMember$Team.fromJson(
          json['team'] as Map<String, dynamic>),
      joinedDate: DateTime.parse(json['joined_date'] as String),
      leftDate: json['left_date'],
    );

Map<String, dynamic> _$ChallengeTeamMemberToJson(
        ChallengeTeamMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user.toJson(),
      'team': instance.team.toJson(),
      'joined_date': instance.joinedDate.toIso8601String(),
      'left_date': instance.leftDate,
    };

ChallengeTeamPublicView _$ChallengeTeamPublicViewFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeamPublicView(
      name: json['name'] as String,
      memberLimit: (json['member_limit'] as num).toInt(),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      challenge: ChallengeTeamPublicView$Challenge.fromJson(
          json['challenge'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChallengeTeamPublicViewToJson(
        ChallengeTeamPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'member_limit': instance.memberLimit,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'challenge': instance.challenge.toJson(),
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

CreateOrUpdateHighlight _$CreateOrUpdateHighlightFromJson(
        Map<String, dynamic> json) =>
    CreateOrUpdateHighlight(
      name: json['name'] as String,
      link: json['link'] as String,
      highlightType: json['highlight_type'],
      status: createOrUpdateHighlightStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      challenge: json['challenge'] as String,
    );

Map<String, dynamic> _$CreateOrUpdateHighlightToJson(
        CreateOrUpdateHighlight instance) =>
    <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'highlight_type': instance.highlightType,
      'status': createOrUpdateHighlightStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'challenge': instance.challenge,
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
      type: json['type'],
      targetSteps: (json['target_steps'] as num).toInt(),
      rewardCoins: (json['reward_coins'] as num).toInt(),
      startedDate: json['started_date'],
      endedDate: json['ended_date'],
    );

Map<String, dynamic> _$CreateStepMissionToJson(CreateStepMission instance) =>
    <String, dynamic>{
      'type': instance.type,
      'target_steps': instance.targetSteps,
      'reward_coins': instance.rewardCoins,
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

CreateUserInfo _$CreateUserInfoFromJson(Map<String, dynamic> json) =>
    CreateUserInfo(
      username: json['username'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      gender: json['gender'] as String,
      birthdate: DateTime.parse(json['birthdate'] as String),
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateUserInfoToJson(CreateUserInfo instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'gender': instance.gender,
      'birthdate': _dateToJson(instance.birthdate),
      'address': instance.address.toJson(),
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
      createdBy: GashaponItem$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: GashaponItem$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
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

GashaponMachine _$GashaponMachineFromJson(Map<String, dynamic> json) =>
    GashaponMachine(
      name: json['name'] as Object,
      description: json['description'] as Object,
      price: (json['price'] as num).toInt(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      status: gashaponMachineStatusFromJson(json['status']),
      gashaponItem: json['gashapon_item'],
      challenge: json['challenge'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy: GashaponMachine$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: GashaponMachine$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponMachineToJson(GashaponMachine instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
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
      price: (json['price'] as num).toInt(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      status: gashaponMachinePublicViewStatusFromJson(json['status']),
      gashaponItem: json['gashapon_item'],
      challenge: json['challenge'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$GashaponMachinePublicViewToJson(
        GashaponMachinePublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'purchase_limit': instance.purchaseLimit,
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'status': gashaponMachinePublicViewStatusToJson(instance.status),
      'gashapon_item': instance.gashaponItem,
      'challenge': instance.challenge,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

GashaponReward _$GashaponRewardFromJson(Map<String, dynamic> json) =>
    GashaponReward(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      amount: (json['amount'] as num).toInt(),
      stockAmount: (json['stock_amount'] as num).toInt(),
      chancePercentage: (json['chance_percentage'] as num).toDouble(),
      gashaponItem: GashaponReward$GashaponItem.fromJson(
          json['gashapon_item'] as Map<String, dynamic>),
      gashaponMachine: GashaponReward$GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponRewardToJson(GashaponReward instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'amount': instance.amount,
      'stock_amount': instance.stockAmount,
      'chance_percentage': instance.chancePercentage,
      'gashapon_item': instance.gashaponItem.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
    };

GashaponRewardPublicView _$GashaponRewardPublicViewFromJson(
        Map<String, dynamic> json) =>
    GashaponRewardPublicView(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      chancePercentage: (json['chance_percentage'] as num).toDouble(),
      gashaponItem: GashaponRewardPublicView$GashaponItem.fromJson(
          json['gashapon_item'] as Map<String, dynamic>),
      gashaponMachine: GashaponRewardPublicView$GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GashaponRewardPublicViewToJson(
        GashaponRewardPublicView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'chance_percentage': instance.chancePercentage,
      'gashapon_item': instance.gashaponItem.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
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
      highlightType: json['highlight_type'],
      status: highlightStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      challenge: json['challenge'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$HighlightToJson(Highlight instance) => <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'highlight_type': instance.highlightType,
      'status': highlightStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'challenge': instance.challenge,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

HighlightPublicView _$HighlightPublicViewFromJson(Map<String, dynamic> json) =>
    HighlightPublicView(
      name: json['name'] as String,
      link: json['link'] as String,
      highlightType: json['highlight_type'],
      status: highlightPublicViewStatusFromJson(json['status']),
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
      challenge: json['challenge'],
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$HighlightPublicViewToJson(
        HighlightPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'link': instance.link,
      'highlight_type': instance.highlightType,
      'status': highlightPublicViewStatusToJson(instance.status),
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
      'challenge': instance.challenge,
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
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      address: json['address'] as String,
      addressTh: json['address_th'] as String,
      radius: json['radius'],
      locationUrl: json['location_url'],
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'address_th': instance.addressTh,
      'radius': instance.radius,
      'location_url': instance.locationUrl,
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
          Popup$CreatedBy.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          Popup$UpdatedBy.fromJson(json['updated_by'] as Map<String, dynamic>),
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
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RedeemInfoToJson(RedeemInfo instance) =>
    <String, dynamic>{
      'method': redeemInfoMethodToJson(instance.method),
      'location': instance.location.toJson(),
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
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          Shop$CreatedBy.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          Shop$UpdatedBy.fromJson(json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopToJson(Shop instance) => <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categories': shopCategoriesListToJson(instance.categories),
      'status': shopStatusToJson(instance.status),
      'social_medias': instance.socialMedias.map((e) => e.toJson()).toList(),
      'location': instance.location.toJson(),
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
      price: (json['price'] as num).toInt(),
      carbonPrice: (json['carbon_price'] as num).toDouble(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
      redeemInfo: json['redeem_info'],
      status: shopItemStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      shop: ShopItem$Shop.fromJson(json['shop'] as Map<String, dynamic>),
      createdBy: ShopItem$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: ShopItem$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ShopItemToJson(ShopItem instance) => <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'stock_amount': instance.stockAmount,
      'price': instance.price,
      'carbon_price': instance.carbonPrice,
      'purchase_limit': instance.purchaseLimit,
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
      name: json['name'] as Object,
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
      price: (json['price'] as num).toInt(),
      carbonPrice: (json['carbon_price'] as num).toDouble(),
      purchaseLimit: (json['purchase_limit'] as num).toInt(),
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
      'price': instance.price,
      'carbon_price': instance.carbonPrice,
      'purchase_limit': instance.purchaseLimit,
      'redeem_info': instance.redeemInfo,
      'status': shopItemPublicViewStatusToJson(instance.status),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

ShopItemSnapshot _$ShopItemSnapshotFromJson(Map<String, dynamic> json) =>
    ShopItemSnapshot(
      name: json['name'] as Object,
      description: json['description'] as Object,
      price: (json['price'] as num).toInt(),
      carbonPrice: (json['carbon_price'] as num).toDouble(),
    );

Map<String, dynamic> _$ShopItemSnapshotToJson(ShopItemSnapshot instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'carbon_price': instance.carbonPrice,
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
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$ShopPublicViewToJson(ShopPublicView instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categories': shopPublicViewCategoriesListToJson(instance.categories),
      'status': shopPublicViewStatusToJson(instance.status),
      'social_medias': instance.socialMedias.map((e) => e.toJson()).toList(),
      'location': instance.location.toJson(),
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
    };

ShopUserRole _$ShopUserRoleFromJson(Map<String, dynamic> json) => ShopUserRole(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      role: shopUserRoleRoleFromJson(json['role']),
      backOfficeUser: ShopUserRole$BackOfficeUser.fromJson(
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
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy: ShopWithRoles$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: ShopWithRoles$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
      roles: shopWithRolesRolesListFromJson(json['roles'] as List?),
    );

Map<String, dynamic> _$ShopWithRolesToJson(ShopWithRoles instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'categories': shopWithRolesCategoriesListToJson(instance.categories),
      'status': shopWithRolesStatusToJson(instance.status),
      'social_medias': instance.socialMedias.map((e) => e.toJson()).toList(),
      'location': instance.location.toJson(),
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
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      email: json['email'],
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      birthdate: DateTime.parse(json['birthdate'] as String),
      gender: json['gender'] as String,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignUpToJson(SignUp instance) => <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'birthdate': _dateToJson(instance.birthdate),
      'gender': instance.gender,
      'address': instance.address.toJson(),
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
      type: json['type'],
      targetSteps: (json['target_steps'] as num).toInt(),
      rewardCoins: (json['reward_coins'] as num).toInt(),
      startedDate: json['started_date'],
      endedDate: json['ended_date'],
      createdBy: StepMission$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: StepMission$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StepMissionToJson(StepMission instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'type': instance.type,
      'target_steps': instance.targetSteps,
      'reward_coins': instance.rewardCoins,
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
      startedDate: DateTime.parse(json['started_date'] as String),
      endedDate: DateTime.parse(json['ended_date'] as String),
    );

Map<String, dynamic> _$StepTransactionToJson(StepTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'steps': instance.steps,
      'speed': instance.speed,
      'source_id': instance.sourceId,
      'calories_burned': instance.caloriesBurned,
      'distance_meters': instance.distanceMeters,
      'started_date': instance.startedDate.toIso8601String(),
      'ended_date': instance.endedDate.toIso8601String(),
    };

Tag _$TagFromJson(Map<String, dynamic> json) => Tag(
      name: json['name'] as String,
      tagType: tagTagTypeFromJson(json['tag_type']),
      status: tagStatusFromJson(json['status']),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy:
          Tag$CreatedBy.fromJson(json['created_by'] as Map<String, dynamic>),
      updatedBy:
          Tag$UpdatedBy.fromJson(json['updated_by'] as Map<String, dynamic>),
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

TermAndCondition _$TermAndConditionFromJson(Map<String, dynamic> json) =>
    TermAndCondition(
      content: json['content'] as String,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      createdBy: TermAndCondition$CreatedBy.fromJson(
          json['created_by'] as Map<String, dynamic>),
      updatedBy: TermAndCondition$UpdatedBy.fromJson(
          json['updated_by'] as Map<String, dynamic>),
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

UpdateUserInfo _$UpdateUserInfoFromJson(Map<String, dynamic> json) =>
    UpdateUserInfo(
      username: json['username'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      gender: json['gender'] as String,
      birthdate: DateTime.parse(json['birthdate'] as String),
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UpdateUserInfoToJson(UpdateUserInfo instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'gender': instance.gender,
      'birthdate': _dateToJson(instance.birthdate),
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

UserChallengeProgressPublicView _$UserChallengeProgressPublicViewFromJson(
        Map<String, dynamic> json) =>
    UserChallengeProgressPublicView(
      user: UserChallengeProgressPublicView$User.fromJson(
          json['user'] as Map<String, dynamic>),
      totalSteps: (json['total_steps'] as num).toInt(),
    );

Map<String, dynamic> _$UserChallengeProgressPublicViewToJson(
        UserChallengeProgressPublicView instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'total_steps': instance.totalSteps,
    };

UserGashaponReward _$UserGashaponRewardFromJson(Map<String, dynamic> json) =>
    UserGashaponReward(
      user: UserGashaponReward$User.fromJson(
          json['user'] as Map<String, dynamic>),
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      id: json['id'] as String,
      gashaponReward: UserGashaponReward$GashaponReward.fromJson(
          json['gashapon_reward'] as Map<String, dynamic>),
      gashaponMachine: UserGashaponReward$GashaponMachine.fromJson(
          json['gashapon_machine'] as Map<String, dynamic>),
      redeemed: json['redeemed'] as bool,
      redeemedBy: json['redeemed_by'],
      redeemedDate: json['redeemed_date'],
      shippingInfo: json['shipping_info'],
    );

Map<String, dynamic> _$UserGashaponRewardToJson(UserGashaponReward instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'id': instance.id,
      'gashapon_reward': instance.gashaponReward.toJson(),
      'gashapon_machine': instance.gashaponMachine.toJson(),
      'redeemed': instance.redeemed,
      'redeemed_by': instance.redeemedBy,
      'redeemed_date': instance.redeemedDate,
      'shipping_info': instance.shippingInfo,
    };

UserShopItem _$UserShopItemFromJson(Map<String, dynamic> json) => UserShopItem(
      user: UserShopItem$User.fromJson(json['user'] as Map<String, dynamic>),
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      id: json['id'] as String,
      shop: UserShopItem$Shop.fromJson(json['shop'] as Map<String, dynamic>),
      shopItem: UserShopItem$ShopItem.fromJson(
          json['shop_item'] as Map<String, dynamic>),
      shopItemSnapshot: ShopItemSnapshot.fromJson(
          json['shop_item_snapshot'] as Map<String, dynamic>),
      redeemed: json['redeemed'] as bool,
      redeemedBy: json['redeemed_by'],
      redeemedDate: json['redeemed_date'],
    );

Map<String, dynamic> _$UserShopItemToJson(UserShopItem instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'id': instance.id,
      'shop': instance.shop.toJson(),
      'shop_item': instance.shopItem.toJson(),
      'shop_item_snapshot': instance.shopItemSnapshot.toJson(),
      'redeemed': instance.redeemed,
      'redeemed_by': instance.redeemedBy,
      'redeemed_date': instance.redeemedDate,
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

Wallet _$WalletFromJson(Map<String, dynamic> json) => Wallet(
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      coins: (json['coins'] as num).toInt(),
      carbonCoins: (json['carbon_coins'] as num).toDouble(),
    );

Map<String, dynamic> _$WalletToJson(Wallet instance) => <String, dynamic>{
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'coins': instance.coins,
      'carbon_coins': instance.carbonCoins,
    };

WalletTransaction _$WalletTransactionFromJson(Map<String, dynamic> json) =>
    WalletTransaction(
      coins: (json['coins'] as num).toInt(),
      carbonCoins: (json['carbon_coins'] as num).toDouble(),
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
    );

Map<String, dynamic> _$WalletTransactionToJson(WalletTransaction instance) =>
    <String, dynamic>{
      'coins': instance.coins,
      'carbon_coins': instance.carbonCoins,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
    };

Challenge$CreatedBy _$Challenge$CreatedByFromJson(Map<String, dynamic> json) =>
    Challenge$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Challenge$CreatedByToJson(
        Challenge$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Challenge$UpdatedBy _$Challenge$UpdatedByFromJson(Map<String, dynamic> json) =>
    Challenge$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Challenge$UpdatedByToJson(
        Challenge$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ChallengeTeam$Challenge _$ChallengeTeam$ChallengeFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeam$Challenge(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ChallengeTeam$ChallengeToJson(
        ChallengeTeam$Challenge instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ChallengeTeam$CreatedBy _$ChallengeTeam$CreatedByFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeam$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ChallengeTeam$CreatedByToJson(
        ChallengeTeam$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ChallengeTeam$UpdatedBy _$ChallengeTeam$UpdatedByFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeam$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ChallengeTeam$UpdatedByToJson(
        ChallengeTeam$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ChallengeTeamMember$User _$ChallengeTeamMember$UserFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeamMember$User(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ChallengeTeamMember$UserToJson(
        ChallengeTeamMember$User instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ChallengeTeamMember$Team _$ChallengeTeamMember$TeamFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeamMember$Team(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ChallengeTeamMember$TeamToJson(
        ChallengeTeamMember$Team instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ChallengeTeamPublicView$Challenge _$ChallengeTeamPublicView$ChallengeFromJson(
        Map<String, dynamic> json) =>
    ChallengeTeamPublicView$Challenge(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ChallengeTeamPublicView$ChallengeToJson(
        ChallengeTeamPublicView$Challenge instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponItem$CreatedBy _$GashaponItem$CreatedByFromJson(
        Map<String, dynamic> json) =>
    GashaponItem$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$GashaponItem$CreatedByToJson(
        GashaponItem$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponItem$UpdatedBy _$GashaponItem$UpdatedByFromJson(
        Map<String, dynamic> json) =>
    GashaponItem$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$GashaponItem$UpdatedByToJson(
        GashaponItem$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponMachine$CreatedBy _$GashaponMachine$CreatedByFromJson(
        Map<String, dynamic> json) =>
    GashaponMachine$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$GashaponMachine$CreatedByToJson(
        GashaponMachine$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponMachine$UpdatedBy _$GashaponMachine$UpdatedByFromJson(
        Map<String, dynamic> json) =>
    GashaponMachine$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$GashaponMachine$UpdatedByToJson(
        GashaponMachine$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponReward$GashaponItem _$GashaponReward$GashaponItemFromJson(
        Map<String, dynamic> json) =>
    GashaponReward$GashaponItem(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$GashaponReward$GashaponItemToJson(
        GashaponReward$GashaponItem instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponReward$GashaponMachine _$GashaponReward$GashaponMachineFromJson(
        Map<String, dynamic> json) =>
    GashaponReward$GashaponMachine(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$GashaponReward$GashaponMachineToJson(
        GashaponReward$GashaponMachine instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponRewardPublicView$GashaponItem
    _$GashaponRewardPublicView$GashaponItemFromJson(
            Map<String, dynamic> json) =>
        GashaponRewardPublicView$GashaponItem(
          attr: json['attr'] as String,
        );

Map<String, dynamic> _$GashaponRewardPublicView$GashaponItemToJson(
        GashaponRewardPublicView$GashaponItem instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

GashaponRewardPublicView$GashaponMachine
    _$GashaponRewardPublicView$GashaponMachineFromJson(
            Map<String, dynamic> json) =>
        GashaponRewardPublicView$GashaponMachine(
          attr: json['attr'] as String,
        );

Map<String, dynamic> _$GashaponRewardPublicView$GashaponMachineToJson(
        GashaponRewardPublicView$GashaponMachine instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Popup$CreatedBy _$Popup$CreatedByFromJson(Map<String, dynamic> json) =>
    Popup$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Popup$CreatedByToJson(Popup$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Popup$UpdatedBy _$Popup$UpdatedByFromJson(Map<String, dynamic> json) =>
    Popup$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Popup$UpdatedByToJson(Popup$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Shop$CreatedBy _$Shop$CreatedByFromJson(Map<String, dynamic> json) =>
    Shop$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Shop$CreatedByToJson(Shop$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Shop$UpdatedBy _$Shop$UpdatedByFromJson(Map<String, dynamic> json) =>
    Shop$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Shop$UpdatedByToJson(Shop$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ShopItem$Shop _$ShopItem$ShopFromJson(Map<String, dynamic> json) =>
    ShopItem$Shop(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopItem$ShopToJson(ShopItem$Shop instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ShopItem$CreatedBy _$ShopItem$CreatedByFromJson(Map<String, dynamic> json) =>
    ShopItem$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopItem$CreatedByToJson(ShopItem$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ShopItem$UpdatedBy _$ShopItem$UpdatedByFromJson(Map<String, dynamic> json) =>
    ShopItem$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopItem$UpdatedByToJson(ShopItem$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ShopUserRole$BackOfficeUser _$ShopUserRole$BackOfficeUserFromJson(
        Map<String, dynamic> json) =>
    ShopUserRole$BackOfficeUser(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopUserRole$BackOfficeUserToJson(
        ShopUserRole$BackOfficeUser instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ShopWithRoles$CreatedBy _$ShopWithRoles$CreatedByFromJson(
        Map<String, dynamic> json) =>
    ShopWithRoles$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopWithRoles$CreatedByToJson(
        ShopWithRoles$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

ShopWithRoles$UpdatedBy _$ShopWithRoles$UpdatedByFromJson(
        Map<String, dynamic> json) =>
    ShopWithRoles$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$ShopWithRoles$UpdatedByToJson(
        ShopWithRoles$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

StepMission$CreatedBy _$StepMission$CreatedByFromJson(
        Map<String, dynamic> json) =>
    StepMission$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$StepMission$CreatedByToJson(
        StepMission$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

StepMission$UpdatedBy _$StepMission$UpdatedByFromJson(
        Map<String, dynamic> json) =>
    StepMission$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$StepMission$UpdatedByToJson(
        StepMission$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Tag$CreatedBy _$Tag$CreatedByFromJson(Map<String, dynamic> json) =>
    Tag$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Tag$CreatedByToJson(Tag$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

Tag$UpdatedBy _$Tag$UpdatedByFromJson(Map<String, dynamic> json) =>
    Tag$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$Tag$UpdatedByToJson(Tag$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

TermAndCondition$CreatedBy _$TermAndCondition$CreatedByFromJson(
        Map<String, dynamic> json) =>
    TermAndCondition$CreatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$TermAndCondition$CreatedByToJson(
        TermAndCondition$CreatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

TermAndCondition$UpdatedBy _$TermAndCondition$UpdatedByFromJson(
        Map<String, dynamic> json) =>
    TermAndCondition$UpdatedBy(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$TermAndCondition$UpdatedByToJson(
        TermAndCondition$UpdatedBy instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserChallengeProgressPublicView$User
    _$UserChallengeProgressPublicView$UserFromJson(Map<String, dynamic> json) =>
        UserChallengeProgressPublicView$User(
          attr: json['attr'] as String,
        );

Map<String, dynamic> _$UserChallengeProgressPublicView$UserToJson(
        UserChallengeProgressPublicView$User instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserGashaponReward$User _$UserGashaponReward$UserFromJson(
        Map<String, dynamic> json) =>
    UserGashaponReward$User(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UserGashaponReward$UserToJson(
        UserGashaponReward$User instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserGashaponReward$GashaponReward _$UserGashaponReward$GashaponRewardFromJson(
        Map<String, dynamic> json) =>
    UserGashaponReward$GashaponReward(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UserGashaponReward$GashaponRewardToJson(
        UserGashaponReward$GashaponReward instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserGashaponReward$GashaponMachine _$UserGashaponReward$GashaponMachineFromJson(
        Map<String, dynamic> json) =>
    UserGashaponReward$GashaponMachine(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UserGashaponReward$GashaponMachineToJson(
        UserGashaponReward$GashaponMachine instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserShopItem$User _$UserShopItem$UserFromJson(Map<String, dynamic> json) =>
    UserShopItem$User(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UserShopItem$UserToJson(UserShopItem$User instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserShopItem$Shop _$UserShopItem$ShopFromJson(Map<String, dynamic> json) =>
    UserShopItem$Shop(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UserShopItem$ShopToJson(UserShopItem$Shop instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };

UserShopItem$ShopItem _$UserShopItem$ShopItemFromJson(
        Map<String, dynamic> json) =>
    UserShopItem$ShopItem(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$UserShopItem$ShopItemToJson(
        UserShopItem$ShopItem instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };
