import 'package:get/get.dart';

class AuthService extends GetxService {
  Future<void> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    
    if (email == 'test' && password == '123456') {
      Get.snackbar('Success', 'Login Success');
    } else {
      Get.snackbar('Error', 'Invalid credentials');
      throw Exception('Invalid credentials');
    }
  }
}
