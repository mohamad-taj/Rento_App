import 'package:flutter_application_project/controller/addApartment_controller.dart';
import 'package:get/get.dart';

class AddApartmentBinding implements Bindings {
  @override
  void dependencies() {
    // إزالة fenix: true تجعل GetX ينشئ نسخة نظيفة تماماً عند كل طلب
    Get.lazyPut(() => AddApartmentController());
  }
}