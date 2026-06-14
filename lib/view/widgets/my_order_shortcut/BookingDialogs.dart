import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_application_project/controller/UpcomingOrdersTab_controller.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:get_storage/get_storage.dart';

class BookingDialogs {
  // ===============================
  // تعديل الحجز
  // ===============================
  static Future<void> showEditBookingDialog(
      BuildContext context, int bookingId) async {
    // اختر فترة جديدة
    final pickedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2026, 12, 31),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Colors.blue,
            onSurface: Colors.black,
          ),
        ),
        child: child!,
      ),
    );

    if (pickedRange == null) return; // المستخدم ضغط Cancel

    int days =
        pickedRange.duration.inDays == 0 ? 1 : pickedRange.duration.inDays;
    double dailyPrice = 10.0; // مثال
    double total = days * dailyPrice;

    // Confirm Dialog للتأكيد
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Edit Booking"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
                "From: ${pickedRange.start.day}/${pickedRange.start.month}/${pickedRange.start.year}"),
            Text(
                "To: ${pickedRange.end.day}/${pickedRange.end.month}/${pickedRange.end.year}"),
            const Divider(),
            Text("Days: $days"),
            const Divider(),
            Text("Total: \$$total",
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                final api = ApiCall(whathappens());
                await api.editBook(bookingId, {
                  "start_date": pickedRange.start.toIso8601String(),
                  "end_date": pickedRange.end.toIso8601String(),
                });

                // تحديث الطلبات القادمة
                final controller = Get.find<UpcomingOrdersController>();
                await controller.fetchUpcomingOrders();

                Get.snackbar("Success", "Booking updated!");
              } catch (e) {
                Get.snackbar("Error", "Failed to edit booking: $e");
              }
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  // ===============================
  // إلغاء الحجز
  // ===============================
  static void showCancelDialog(int? bookingId) {
    if (bookingId == null) return;

    final controller = Get.find<UpcomingOrdersController>();

    Get.defaultDialog(
      title: "Cancel Booking",
      middleText: "Are you sure you want to cancel this booking?",
      textConfirm: "Yes",
      textCancel: "No",
      onConfirm: () async {
        Get.back(); // اغلاق dialog
        try {
          final api = ApiCall(
            Dio(
              BaseOptions(
                headers: {
                  'Accept': 'application/json',
                  'Authorization': 'Bearer ${GetStorage().read('token')}',
                },
                validateStatus: (status) => true, // السماح لكل response
              ),
            ),
          );

          // ignore: unused_local_variable
          final response = await api.cancelBook(bookingId); // ما في body

          // حذف الطلب من الـ UI فورًا
          controller.orders.removeWhere((o) => o.id == bookingId);

          Get.snackbar("Success", "Booking cancelled!");
        } catch (e) {
          print("Cancel Error: $e");
          Get.snackbar("Error", "Failed to cancel booking: $e");
        }
      },
    );
  }
}
