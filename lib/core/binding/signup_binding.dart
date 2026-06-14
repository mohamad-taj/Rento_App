import 'package:flutter_application_project/controller/signup_controller.dart';
import 'package:get/get.dart';

class SignUpBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController>(() => SignUpController() , fenix: true);
  }
}
