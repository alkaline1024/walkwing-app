import 'dart:developer';

import 'package:logger/logger.dart';
import 'package:walkwing/app/config/app_information.dart';

Logger get logger => Log.instance;

class Log extends Logger {
  Log._()
      : super(
          level: AppInformation.logLevel,
          output: DeveloperConsoleOutput(),
          filter: ProductionFilter(), // or use any other filter
        );
  static final instance = Log._();
}

// Workaround to fix a flutter bug on IOS where ANSI is broken
class DeveloperConsoleOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    final buffer = StringBuffer();
    event.lines.forEach(buffer.writeln);
    log(buffer.toString());
  }
}
