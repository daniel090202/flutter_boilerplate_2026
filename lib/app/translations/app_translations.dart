import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'hello': 'Hello',
          'login': 'Login',
          'register': 'Register',
        },
        'vi_VN': {
          'hello': 'Xin chào',
          'login': 'Đăng nhập',
          'register': 'Đăng ký',
        },
      };
}
