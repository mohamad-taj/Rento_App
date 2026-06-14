import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';
import 'package:get/get.dart';

class OrderRequestController extends GetxController {
  final isEditMode = false.obs;

  var items = <model_show_requests>[].obs;
  var isLoading = true.obs;

  late ApiCall _apiService;

  @override
  void onInit() {
    super.onInit();
    _apiService = ApiCall(whathappens());
    loadOrders();
  }

  Future<void> loadOrders() async {
    try {
      isLoading(true);
      final response = await _apiService.showMyFlatRequest();
      items.assignAll(response);
    } catch (e) {
      Get.snackbar("خطأ", "فشل جلب الطلبات");
    } finally {
      isLoading(false);
    }
  }

  List<model_show_requests> get pendingRequests =>
      items.where((e) => e.status == 'pending').toList();

  List<model_show_requests> get editRequests =>
      items.where((e) => e.status == 'edit').toList();

  Future<void> acceptOrder(int index) async {
    final order = pendingRequests[index];
    await _apiService.approveBook(order.id!);
    items.removeWhere((e) => e.id == order.id);
    Get.back();
  }

  Future<void> rejectOrder(int index) async {
    final order = pendingRequests[index];
    await _apiService.rejectBook(order.id!);
    items.removeWhere((e) => e.id == order.id);
    Get.back();
  }

  Future<void> approveEdit(int index) async {
    final order = editRequests[index];
    await _apiService.replyToEdit(order.id!, {
      "action": "approve",
    });
    items.removeWhere((e) => e.id == order.id);
    Get.back();
  }

  Future<void> rejectEdit(int index) async {
    final order = editRequests[index];
    await _apiService.replyToEdit(order.id!, {
      "action": "reject",
    });
    items.removeWhere((e) => e.id == order.id);
    Get.back();
  }
}
