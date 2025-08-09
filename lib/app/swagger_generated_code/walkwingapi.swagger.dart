// ignore_for_file: type=lint

import 'package:json_annotation/json_annotation.dart';
import 'package:json_annotation/json_annotation.dart' as json;
import 'package:collection/collection.dart';
import 'dart:convert';

import 'walkwingapi.models.swagger.dart';
import 'package:chopper/chopper.dart';

import 'client_mapping.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:http/http.dart' show MultipartFile;
import 'package:chopper/chopper.dart' as chopper;
import 'walkwingapi.enums.swagger.dart' as enums;
export 'walkwingapi.enums.swagger.dart';
export 'walkwingapi.models.swagger.dart';

part 'walkwingapi.swagger.chopper.dart';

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

  ///Get Published Shops
  ///@param name
  ///@param category
  Future<chopper.Response<List<ShopPublicView>>> apiV1ShopsGet({
    String? name,
    String? category,
  }) {
    generatedMapping.putIfAbsent(
      ShopPublicView,
      () => ShopPublicView.fromJsonFactory,
    );

    return _apiV1ShopsGet(name: name, category: category);
  }

  ///Get Published Shops
  ///@param name
  ///@param category
  @GET(path: '/api/v1/shops')
  Future<chopper.Response<List<ShopPublicView>>> _apiV1ShopsGet({
    @Query('name') String? name,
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
  Future<chopper.Response<List<HighlightPublicView>>> apiV1HighlightsGet() {
    generatedMapping.putIfAbsent(
      HighlightPublicView,
      () => HighlightPublicView.fromJsonFactory,
    );

    return _apiV1HighlightsGet();
  }

  ///Get Highlight
  @GET(path: '/api/v1/highlights')
  Future<chopper.Response<List<HighlightPublicView>>> _apiV1HighlightsGet();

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
  ///@param started_date
  ///@param ended_date
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageWalletTransaction>>
  apiV1WalletsWalletIdTransactionsGet({
    required String? walletId,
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
      startedDate: startedDate,
      endedDate: endedDate,
      page: page,
      size: size,
    );
  }

  ///Get Wallet Transactions
  ///@param wallet_id
  ///@param started_date
  ///@param ended_date
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/wallets/{wallet_id}/transactions')
  Future<chopper.Response<CustomizedPageWalletTransaction>>
  _apiV1WalletsWalletIdTransactionsGet({
    @Path('wallet_id') required String? walletId,
    @Query('started_date') String? startedDate,
    @Query('ended_date') String? endedDate,
    @Query('page') int? page,
    @Query('size') int? size,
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

  ///Get Shops
  ///@param order_by
  ///@param name
  ///@param category
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageShop>> apiV1BackOfficeShopsGet({
    String? orderBy,
    String? name,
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
      category: category,
      page: page,
      size: size,
    );
  }

  ///Get Shops
  ///@param order_by
  ///@param name
  ///@param category
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/shops')
  Future<chopper.Response<CustomizedPageShop>> _apiV1BackOfficeShopsGet({
    @Query('order_by') String? orderBy,
    @Query('name') String? name,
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
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageShopItem>>
  apiV1BackOfficeShopsShopIdShopItemsGet({
    required String? shopId,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageShopItem,
      () => CustomizedPageShopItem.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopItemsGet(
      shopId: shopId,
      page: page,
      size: size,
    );
  }

  ///Get Shop Items
  ///@param shop_id
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-items')
  Future<chopper.Response<CustomizedPageShopItem>>
  _apiV1BackOfficeShopsShopIdShopItemsGet({
    @Path('shop_id') required String? shopId,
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
  ///@param username
  ///@param shop_item_id
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserShopItem>>
  apiV1BackOfficeShopsShopIdUserShopItemsGet({
    required String? shopId,
    String? orderBy,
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
      username: username,
      shopItemId: shopItemId,
      page: page,
      size: size,
    );
  }

  ///Get User Shop Items
  ///@param shop_id
  ///@param order_by
  ///@param username
  ///@param shop_item_id
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/shops/{shop_id}/user-shop-items')
  Future<chopper.Response<CustomizedPageUserShopItem>>
  _apiV1BackOfficeShopsShopIdUserShopItemsGet({
    @Path('shop_id') required String? shopId,
    @Query('order_by') String? orderBy,
    @Query('username') String? username,
    @Query('shop_item_id') String? shopItemId,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Get Shop User Roles
  ///@param shop_id
  Future<chopper.Response<List<ShopUserRole>>>
  apiV1BackOfficeShopsShopIdShopUserRolesGet({required String? shopId}) {
    generatedMapping.putIfAbsent(
      ShopUserRole,
      () => ShopUserRole.fromJsonFactory,
    );

    return _apiV1BackOfficeShopsShopIdShopUserRolesGet(shopId: shopId);
  }

  ///Get Shop User Roles
  ///@param shop_id
  @GET(path: '/api/v1/back-office/shops/{shop_id}/shop-user-roles')
  Future<chopper.Response<List<ShopUserRole>>>
  _apiV1BackOfficeShopsShopIdShopUserRolesGet({
    @Path('shop_id') required String? shopId,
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

  ///Get Users
  ///@param first_name
  ///@param last_name
  ///@param email
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUser>> apiV1BackOfficeUsersGet({
    String? firstName,
    String? lastName,
    String? email,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUser,
      () => CustomizedPageUser.fromJsonFactory,
    );

    return _apiV1BackOfficeUsersGet(
      firstName: firstName,
      lastName: lastName,
      email: email,
      page: page,
      size: size,
    );
  }

  ///Get Users
  ///@param first_name
  ///@param last_name
  ///@param email
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/users')
  Future<chopper.Response<CustomizedPageUser>> _apiV1BackOfficeUsersGet({
    @Query('first_name') String? firstName,
    @Query('last_name') String? lastName,
    @Query('email') String? email,
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Create User
  Future<chopper.Response<User>> apiV1BackOfficeUsersPost({
    required CreateUserInfo? body,
  }) {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1BackOfficeUsersPost(body: body);
  }

  ///Create User
  @POST(path: '/api/v1/back-office/users', optionalBody: true)
  Future<chopper.Response<User>> _apiV1BackOfficeUsersPost({
    @Body() required CreateUserInfo? body,
  });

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
  Future<chopper.Response<UpdateUserInfo>> apiV1BackOfficeUsersUserIdPut({
    required String? userId,
    required UpdateUserInfo? body,
  }) {
    generatedMapping.putIfAbsent(
      UpdateUserInfo,
      () => UpdateUserInfo.fromJsonFactory,
    );

    return _apiV1BackOfficeUsersUserIdPut(userId: userId, body: body);
  }

  ///Update User
  ///@param user_id
  @PUT(path: '/api/v1/back-office/users/{user_id}', optionalBody: true)
  Future<chopper.Response<UpdateUserInfo>> _apiV1BackOfficeUsersUserIdPut({
    @Path('user_id') required String? userId,
    @Body() required UpdateUserInfo? body,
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

  ///Get Gashapon Machines
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageGashaponMachine>>
  apiV1BackOfficeGashaponMachinesGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageGashaponMachine,
      () => CustomizedPageGashaponMachine.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGet(page: page, size: size);
  }

  ///Get Gashapon Machines
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/gashapon-machines')
  Future<chopper.Response<CustomizedPageGashaponMachine>>
  _apiV1BackOfficeGashaponMachinesGet({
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
  Future<chopper.Response<List<GashaponReward>>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponReward,
      () => GashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Gashapon Rewards
  ///@param gashapon_machine_id
  @GET(
    path:
        '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}/gashapon-rewards',
  )
  Future<chopper.Response<List<GashaponReward>>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Create Gashapon Reward
  ///@param gashapon_machine_id
  Future<chopper.Response<GashaponReward>>
  apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsPost({
    required String? gashaponMachineId,
    required CreateGashaponReward? body,
  }) {
    generatedMapping.putIfAbsent(
      GashaponReward,
      () => GashaponReward.fromJsonFactory,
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
  Future<chopper.Response<GashaponReward>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsPost({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
    @Body() required CreateGashaponReward? body,
  });

  ///Get Gashapon Rewards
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

  ///Get Gashapon Rewards
  ///@param gashapon_machine_id
  @GET(
    path:
        '/api/v1/back-office/gashapon-machines/{gashapon_machine_id}/gashapon-rewards/list',
  )
  Future<chopper.Response<List<GashaponReward>>>
  _apiV1BackOfficeGashaponMachinesGashaponMachineIdGashaponRewardsListGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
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

  ///Get Gashapon Items
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageGashaponItem>>
  apiV1BackOfficeGashaponItemsGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageGashaponItem,
      () => CustomizedPageGashaponItem.fromJsonFactory,
    );

    return _apiV1BackOfficeGashaponItemsGet(page: page, size: size);
  }

  ///Get Gashapon Items
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/gashapon-items')
  Future<chopper.Response<CustomizedPageGashaponItem>>
  _apiV1BackOfficeGashaponItemsGet({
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

  ///Get Back Office Users
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageBackOfficeUser>>
  apiV1BackOfficeBackOfficeUsersGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageBackOfficeUser,
      () => CustomizedPageBackOfficeUser.fromJsonFactory,
    );

    return _apiV1BackOfficeBackOfficeUsersGet(page: page, size: size);
  }

  ///Get Back Office Users
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/back-office-users')
  Future<chopper.Response<CustomizedPageBackOfficeUser>>
  _apiV1BackOfficeBackOfficeUsersGet({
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

  ///Get User Gashapon Rewards
  ///@param shipping_info_exists
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserGashaponReward>>
  apiV1BackOfficeUserGashaponRewardsGet({
    bool? shippingInfoExists,
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserGashaponReward,
      () => CustomizedPageUserGashaponReward.fromJsonFactory,
    );

    return _apiV1BackOfficeUserGashaponRewardsGet(
      shippingInfoExists: shippingInfoExists,
      page: page,
      size: size,
    );
  }

  ///Get User Gashapon Rewards
  ///@param shipping_info_exists
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/user-gashapon-rewards')
  Future<chopper.Response<CustomizedPageUserGashaponReward>>
  _apiV1BackOfficeUserGashaponRewardsGet({
    @Query('shipping_info_exists') bool? shippingInfoExists,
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

  ///Get Challenges
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageChallenge>>
  apiV1BackOfficeChallengesGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageChallenge,
      () => CustomizedPageChallenge.fromJsonFactory,
    );

    return _apiV1BackOfficeChallengesGet(page: page, size: size);
  }

  ///Get Challenges
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/back-office/challenges')
  Future<chopper.Response<CustomizedPageChallenge>>
  _apiV1BackOfficeChallengesGet({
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

  ///Auth Google Mobile
  Future<chopper.Response<SignInResponse>> apiV1AuthSignInGoogleMobilePost({
    required GoogleMobileSignIn? body,
  }) {
    generatedMapping.putIfAbsent(
      SignInResponse,
      () => SignInResponse.fromJsonFactory,
    );

    return _apiV1AuthSignInGoogleMobilePost(body: body);
  }

  ///Auth Google Mobile
  @POST(path: '/api/v1/auth/sign-in/google/mobile', optionalBody: true)
  Future<chopper.Response<SignInResponse>> _apiV1AuthSignInGoogleMobilePost({
    @Body() required GoogleMobileSignIn? body,
  });

  ///Get Me
  Future<chopper.Response<User>> apiV1AuthMeGet() {
    generatedMapping.putIfAbsent(User, () => User.fromJsonFactory);

    return _apiV1AuthMeGet();
  }

  ///Get Me
  @GET(path: '/api/v1/auth/me')
  Future<chopper.Response<User>> _apiV1AuthMeGet();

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

  ///Get User Shop Items
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserShopItem>> apiV1UserShopItemsGet({
    int? page,
    int? size,
  }) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserShopItem,
      () => CustomizedPageUserShopItem.fromJsonFactory,
    );

    return _apiV1UserShopItemsGet(page: page, size: size);
  }

  ///Get User Shop Items
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/user-shop-items')
  Future<chopper.Response<CustomizedPageUserShopItem>> _apiV1UserShopItemsGet({
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Self Redeem
  ///@param user_shop_item_id
  Future<chopper.Response<UserShopItem>>
  apiV1UserShopItemsUserShopItemIdRedeemPost({
    required String? userShopItemId,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItem,
      () => UserShopItem.fromJsonFactory,
    );

    return _apiV1UserShopItemsUserShopItemIdRedeemPost(
      userShopItemId: userShopItemId,
    );
  }

  ///Self Redeem
  ///@param user_shop_item_id
  @POST(
    path: '/api/v1/user-shop-items/{user_shop_item_id}/redeem',
    optionalBody: true,
  )
  Future<chopper.Response<UserShopItem>>
  _apiV1UserShopItemsUserShopItemIdRedeemPost({
    @Path('user_shop_item_id') required String? userShopItemId,
  });

  ///Get Published Gashapon Machines
  Future<chopper.Response<List<GashaponMachinePublicView>>>
  apiV1GashaponMachinesGet() {
    generatedMapping.putIfAbsent(
      GashaponMachinePublicView,
      () => GashaponMachinePublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGet();
  }

  ///Get Published Gashapon Machines
  @GET(path: '/api/v1/gashapon-machines')
  Future<chopper.Response<List<GashaponMachinePublicView>>>
  _apiV1GashaponMachinesGet();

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
  Future<chopper.Response<List<GashaponRewardPublicView>>>
  apiV1GashaponMachinesGashaponMachineIdRewardsGet({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      GashaponRewardPublicView,
      () => GashaponRewardPublicView.fromJsonFactory,
    );

    return _apiV1GashaponMachinesGashaponMachineIdRewardsGet(
      gashaponMachineId: gashaponMachineId,
    );
  }

  ///Get Gashapon Machine Rewards
  ///@param gashapon_machine_id
  @GET(path: '/api/v1/gashapon-machines/{gashapon_machine_id}/rewards')
  Future<chopper.Response<List<GashaponRewardPublicView>>>
  _apiV1GashaponMachinesGashaponMachineIdRewardsGet({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
  });

  ///Purchase Gashapon Machine
  ///@param gashapon_machine_id
  Future<chopper.Response<UserGashaponReward>>
  apiV1GashaponMachinesGashaponMachineIdPurchasePost({
    required String? gashaponMachineId,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponReward,
      () => UserGashaponReward.fromJsonFactory,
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
  Future<chopper.Response<UserGashaponReward>>
  _apiV1GashaponMachinesGashaponMachineIdPurchasePost({
    @Path('gashapon_machine_id') required String? gashaponMachineId,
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

  ///Get User Gashapon Rewards
  ///@param page Page number
  ///@param size
  Future<chopper.Response<CustomizedPageUserGashaponReward>>
  apiV1UserGashaponRewardsGet({int? page, int? size}) {
    generatedMapping.putIfAbsent(
      CustomizedPageUserGashaponReward,
      () => CustomizedPageUserGashaponReward.fromJsonFactory,
    );

    return _apiV1UserGashaponRewardsGet(page: page, size: size);
  }

  ///Get User Gashapon Rewards
  ///@param page Page number
  ///@param size
  @GET(path: '/api/v1/user-gashapon-rewards')
  Future<chopper.Response<CustomizedPageUserGashaponReward>>
  _apiV1UserGashaponRewardsGet({
    @Query('page') int? page,
    @Query('size') int? size,
  });

  ///Self Redeem
  ///@param user_gashapon_reward_id
  Future<chopper.Response<UserGashaponReward>>
  apiV1UserGashaponRewardsUserGashaponRewardIdRedeemPost({
    required String? userGashaponRewardId,
    required Object? body,
  }) {
    generatedMapping.putIfAbsent(
      UserGashaponReward,
      () => UserGashaponReward.fromJsonFactory,
    );

    return _apiV1UserGashaponRewardsUserGashaponRewardIdRedeemPost(
      userGashaponRewardId: userGashaponRewardId,
      body: body,
    );
  }

  ///Self Redeem
  ///@param user_gashapon_reward_id
  @POST(
    path: '/api/v1/user-gashapon-rewards/{user_gashapon_reward_id}/redeem',
    optionalBody: true,
  )
  Future<chopper.Response<UserGashaponReward>>
  _apiV1UserGashaponRewardsUserGashaponRewardIdRedeemPost({
    @Path('user_gashapon_reward_id') required String? userGashaponRewardId,
    @Body() required Object? body,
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
  Future<chopper.Response<ChallengePublicView>> apiV1ChallengesChallengeIdGet({
    required String? challengeId,
  }) {
    generatedMapping.putIfAbsent(
      ChallengePublicView,
      () => ChallengePublicView.fromJsonFactory,
    );

    return _apiV1ChallengesChallengeIdGet(challengeId: challengeId);
  }

  ///Get Published Challenge By Id
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}')
  Future<chopper.Response<ChallengePublicView>> _apiV1ChallengesChallengeIdGet({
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
  Future<chopper.Response> apiV1ChallengesChallengeIdLeaderboardGet({
    required String? challengeId,
  }) {
    return _apiV1ChallengesChallengeIdLeaderboardGet(challengeId: challengeId);
  }

  ///Get Challenge Leaderboard
  ///@param challenge_id
  @GET(path: '/api/v1/challenges/{challenge_id}/leaderboard')
  Future<chopper.Response> _apiV1ChallengesChallengeIdLeaderboardGet({
    @Path('challenge_id') required String? challengeId,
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
  Future<chopper.Response<UserShopItem>> apiV1ShopItemsShopItemIdPurchasePost({
    required String? shopItemId,
  }) {
    generatedMapping.putIfAbsent(
      UserShopItem,
      () => UserShopItem.fromJsonFactory,
    );

    return _apiV1ShopItemsShopItemIdPurchasePost(shopItemId: shopItemId);
  }

  ///Purchase Shop Item
  ///@param shop_item_id
  @POST(path: '/api/v1/shop-items/{shop_item_id}/purchase', optionalBody: true)
  Future<chopper.Response<UserShopItem>> _apiV1ShopItemsShopItemIdPurchasePost({
    @Path('shop_item_id') required String? shopItemId,
  });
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
