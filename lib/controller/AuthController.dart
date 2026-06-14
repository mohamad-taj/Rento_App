import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_logout.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  late ApiCall _apiService;
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _apiService = ApiCall(whathappens());
  }

  Future<void> logout() async {
    try {
      model_logout response = await _apiService.logout({});

      print(response.message);

      await box.erase();

      Get.offAllNamed('/');

    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل تسجيل الخروج',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
