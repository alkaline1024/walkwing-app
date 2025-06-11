import 'package:get/get.dart';
import 'package:walkwing/app/bindings/counter_binding.dart';
import 'package:walkwing/app/bindings/home_binding.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/pages/counter/page.dart';
import 'package:walkwing/app/ui/pages/home_page/home_page.dart';
import 'package:walkwing/app/ui/pages/unknown_route_page/unknown_route_page.dart';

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
  ];
}
