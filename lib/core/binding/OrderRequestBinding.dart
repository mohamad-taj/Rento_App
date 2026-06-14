import 'package:flutter_application_project/controller/OrderRequestController.dart';
import 'package:get/get.dart';

class OrderRequestBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderRequestController>(
      () => OrderRequestController(),
    );
  }
}
