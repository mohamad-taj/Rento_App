import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/OrderRequestController.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';
import 'package:flutter_application_project/view/widgets/Order_Request/DetailedSheet.dart';
import 'package:get/get.dart';

class OrderRequestView extends GetView<OrderRequestController> {
  const OrderRequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("الطلبات"),
          centerTitle: true,
          bottom: TabBar(
            onTap: (i) => controller.isEditMode.value = i == 1,
            tabs: const [
              Tab(text: "طلبات الحجز"),
              Tab(text: "طلبات التعديل"),
            ],
          ),
        ),
        body: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final list = controller.isEditMode.value
              ? controller.editRequests
              : controller.pendingRequests;

          if (list.isEmpty) {
            return const Center(child: Text("لا توجد طلبات"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (_, index) {
              final item = list[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage:
                      NetworkImage(item.user2?.personalImage ?? ""),
                ),
                title: Text(
                    "${item.user2?.firstName ?? '-'} ${item.user2?.lastName ?? '-'}"),
                subtitle: Text(item.flat?.address ?? "-"),
                trailing: Text(
                  item.status == 'pending' ? "طلب حجز" : "طلب تعديل",
                  style: TextStyle(
                    color: item.status == 'edit' ? Colors.blue : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () => _openDetails(item, index),
              );
            },
          );
        }),
      ),
    );
  }

  void _openDetails(model_show_requests item, int index) {
    Get.bottomSheet(
      DetailedSheet(item: item, index: index),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}
