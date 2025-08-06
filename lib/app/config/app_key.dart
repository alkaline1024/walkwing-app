import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppKey {
  static String get googleServerClientId =>
      dotenv.get('GOOGLE_SERVER_CLIENT_ID');
}
