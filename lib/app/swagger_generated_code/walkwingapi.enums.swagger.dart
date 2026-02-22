import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';

enum ActivityType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('challenge')
  challenge('challenge'),
  @JsonValue('campaign')
  campaign('campaign');

  final String? value;

  const ActivityType(this.value);
}

enum ActivityActivityStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('upcoming')
  upcoming('upcoming'),
  @JsonValue('ongoing')
  ongoing('ongoing'),
  @JsonValue('ended')
  ended('ended');

  final String? value;

  const ActivityActivityStatus(this.value);
}

enum ActivityCampaignMetaCampaignType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('mission_walk')
  missionWalk('mission_walk'),
  @JsonValue('trip_walk')
  tripWalk('trip_walk'),
  @JsonValue('city_walk')
  cityWalk('city_walk');

  final String? value;

  const ActivityCampaignMetaCampaignType(this.value);
}

enum BackOfficeUserRoles {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('admin')
  admin('admin'),
  @JsonValue('staff')
  staff('staff'),
  @JsonValue('shop_partner')
  shopPartner('shop_partner'),
  @JsonValue('user')
  user('user');

  final String? value;

  const BackOfficeUserRoles(this.value);
}

enum BannerPosition {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('1')
  value_1('1'),
  @JsonValue('2')
  value_2('2');

  final String? value;

  const BannerPosition(this.value);
}

enum BannerStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const BannerStatus(this.value);
}

enum CampaignCampaignType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('mission_walk')
  missionWalk('mission_walk'),
  @JsonValue('trip_walk')
  tripWalk('trip_walk'),
  @JsonValue('city_walk')
  cityWalk('city_walk');

  final String? value;

  const CampaignCampaignType(this.value);
}

enum CampaignCompleteCondition {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('all_missions')
  allMissions('all_missions'),
  @JsonValue('all_required_missions')
  allRequiredMissions('all_required_missions'),
  @JsonValue('minimum_completed_missions')
  minimumCompletedMissions('minimum_completed_missions');

  final String? value;

  const CampaignCompleteCondition(this.value);
}

enum CampaignStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CampaignStatus(this.value);
}

enum CampaignMissionMissionType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('scan_qr_code')
  scanQrCode('scan_qr_code'),
  @JsonValue('question')
  question('question');

  final String? value;

  const CampaignMissionMissionType(this.value);
}

enum CampaignMissionStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CampaignMissionStatus(this.value);
}

enum CampaignMissionPublicViewWithProgressMissionType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('scan_qr_code')
  scanQrCode('scan_qr_code'),
  @JsonValue('question')
  question('question');

  final String? value;

  const CampaignMissionPublicViewWithProgressMissionType(this.value);
}

enum CampaignMissionPublicViewWithProgressStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CampaignMissionPublicViewWithProgressStatus(this.value);
}

enum CampaignPublicViewWithMetaCampaignType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('mission_walk')
  missionWalk('mission_walk'),
  @JsonValue('trip_walk')
  tripWalk('trip_walk'),
  @JsonValue('city_walk')
  cityWalk('city_walk');

  final String? value;

  const CampaignPublicViewWithMetaCampaignType(this.value);
}

enum CampaignPublicViewWithMetaCompleteCondition {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('all_missions')
  allMissions('all_missions'),
  @JsonValue('all_required_missions')
  allRequiredMissions('all_required_missions'),
  @JsonValue('minimum_completed_missions')
  minimumCompletedMissions('minimum_completed_missions');

  final String? value;

  const CampaignPublicViewWithMetaCompleteCondition(this.value);
}

enum CampaignPublicViewWithMetaStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CampaignPublicViewWithMetaStatus(this.value);
}

enum CampaignTicketStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CampaignTicketStatus(this.value);
}

enum CampaignTicketPublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CampaignTicketPublicViewStatus(this.value);
}

enum CampaignUserRoleRoles {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('owner')
  owner('owner'),
  @JsonValue('manager')
  manager('manager'),
  @JsonValue('staff')
  staff('staff');

  final String? value;

  const CampaignUserRoleRoles(this.value);
}

enum ChallengeStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ChallengeStatus(this.value);
}

enum ChallengePublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ChallengePublicViewStatus(this.value);
}

enum ChallengeWithJoinedTeamStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ChallengeWithJoinedTeamStatus(this.value);
}

enum CreateBackOfficeUserInfoRoles {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('admin')
  admin('admin'),
  @JsonValue('staff')
  staff('staff'),
  @JsonValue('shop_partner')
  shopPartner('shop_partner'),
  @JsonValue('user')
  user('user');

  final String? value;

  const CreateBackOfficeUserInfoRoles(this.value);
}

enum CreateOrUpdateCampaignMissionMissionType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('scan_qr_code')
  scanQrCode('scan_qr_code'),
  @JsonValue('question')
  question('question');

  final String? value;

  const CreateOrUpdateCampaignMissionMissionType(this.value);
}

enum CreateOrUpdateCampaignMissionStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CreateOrUpdateCampaignMissionStatus(this.value);
}

enum CreateOrUpdateCampaignTicketStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CreateOrUpdateCampaignTicketStatus(this.value);
}

enum CreateOrUpdateCampaignUserRoleRoles {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('owner')
  owner('owner'),
  @JsonValue('manager')
  manager('manager'),
  @JsonValue('staff')
  staff('staff');

  final String? value;

  const CreateOrUpdateCampaignUserRoleRoles(this.value);
}

enum CreateOrUpdateHighlightHighlightType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('challenge')
  challenge('challenge'),
  @JsonValue('campaign')
  campaign('campaign');

  final String? value;

  const CreateOrUpdateHighlightHighlightType(this.value);
}

enum CreateOrUpdateHighlightStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CreateOrUpdateHighlightStatus(this.value);
}

enum CreateOrUpdateTagTagType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('profile')
  profile('profile'),
  @JsonValue('shop')
  shop('shop');

  final String? value;

  const CreateOrUpdateTagTagType(this.value);
}

enum CreateOrUpdateTagStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CreateOrUpdateTagStatus(this.value);
}

enum CreateOrUpdateUserCampaignTicketStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('active')
  active('active'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const CreateOrUpdateUserCampaignTicketStatus(this.value);
}

enum CreatePopupStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const CreatePopupStatus(this.value);
}

enum CreatePurchaseResponseStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('active')
  active('active'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const CreatePurchaseResponseStatus(this.value);
}

enum CreateShopUserRoleRole {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('admin')
  admin('admin'),
  @JsonValue('staff')
  staff('staff');

  final String? value;

  const CreateShopUserRoleRole(this.value);
}

enum EditShippingInfoStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('to_ship')
  toShip('to_ship'),
  @JsonValue('shipped')
  shipped('shipped'),
  @JsonValue('received')
  received('received');

  final String? value;

  const EditShippingInfoStatus(this.value);
}

enum GashaponItemItemType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('normal')
  normal('normal'),
  @JsonValue('badge')
  badge('badge');

  final String? value;

  const GashaponItemItemType(this.value);
}

enum GashaponItemItemFormat {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('physical')
  physical('physical'),
  @JsonValue('digital')
  digital('digital');

  final String? value;

  const GashaponItemItemFormat(this.value);
}

enum GashaponItemDeliveryMethod {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('none')
  none('none'),
  @JsonValue('shipping')
  shipping('shipping');

  final String? value;

  const GashaponItemDeliveryMethod(this.value);
}

enum GashaponItemPublicViewItemType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('normal')
  normal('normal'),
  @JsonValue('badge')
  badge('badge');

  final String? value;

  const GashaponItemPublicViewItemType(this.value);
}

enum GashaponItemPublicViewItemFormat {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('physical')
  physical('physical'),
  @JsonValue('digital')
  digital('digital');

  final String? value;

  const GashaponItemPublicViewItemFormat(this.value);
}

enum GashaponItemPublicViewDeliveryMethod {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('none')
  none('none'),
  @JsonValue('shipping')
  shipping('shipping');

  final String? value;

  const GashaponItemPublicViewDeliveryMethod(this.value);
}

enum GashaponMachineStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const GashaponMachineStatus(this.value);
}

enum GashaponMachinePublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const GashaponMachinePublicViewStatus(this.value);
}

enum HighlightHighlightType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('challenge')
  challenge('challenge'),
  @JsonValue('campaign')
  campaign('campaign');

  final String? value;

  const HighlightHighlightType(this.value);
}

enum HighlightStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const HighlightStatus(this.value);
}

enum HighlightPublicViewHighlightType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('challenge')
  challenge('challenge'),
  @JsonValue('campaign')
  campaign('campaign');

  final String? value;

  const HighlightPublicViewHighlightType(this.value);
}

enum HighlightPublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const HighlightPublicViewStatus(this.value);
}

enum IntroductionMediaType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('image')
  image('image'),
  @JsonValue('video')
  video('video');

  final String? value;

  const IntroductionMediaType(this.value);
}

enum IntroductionStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const IntroductionStatus(this.value);
}

enum PopupStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const PopupStatus(this.value);
}

enum PurchaseStatusResponseTicketStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('active')
  active('active'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const PurchaseStatusResponseTicketStatus(this.value);
}

enum PurchaseStatusResponsePaymentStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('success')
  success('success'),
  @JsonValue('failed')
  failed('failed'),
  @JsonValue('refunded')
  refunded('refunded');

  final String? value;

  const PurchaseStatusResponsePaymentStatus(this.value);
}

enum RedeemInfoMethod {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('scan')
  scan('scan'),
  @JsonValue('self_redeem')
  selfRedeem('self_redeem');

  final String? value;

  const RedeemInfoMethod(this.value);
}

