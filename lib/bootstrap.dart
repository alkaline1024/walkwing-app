import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/services/dependency_injection.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  await dotenv.load();
  // Setup GetX error handling
  Get.config(
    enableLog: true,
    logWriterCallback: (String text, {bool isError = false}) {
      if (isError) {
        log('GetX Error: $text');
      } else {
        log('GetX Log: $text');
      }
    },
  );

  WidgetsFlutterBinding.ensureInitialized();
  await DependecyInjection.init();

  runApp(await builder());
}
