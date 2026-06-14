import 'package:flutter_application_project/controller/login_page_controller.dart';
import 'package:get/get.dart';

class LoginBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController() , fenix: true );
  }
}
