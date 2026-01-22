import 'package:get/get.dart';

abstract class BaseController extends GetxController {
  final isLoading = false.obs;

  void showLoading() => isLoading.value = true;
  void hideLoading() => isLoading.value = false;
}
