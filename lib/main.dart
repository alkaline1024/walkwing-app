import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walkwing/l10n/l10n.dart';
import 'package:walkwing/ui/counter/widgets/counter_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        useMaterial3: true,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const CounterScreen(),
    );
  }
}
