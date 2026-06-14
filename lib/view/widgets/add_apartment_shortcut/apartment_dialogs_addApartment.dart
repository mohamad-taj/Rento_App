import 'package:flutter/material.dart';
import 'package:flutter_application_project/view/screen/main_page.dart';

class ApartmentDialogs {
  // Dialog نجاح إضافة الشقة
  static void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "Your order has been received",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              "The apartment addition request has been submitted successfully. The request will be reviewed by the administration.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: const StadiumBorder(),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text("OK", style: TextStyle(color: Colors.white)),
              ),
              onPressed: () {
                Navigator.pop(ctx); // إغلاق الـ Dialog
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) =>  MainPage()),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // Dialog خطأ أو تنبيه
  static void showWarningDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Icon(Icons.warning, color: Colors.orange, size: 50),
        content: Text(message, textAlign: TextAlign.center),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: const StadiumBorder(),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text("OK", style: TextStyle(color: Colors.white)),
              ),
              onPressed: () => Navigator.pop(ctx),
            ),
          ),
        ],
      ),
    );
  }
}
