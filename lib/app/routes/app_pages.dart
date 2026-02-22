import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/bindings/activity_binding.dart';
import 'package:walkwing/app/bindings/auth_binding.dart';
import 'package:walkwing/app/bindings/backpack_binding.dart';
import 'package:walkwing/app/bindings/campaign_binding.dart';
import 'package:walkwing/app/bindings/coin_history_binding.dart';
import 'package:walkwing/app/bindings/challenge_binding.dart';
import 'package:walkwing/app/bindings/counter_binding.dart';
import 'package:walkwing/app/bindings/edit_account_binding.dart';
import 'package:walkwing/app/bindings/edit_address_binding.dart';
import 'package:walkwing/app/bindings/gashapon_binding.dart';
import 'package:walkwing/app/bindings/history_binding.dart';
import 'package:walkwing/app/bindings/home_binding.dart';
import 'package:walkwing/app/bindings/intro_binding.dart';
import 'package:walkwing/app/bindings/language_settings_binding.dart';
import 'package:walkwing/app/bindings/notification_settings_binding.dart';
import 'package:walkwing/app/bindings/otp_binding.dart';
import 'package:walkwing/app/bindings/payment_binding.dart';
import 'package:walkwing/app/bindings/pdf_binding.dart';
import 'package:walkwing/app/bindings/settings_binding.dart';
import 'package:walkwing/app/bindings/shop_binding.dart';
import 'package:walkwing/app/bindings/stats_history_binding.dart';
import 'package:walkwing/app/bindings/terms_and_condition_binding.dart';
import 'package:walkwing/app/bindings/user_profile_binding.dart';
import 'package:walkwing/app/controllers/pdf_from_url_controller.dart';
import 'package:walkwing/app/middlewares/auth_guard.dart';
import 'package:walkwing/app/middlewares/check_logged_in.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/routes/transitions/no_fade_down_to_up.dart';
import 'package:walkwing/app/ui/pages/auth/forgot_password_page.dart';
import 'package:walkwing/app/ui/pages/auth/otp_page.dart';
import 'package:walkwing/app/ui/pages/auth/auth_page.dart';
import 'package:walkwing/app/ui/pages/backpack/backpack_item_detail_page.dart';
import 'package:walkwing/app/ui/pages/backpack/backpack_page.dart';
import 'package:walkwing/app/ui/pages/backpack/backpack_reward_detail_page.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_detail_page.dart';
import 'package:walkwing/app/ui/pages/activities/my_activity_page.dart';
import 'package:walkwing/app/ui/pages/campaign/user_campaign_ticket_page.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/campaign_missions_page.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/question_mission_page.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_missions/scan_qr_mission_page.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_page.dart';
import 'package:walkwing/app/ui/pages/campaign/campaign_tickets_page.dart';
import 'package:walkwing/app/ui/pages/challenge/challenge_detail_page.dart';
import 'package:walkwing/app/ui/pages/challenge/challenge_gashapon_page.dart';
import 'package:walkwing/app/ui/pages/challenge/challenge_leaderboard_page.dart';
import 'package:walkwing/app/ui/pages/challenge/challenge_page.dart';
import 'package:walkwing/app/ui/pages/challenge/select_team_page.dart';
import 'package:walkwing/app/ui/pages/coin_history/coin_history_page.dart';
import 'package:walkwing/app/ui/pages/stats_history/stats_history_page.dart';
import 'package:walkwing/app/ui/pages/counter/counter_page.dart';
import 'package:walkwing/app/ui/pages/gashapon/gashapon_machine_detail_page.dart';
import 'package:walkwing/app/ui/pages/gashapon/gashapon_machines_page.dart';
import 'package:walkwing/app/ui/pages/history/history_page.dart';
import 'package:walkwing/app/ui/pages/home/health_connect_page.dart';
import 'package:walkwing/app/ui/pages/home/home_page.dart';
import 'package:walkwing/app/ui/pages/intro/intro_page.dart';
import 'package:walkwing/app/ui/pages/payment/booking_success_page.dart';
import 'package:walkwing/app/ui/pages/payment/payment_page.dart';
import 'package:walkwing/app/ui/pages/pdf/pdf_from_url_page.dart';
import 'package:walkwing/app/ui/pages/profile/edit_account_page.dart';
import 'package:walkwing/app/ui/pages/profile/edit_address_page.dart';
import 'package:walkwing/app/ui/pages/profile/user_profile_page.dart';
import 'package:walkwing/app/ui/pages/settings/language_settings_page.dart';
import 'package:walkwing/app/ui/pages/settings/notification_settings_page.dart';
import 'package:walkwing/app/ui/pages/settings/terms_conditions_page.dart';
import 'package:walkwing/app/ui/pages/shop/shop_item_detail_page.dart';
import 'package:walkwing/app/ui/pages/shop/shop_items_page.dart';
import 'package:walkwing/app/ui/pages/shop/shop_page.dart';
import 'package:walkwing/app/ui/pages/unknown_route/unknown_route_page.dart';
import 'package:walkwing/app/ui/pages/settings/settings_page.dart';

