import 'package:flutter_application_project/controller/UpcomingOrdersTab_controller.dart';
import 'package:flutter_application_project/controller/ordersTab_controller.dart';
import 'package:get/get.dart';

class MyOrdersBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<OrdersController>( OrdersController(),permanent: true);
    Get.put<UpcomingOrdersController>(UpcomingOrdersController(),permanent: true);
  }
}
