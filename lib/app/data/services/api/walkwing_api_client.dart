import 'package:chopper/chopper.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
// import 'services/api_service.dart';

/// Singleton client for Walkwingapi using Chopper.
class WalkwingApiClient {
  factory WalkwingApiClient({
    List<Interceptor>? interceptors,
    Converter? converter,
    Authenticator? authenticator,
    ErrorConverter? errorConverter,
    List<ChopperService>? apis,
  }) {
    _instance._configure(
      interceptors: interceptors,
      converter: converter,
      authenticator: authenticator,
      errorConverter: errorConverter,
      apis: apis,
    );
    return _instance;
  }

  WalkwingApiClient._internal();
  static final WalkwingApiClient _instance = WalkwingApiClient._internal();

  late ChopperClient client;
  late Walkwingapi api;
  // Add more API properties here as needed for multi-API support

  bool _configured = false;
  void _configure({
    List<Interceptor>? interceptors,
    Converter? converter,
    Authenticator? authenticator,
    ErrorConverter? errorConverter,
    List<ChopperService>? apis,
  }) {
    if (_configured) return;
    api = Walkwingapi.create(
      baseUrl: Uri.parse(AppInformation.apiURI),
      converter: converter,
      interceptors: interceptors,
      authenticator: authenticator,
      errorConverter: errorConverter,
    );
    client = api.client;
    _configured = true;
  }
}
