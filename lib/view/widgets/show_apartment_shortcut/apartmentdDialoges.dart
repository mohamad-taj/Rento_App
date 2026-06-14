import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/UpcomingOrdersTab_controller.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:get/get.dart';

class ApartmentDialogs {
  // ===============================
  // حجز أو تعديل الحجز
  // ===============================
  static Future<void> handleBookingProcess(
      BuildContext context, int flatId) async {
    // اختيار فترة الحجز
    final pickedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2026, 12, 31),
    );

    if (pickedRange == null) return;

    // تحويل التواريخ لصيغة YYYY-MM-DD
    final startDate =
        "${pickedRange.start.year}-${pickedRange.start.month.toString().padLeft(2, '0')}-${pickedRange.start.day.toString().padLeft(2, '0')}";
    final endDate =
        "${pickedRange.end.year}-${pickedRange.end.month.toString().padLeft(2, '0')}-${pickedRange.end.day.toString().padLeft(2, '0')}";

    int days = pickedRange.duration.inDays == 0 ? 1 : pickedRange.duration.inDays;
    double total = days * 10.0; // مثال السعر اليومي

    showConfirmDialog(context, startDate, endDate, days, total, flatId);
  }

  static void showConfirmDialog(
      BuildContext context,
      String startDate,
      String endDate,
      int days,
      double total,
      int flatId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Confirm Booking"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("From: $startDate"),
            Text("To: $endDate"),
            const Divider(),
            Text("Days: $days"),
            const Divider(),
            Text("Total: \$$total", style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);

              try {
                final api = ApiCall(whathappens());
                final payload = {
                  "start_date": startDate,
                  "end_date": endDate,
                };

                print("Booking payload: $payload"); // للتأكد

                await api.bookFlat(flatId, payload);

                // تحديث الطلبات القادمة فورًا
                final upcomingController = Get.find<UpcomingOrdersController>();
                await upcomingController.fetchUpcomingOrders();

                Get.snackbar("Success", "Booking request sent!");
              } catch (e) {
              }
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
}


  // ===============================
  // Dialog نجاح الحجز
  // ===============================
  void showFinalSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline,
              color: Colors.green,
              size: 80,
            ),
            SizedBox(height: 20),
            Text(
              "98".tr,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text("99".tr),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text("100".tr),
            ),
          ),
        ],
      ),
    );
  }

  void showSuccessDialog(BuildContext context) {}

  void showWarningDialog(BuildContext context, String s) {}

