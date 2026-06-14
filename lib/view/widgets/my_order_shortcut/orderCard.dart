import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/ordersTab_controller.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class OrderCard extends StatefulWidget {
  final String title;
  final String price;
  final String status;
  final String date;
  final int bookingId;

  const OrderCard({
    super.key,
    required this.title,
    required this.price,
    required this.status,
    required this.date,
    required this.bookingId,
  });

  @override
  createState() => _OrderCard();
}

// ignore: camel_case_types
class _OrderCard extends State<OrderCard> {
  double selectedRating = 3;
  final OrdersController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    bool isPaid = widget.status == '75'.tr;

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                    height: 70,
                    width: 70,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(50)),
                    child: Image.asset(
                      "assets/images/photo_2025-11-30_15-21-01.jpg",
                      fit: BoxFit.cover,
                    )),
                Text(
                  widget.date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      widget.price,
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  widget.status,
                  style: TextStyle(
                    color: isPaid ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                MaterialButton(
                  color: Colors.grey,
                  textColor: Colors.white,
                  child: Text("Rating"),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text(""),
                          content: RatingBar.builder(
                            initialRating: 3,
                            minRating: 1,
                            allowHalfRating: false, // 🔴 الباك بدو integer
                            itemCount: 5,
                            itemBuilder: (context, _) => Icon(
                              Icons.star,
                              color: Colors.amber,
                            ),
                            onRatingUpdate: (rating) {
                              selectedRating = rating;
                            },
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                controller.rateBooking(
                                  widget.bookingId,
                                  selectedRating.toInt(),
                                );
                                Navigator.pop(context);
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
