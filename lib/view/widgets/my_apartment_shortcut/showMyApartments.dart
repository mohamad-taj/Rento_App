import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/MyApartment_controller.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_id_flat.dart';
import 'package:flutter_application_project/data/model/model_my_flats.dart';
import 'package:flutter_application_project/view/screen/MyApartment.dart';
import 'package:flutter_application_project/view/screen/showApartment.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Showmyapartments extends GetView<MyApartmentController> {
  Showmyapartments({super.key});
  List items = [
    {
      "imageName": "assets/images/photo_2026-01-15_12-31-24.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_12-31-25.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_12-32-00.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_13-11-36.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_13-11-37.jpg",
    },
  ];
  void openMyFlatDetails(model_my_flats flat) async {
    try {
      final api = ApiCall(whathappens());
      model_id_flat fullFlat = await api.showSpecificFlat(flat.id!);

      Get.to(() => ShowApartmentView(
            data: fullFlat,
            text: "Delete",
            onBook: (flatId) {
              Get.defaultDialog(
                title: "Are you sure?",
                middleText: "Do you want to delete this apartment?",
                textConfirm: "Yes",
                textCancel: "No",
                onConfirm: () async {
                  try {
                    // 1. حذف الشقة من السيرفر
                    await controller.deleteApartment(flat.id!);

                    // 2. إزالة الشقة من القائمة فورًا لتحديث UI
                    controller.myFlats.removeWhere((f) => f.id == flat.id);

                    // 3. اغلاق الـ Dialog
                    Get.to(MyApartmentScreen());

                    // 4. اظهار رسالة نجاح
                    Get.snackbar("Success", "Apartment deleted successfully");
                  } catch (e) {
                    Get.snackbar("Error", "Failed to delete apartment: $e");
                  }
                },
              );
            },
          ));
    } catch (e) {
      Get.snackbar("Error", "Failed to load apartment details");
    }
  }

  @override
  Widget build(BuildContext context) {
    // استخدام Obx لمراقبة التغييرات في القائمة
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
            child: Padding(
          padding: EdgeInsets.all(20.0),
          child: CircularProgressIndicator(),
        ));
      }

      if (controller.myFlats.isEmpty) {
        return const Center(child: Text("لا توجد شقق لعرضها"));
      }

      return Container(
        margin: const EdgeInsets.all(15),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisExtent: 300,
            crossAxisSpacing: 12,
          ),
          itemCount: controller.myFlats.length,
          itemBuilder: (context, i) {
            final flat = controller.myFlats[i];
            return MaterialButton(
              onPressed: () {
                openMyFlatDetails(flat);
              },
              padding: EdgeInsets.zero,
              child: Container(
                margin: const EdgeInsets.only(bottom: 15),
                child: Material(
                  shadowColor: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(20),
                  elevation: 8,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      children: [
                        Column(
                          children: [
                            Expanded(
                              flex: 9,
                              child: SizedBox(
                                width: double.infinity,
                              child: Image.asset(
                                "${items[i]["imageName"]}",
                                  fit: BoxFit.fill,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.image_not_supported,
                                          size: 50),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                color: Colors.grey[200],
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.location_on,
                                            size: 14, color: Colors.grey),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                              "${flat.city} - ${flat.area}",
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey),
                                              overflow: TextOverflow.ellipsis),
                                        )
                                      ],
                                    ),
                                    const Spacer(),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.star,
                                                  size: 14,
                                                  color: Colors.amber),
                                              const SizedBox(width: 5),
                                              Text("${flat.rating ?? 0}",
                                                  style: const TextStyle(
                                                      fontSize: 12)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        Positioned(
                          top: 10,
                          right: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              // ignore: deprecated_member_use
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text("${flat.pricePerDay} \$",
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
