import 'package:flutter_application_project/core/localization/localization_controller.dart';
import 'package:get/get.dart';

class LocalizationBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(LocalizationController() , permanent: true);
  }
}
