import 'package:flutter_application_project/controller/showApartment_controller.dart';
import 'package:get/get.dart';

class ShowApartmentBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<ShowApartmentController>(ShowApartmentController(),
        permanent: true);
  }
}
