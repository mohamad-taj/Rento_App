import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/ordersTab_controller.dart';
import 'package:get/get.dart';
import '../widgets/my_order_shortcut/orderCard.dart';

class OrdersTab extends GetView<OrdersController> {
  const OrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.orders.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.not_interested),
              const SizedBox(height: 16),
              Text(
                "لا توجد طلبات منتهية",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.orders.length,
        itemBuilder: (context, index) {
          final order = controller.orders[index];
          return OrderCard(
            bookingId: order.id!, // 🔴 مهم
            title: order.flat?.address ?? "بدون عنوان",
            price: "${order.flat?.pricePerDay ?? 0} \$",
            status: order.status ?? "-",
            date: "${order.startDate ?? "-"} - ${order.endDate ?? "-"}",
          );
        },
      );
    });
  }
}
