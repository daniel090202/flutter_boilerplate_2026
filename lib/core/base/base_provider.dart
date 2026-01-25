import 'package:get/get.dart';
import '../../data/providers/remote/api_constants.dart';

abstract class BaseProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = ApiConstants.baseUrl;
    
    // Authenticator, Interceptors...
    httpClient.addRequestModifier<dynamic>((request) {
      // request.headers['Authorization'] = 'Bearer ...';
      return request;
    });

    super.onInit();
  }
}