enum RedeemWithScanType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('user_gashapon_rewards')
  userGashaponRewards('user_gashapon_rewards'),
  @JsonValue('user_shop_items')
  userShopItems('user_shop_items');

  final String? value;

  const RedeemWithScanType(this.value);
}

enum ShippingInfoStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('to_ship')
  toShip('to_ship'),
  @JsonValue('shipped')
  shipped('shipped'),
  @JsonValue('received')
  received('received');

  final String? value;

  const ShippingInfoStatus(this.value);
}

enum ShopCategories {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('food')
  food('food'),
  @JsonValue('tree')
  tree('tree'),
  @JsonValue('pet')
  pet('pet'),
  @JsonValue('general')
  general('general'),
  @JsonValue('technology')
  technology('technology');

  final String? value;

  const ShopCategories(this.value);
}

enum ShopStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ShopStatus(this.value);
}

enum ShopItemStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ShopItemStatus(this.value);
}

enum ShopItemPublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ShopItemPublicViewStatus(this.value);
}

enum ShopPublicViewCategories {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('food')
  food('food'),
  @JsonValue('tree')
  tree('tree'),
  @JsonValue('pet')
  pet('pet'),
  @JsonValue('general')
  general('general'),
  @JsonValue('technology')
  technology('technology');

  final String? value;

  const ShopPublicViewCategories(this.value);
}

enum ShopPublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ShopPublicViewStatus(this.value);
}

enum ShopUserRoleRole {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('admin')
  admin('admin'),
  @JsonValue('staff')
  staff('staff');

  final String? value;

  const ShopUserRoleRole(this.value);
}

enum ShopWithRolesCategories {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('food')
  food('food'),
  @JsonValue('tree')
  tree('tree'),
  @JsonValue('pet')
  pet('pet'),
  @JsonValue('general')
  general('general'),
  @JsonValue('technology')
  technology('technology');

  final String? value;

  const ShopWithRolesCategories(this.value);
}

enum ShopWithRolesStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const ShopWithRolesStatus(this.value);
}

enum ShopWithRolesRoles {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('admin')
  admin('admin'),
  @JsonValue('staff')
  staff('staff');

  final String? value;

  const ShopWithRolesRoles(this.value);
}

enum SocialMediaType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('email')
  email('email'),
  @JsonValue('phone')
  phone('phone'),
  @JsonValue('x')
  x('x'),
  @JsonValue('line')
  line('line'),
  @JsonValue('tiktok')
  tiktok('tiktok'),
  @JsonValue('facebook')
  facebook('facebook'),
  @JsonValue('instagram')
  instagram('instagram'),
  @JsonValue('website')
  website('website'),
  @JsonValue('other')
  other('other');

  final String? value;

  const SocialMediaType(this.value);
}

enum TagTagType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('profile')
  profile('profile'),
  @JsonValue('shop')
  shop('shop');

  final String? value;

  const TagTagType(this.value);
}

enum TagStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('draft')
  draft('draft'),
  @JsonValue('publish')
  publish('publish'),
  @JsonValue('disactive')
  disactive('disactive');

  final String? value;

  const TagStatus(this.value);
}

enum UpdateBackOfficeUserInfoRoles {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('admin')
  admin('admin'),
  @JsonValue('staff')
  staff('staff'),
  @JsonValue('shop_partner')
  shopPartner('shop_partner'),
  @JsonValue('user')
  user('user');

  final String? value;

  const UpdateBackOfficeUserInfoRoles(this.value);
}

enum UserCampaignProgressPublicViewJoinedType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('free')
  free('free'),
  @JsonValue('ticket')
  ticket('ticket');

  final String? value;

  const UserCampaignProgressPublicViewJoinedType(this.value);
}

enum UserCampaignTicketStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('active')
  active('active'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const UserCampaignTicketStatus(this.value);
}

enum UserCampaignTicketPublicViewStatus {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('pending')
  pending('pending'),
  @JsonValue('active')
  active('active'),
  @JsonValue('cancelled')
  cancelled('cancelled');

  final String? value;

  const UserCampaignTicketPublicViewStatus(this.value);
}

enum WalletTransactionTransactionType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('mint_step_transaction_point')
  mintStepTransactionPoint('mint_step_transaction_point'),
  @JsonValue('purchase_gashapon_machine')
  purchaseGashaponMachine('purchase_gashapon_machine'),
  @JsonValue('purchase_shop_item')
  purchaseShopItem('purchase_shop_item');

  final String? value;

  const WalletTransactionTransactionType(this.value);
}

enum ApiV1HighlightsGetHighlightType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('challenge')
  challenge('challenge'),
  @JsonValue('campaign')
  campaign('campaign');

  final String? value;

  const ApiV1HighlightsGetHighlightType(this.value);
}

enum ApiV1BackOfficeTagsGetTagType {
  @JsonValue(null)
  swaggerGeneratedUnknown(null),

  @JsonValue('profile')
  profile('profile'),
  @JsonValue('shop')
  shop('shop');

  final String? value;

  const ApiV1BackOfficeTagsGetTagType(this.value);
}
