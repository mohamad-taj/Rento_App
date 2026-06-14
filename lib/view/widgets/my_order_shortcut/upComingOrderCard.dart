import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_project/controller/UpcomingOrdersTab_controller.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';

class UpComingOrderCard extends StatelessWidget {
  final model_show_requests order;

  const UpComingOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final controller = Get.find<UpcomingOrdersController>();

    return Card(
      color: Colors.grey.shade200,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الصورة + التاريخ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: order.flat?.image1 != null
                      ? Image.network(order.flat!.image1!, fit: BoxFit.cover)
                      : Icon(Icons.photo, size: 50),
                ),
                Text(
                  order.startDate ?? "-",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  order.endDate ?? "-",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  order.status ?? "-",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // السعر + الأزرار
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${order.flat?.pricePerDay ?? 0} SYP",
                  style: const TextStyle(
                      color: Colors.blue, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    // زر Edit
                    Container(
                      height: 30,
                      width: 90,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.blueGrey[200],
                      ),
                      child: MaterialButton(
                        onPressed: () async {
                          final range = await showDateRangePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2026, 12, 31),
                          );

                          if (range == null) return;

                          Get.find<UpcomingOrdersController>().editBooking(
                            bookingId: order.id!,
                            range: range,
                          );
                        },
                        child: Text("Edit".tr),
                      ),
                    ),
                    // زر Cancel
                    Container(
                      height: 30,
                      width: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.red.shade300,
                      ),
                      child: MaterialButton(
                        onPressed: () {
                          Get.defaultDialog(
                            title: "Cancel Booking",
                            middleText:
                                "Are you sure you want to cancel this booking?",
                            textConfirm: "Yes",
                            textCancel: "No",
                            onConfirm: () {
                              Get.back();
                              Get.find<UpcomingOrdersController>()
                                  .cancelBooking(order.id!);
                            },
                          );
                        },
                        child: Text("Cancel".tr),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
