import 'package:flutter/material.dart';
import 'package:form_builder_validators/localization/l10n.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/services/locale_service.dart';
import 'package:walkwing/app/data/services/theme_service.dart';
import 'package:walkwing/app/routes/app_pages.dart';
import 'package:walkwing/app/routes/app_routes.dart';
import 'package:walkwing/app/ui/layouts/main/main_layout.dart';
import 'package:walkwing/app/ui/theme/new_theme.dart';
import 'package:walkwing/l10n/l10n.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (_, __) {
        return GetMaterialApp(
          title: 'Walkwing',
          debugShowCheckedModeBanner: false,
          theme: WalkWingTheme.darkTheme,
          darkTheme: WalkWingTheme.darkTheme,
          themeMode: ThemeService.instance.themeMode,
          locale: LocaleService.instance.locale,
          fallbackLocale: const Locale('en'),
          initialRoute: AppRoutes.LOGIN,
          unknownRoute: AppPages.unknownRoutePage,
          localizationsDelegates: const [
            ...AppLocalizations.localizationsDelegates,
            FormBuilderLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          getPages: AppPages.pages,
          builder: (_, child) {
            return Scaffold(body: child);
          },
        );
      },
      //! Must change it to true if you want to use the ScreenUtil
      designSize: const Size(375, 812),
    );
  }
}
