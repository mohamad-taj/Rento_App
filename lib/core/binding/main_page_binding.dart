import 'package:flutter_application_project/controller/main_page_controller.dart';
import 'package:get/get.dart';

class MainPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(MainPageController(),permanent: true);
  }
}
