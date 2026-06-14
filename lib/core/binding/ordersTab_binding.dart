import 'package:flutter_application_project/controller/ordersTab_controller.dart';
import 'package:get/get.dart';

class OrdersBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<OrdersController>(OrdersController(),permanent: true);
  }
}
