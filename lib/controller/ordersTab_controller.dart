import 'package:get/get.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';

class OrdersController extends GetxController {
  var orders = <model_show_requests>[].obs;
  var isLoading = true.obs;

  late ApiCall _api;

  @override
  void onInit() {
    super.onInit();
    _api = ApiCall(whathappens());
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    try {
      isLoading(true);
      final List<model_show_requests> allOrders = await _api.showMyBook();

      final expiredOrders = allOrders.where((order) {
        if (order.endDate == null) return false;
        final endDate = DateTime.tryParse(order.endDate!);
        return endDate != null && endDate.isBefore(DateTime.now());
      }).toList();

      orders.assignAll(expiredOrders);
    } catch (e) {
      print("Error fetching expired orders: $e");
      Get.snackbar("Error", "Failed to load orders");
    } finally {
      isLoading(false);
    }
  }

  Future<void> rateBooking(int bookingId, int rating) async {
    try {
      isLoading(true);

      final response = await _api.rateBook(
        bookingId,
        {"rating": rating},
      );

      Get.snackbar(
        "Success",
        response.message ?? "Rated successfully",
      );
    } catch (e) {
      print("Rating error: $e");
      Get.snackbar("Error", "Failed to rate booking");
    } finally {
      isLoading(false);
    }
  }
}
