import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Logic kiểm tra đăng nhập ở đây
    // final authService = Get.find<AuthService>();
    // return authService.isLoggedIn ? null : const RouteSettings(name: AppRoutes.LOGIN);
    return null; // Tạm thời bỏ qua
  }
}
