import 'package:get/get.dart';
import 'package:walkwing/app/bindings/counter_binding.dart';
import 'package:walkwing/app/bindings/home_binding.dart';
import 'package:walkwing/app/bindings/username_login_binding.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/auth/login_option_page.dart';
import 'package:walkwing/app/ui/pages/auth/username_login_page.dart';
import 'package:walkwing/app/ui/pages/counter/counter_page.dart';
import 'package:walkwing/app/ui/pages/home/home_page.dart';
import 'package:walkwing/app/ui/pages/intro/intro_page.dart';
import 'package:walkwing/app/ui/pages/unknown_route/unknown_route_page.dart';

const _defaultTransition = Transition.native;

class AppPages {
  static final unknownRoutePage = GetPage<dynamic>(
    name: AppRoutes.UNKNOWN,
    page: () => const UnknownRoutePage(),
    transition: _defaultTransition,
  );

  static final List<GetPage<dynamic>> pages = [
    unknownRoutePage,
    GetPage(
      name: AppRoutes.LOGIN_OPTION,
      page: () => const LoginOptionPage(),
      // binding: CounterBinding(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.USERNAME_LOGIN,
      page: UsernameLoginPage.new,
      binding: UsernameLoginBinding(),
      transition: _defaultTransition,
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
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
      transition: _defaultTransition,
    ),
  ];
}
