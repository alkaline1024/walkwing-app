import 'package:chopper/chopper.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

class WalkwingApiClient {
  WalkwingApiClient({
    List<Interceptor>? interceptors,
    Converter? converter,
    Authenticator? authenticator,
    ErrorConverter? errorConverter,
  }) {
    api = Walkwingapi.create(
      baseUrl: Uri.parse(AppInformation.apiURI),
      converter: converter,
      interceptors: interceptors,
      authenticator: authenticator,
      errorConverter: errorConverter,
    );
    client = api.client;
  }
  late final ChopperClient client;
  late final Walkwingapi api;
}
