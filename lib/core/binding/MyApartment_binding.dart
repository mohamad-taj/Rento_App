import 'package:flutter_application_project/controller/MyApartment_controller.dart';
import 'package:get/get.dart';

class MyApartmentBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<MyApartmentController>( MyApartmentController(),permanent: true);
  }
}