import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/OrderRequestController.dart';
import 'package:flutter_application_project/data/model/model_show_requests.dart';
import 'package:get/get.dart';

class DetailedSheet extends GetView<OrderRequestController> {
  final model_show_requests item;
  final int index;

  const DetailedSheet({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        children: [
          item.flat?.image1 != null
              ? Image.network(item.flat!.image1!,
                  height: 250, fit: BoxFit.cover)
              : Container(height: 250, color: Colors.grey.shade300),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "${item.flat?.city ?? "-"} - ${item.flat?.area ?? "-"}",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  _infoRow("العنوان", item.flat?.address ?? "-"),
                  const SizedBox(height: 16),
                  _infoRow("الاسم",
                      "${item.user2?.firstName ?? '-'} ${item.user2?.lastName ?? '-'}"),
                  _infoRow("الهاتف", item.user2?.phoneNumber ?? "-"),
                  const SizedBox(height: 16),
                  _infoRow("تاريخ البداية", item.startDate ?? "-"),
                  _infoRow("تاريخ النهاية", item.endDate ?? "-"),
                  const Spacer(),

                  // 🔥 أزرار حسب النوع
                  if (item.status == "pending") ...[
                    ElevatedButton(
                      onPressed: () => controller.acceptOrder(index),
                      child: const Text("قبول الحجز"),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => controller.rejectOrder(index),
                      child: const Text("رفض الحجز"),
                    ),
                  ],

                  if (item.status == "edit") ...[
                    ElevatedButton(
                      onPressed: () => controller.approveEdit(index),
                      child: const Text("قبول التعديل"),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => controller.rejectEdit(index),
                      child: const Text("رفض التعديل"),
                    ),
                  ],
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$title: ",
              style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
