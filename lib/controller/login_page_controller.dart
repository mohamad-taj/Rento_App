import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/core/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:dio/dio.dart';

class LoginController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();

  late ApiCall apiCall;
  final box = GetStorage();
  Services services = Get.find();

  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    apiCall = ApiCall(whathappens());
  }

  void submit() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      Map<String, dynamic> loginData = {
        "phone_number": phone.text,
        "password": password.text,
      };

      final response = await apiCall.login(loginData);

      String userStatus = response.user?.status?.toString().toLowerCase() ?? "";

      if (userStatus == "approved") {
        if (response.token != null) {
          await box.write('token', response.token);

          services.sharedPref!.setString("Step", "1");

          Get.offAllNamed("/MainPage");

          Get.snackbar("نجاح", "أهلاً بكِ ${response.user?.firstName}");
        }
      } else {
        Get.snackbar(
          "تنبيه",
          "حسابك قيد المراجعة، يرجى انتظار موافقة الإدارة",
          backgroundColor: Colors.orangeAccent,
          colorText: Colors.white,
        );
      }

      // ignore: unused_catch_clause
    } on DioException catch (e) {
      Get.snackbar("فشل", "تأكد من البيانات أو الاتصال",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }



  @override
  void onClose() {
    phone.dispose();
    password.dispose();
    super.onClose();
  }
}
