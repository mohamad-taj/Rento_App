import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';
import 'package:get/get.dart';

class UpcomingOrdersController extends GetxController {
  var orders = <model_show_requests>[].obs;
  late ApiCall api;

  @override
  void onInit() {
    super.onInit();
    api = ApiCall(whathappens());
    fetchUpcomingOrders();
  }

  Future<void> fetchUpcomingOrders() async {
  final allOrders = await api.showMyBook();

  final upcoming = allOrders.where((order) {
    if (order.isOutdated == true) return false;

    if (order.status == 'canceled') return false;

    if (order.endDate == null) return false;
    final endDate = DateTime.tryParse(order.endDate!);
    if (endDate == null) return false;

    return endDate.isAfter(DateTime.now());
  }).toList();

  orders.assignAll(upcoming);
}


  
  Future<void> cancelBooking(int bookingId) async {
    final response = await api.cancelBook(bookingId);

    if (response.message != null) {
      orders.removeWhere((o) => o.id == bookingId); 
      Get.snackbar("Success", response.message!);
    } else {
      Get.snackbar("Error", "Failed to cancel booking");
    }
  }

  Future<void> editBooking({
    required int bookingId,
    required DateTimeRange range,
  }) async {
    final response = await api.editBook(
      bookingId,
      {
        "start_date": range.start.toIso8601String().split('T')[0],
        "end_date": range.end.toIso8601String().split('T')[0],
      },
    );

    if (response.message != null) {
      await fetchUpcomingOrders(); 
      Get.snackbar("Success", response.message!);
    } else {
      Get.snackbar("Error", "Failed to edit booking");
    }
  }
}