class AppPages {
  static final unknownRoutePage = GetPage<dynamic>(
    name: AppRoutes.UNKNOWN,
    page: () => const UnknownRoutePage(),
    transition: _defaultTransition,
  );

  static final List<GetPage<dynamic>> pages = [
    unknownRoutePage,
    GetPage(
      name: AppRoutes.LOGIN,
      middlewares: [CheckLoggedIn()],
      page: AuthPage.new,
      binding: AuthBinding(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.REGISTER,
      middlewares: [CheckLoggedIn()],
      page: AuthPage.new,
      binding: AuthBinding(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.FORGOT_PASSWORD,
      middlewares: [CheckLoggedIn()],
      page: ForgotPasswordPage.new,
      binding: AuthBinding(),
      customTransition: NoFadeDownToUp(),
      curve: Curves.easeInOut,
      fullscreenDialog: true,
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.HEALTH_CONNECT,
      page: () => const HealthConnectPage(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.COUNTER,
      page: () => const CounterPage(),
      binding: CounterBinding(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.INTRO,
      page: () => const IntroPage(),
      binding: IntroBinding(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.HISTORY,
      page: () => const HistoryPage(),
      binding: HistoryBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.PDF_FROM_URL,
      page: PdfFromUrlPage.new,
      binding: PdfFromUrlBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.SHOP,
      page: () => const ShopPage(),
      binding: ShopBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.SHOP_ITEMS,
      page: () => const ShopItemsPage(),
      binding: ShopBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.SHOP_ITEM_DETAIL,
      page: () => const ShopItemDetailPage(),
      binding: ShopBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.BACKPACK,
      page: () => const BackpackPage(),
      binding: BackpackBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.BACKPACK_ITEM_DETAIL,
      page: () => const BackpackItemDetailPage(),
      binding: BackpackBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.BACKPACK_REWARD_DETAIL,
      page: () => const BackpackRewardDetailPage(),
      binding: BackpackBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.OTP,
      page: () => const OtpPage(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const UserProfilePage(),
      binding: UserProfileBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.LANGUAGE_SETTINGS,
      page: () => const LanguageSettingsPage(),
      binding: LanguageSettingsBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.NOTIFICATION_SETTINGS,
      page: () => const NotificationSettingsPage(),
      binding: NotificationSettingsBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.TERMS_CONDITIONS,
      page: () => const TermsConditionsPage(),
      binding: TermsAndConditionBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.EDIT_ACCOUNT,
      page: () => const EditAccountPage(),
      binding: EditAccountBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.EDIT_ADDRESS,
      page: () => const EditAddressPage(),
      binding: EditAddressBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.GASHAPON_MACHINES,
      page: () => const GashaponMachinesPage(),
      binding: GashaponBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.GASHAPON_MACHINE_DETAIL,
      page: () => const GashaponMachineDetailPage(),
      binding: GashaponBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CHALLENGE,
      page: () => const ChallengePage(),
      binding: ChallengeBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CHALLENGE_DETAIL,
      page: () => const ChallengeDetailPage(),
      binding: ChallengeBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CHALLENGE_LEADERBOARD,
      page: () => const ChallengeLeaderboardPage(),
      binding: ChallengeBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CHALLENGE_GASHAPON,
      page: () => const ChallengeGashaponPage(),
      binding: ChallengeBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.SELECT_TEAM,
      page: () => const SelectTeamPage(),
      binding: ChallengeBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.MY_ACTIVITIES,
      page: () => const MyActivityPage(),
      binding: ActivityBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.USER_CAMPAIGN_TICKET,
      page: () => const UserCampaignTicketPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CAMPAIGN,
      page: () => const CampaignPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CAMPAIGN_DETAIL,
      page: () => const CampaignDetailPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CAMPAIGN_TICKETS,
      page: () => const CampaignTicketsPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.CAMPAIGN_MISSIONS,
      page: () => const CampaignMissionsPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.SCAN_QR_MISSION,
      page: () => const ScanQrMissionPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.QUESTION_MISSION,
      page: () => const QuestionMissionPage(),
      binding: CampaignBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.PAYMENT,
      page: () => const PaymentPage(),
      binding: PaymentBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.BOOKING_SUCCESS,
      page: () => const BookingSuccessPage(),
      binding: PaymentBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.COIN_HISTORY,
      page: () => const CoinHistoryPage(),
      binding: CoinHistoryBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.STATS_HISTORY,
      page: () => const StatsHistoryPage(),
      binding: StatsHistoryBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
      middlewares: [AuthGuard()],
      transition: _defaultTransition,
    ),
  ];

  static const Transition _defaultTransition = Transition.fadeIn;
}
