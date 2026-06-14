// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/UpcomingOrdersTab_controller.dart';
import 'package:flutter_application_project/view/widgets/my_order_shortcut/upComingOrderCard.dart';
import 'package:get/get.dart';

class UpcomingOrdersTab extends StatelessWidget {
  const UpcomingOrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UpcomingOrdersController>();

    return Obx(() {
      if (controller.orders.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.not_interested),
              SizedBox(height: 16),
              Text(
                "74".tr,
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
    return UpComingOrderCard(order: order);
  },
);

    });
  }
}
