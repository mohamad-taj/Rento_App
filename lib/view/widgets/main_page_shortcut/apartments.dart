import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/main_page_controller.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_all_flats.dart';
import 'package:flutter_application_project/data/model/model_id_flat.dart';
import 'package:flutter_application_project/view/screen/showApartment.dart';
import 'package:flutter_application_project/view/widgets/show_apartment_shortcut/apartmentdDialoges.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Apartments extends StatelessWidget {
  Apartments({super.key});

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


  void openFlatDetails(model_all_flats flat) async {
    try {
      final api = ApiCall(whathappens());
      model_id_flat fullFlat = await api.showSpecificFlat(flat.id!);

      Get.to(() => ShowApartmentView(
            data: fullFlat,
            text: "Book",
            onBook: (flatId) {
              ApartmentDialogs.handleBookingProcess(
                Get.context!,
                flatId,
              );
            },
          ));
    } catch (e) {
      Get.snackbar("Error", "Failed to load apartment details");
    }
  }

  @override
  Widget build(BuildContext context) {
    // جلب الكنترولر المحقون مسبقاً في MainPage
    final MainPageController controller = Get.find<MainPageController>();

    return Obx(() {
      // حالة التحميل
      if (controller.isLoading.value) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: CircularProgressIndicator(),
          ),
        );
      }

      // التأكد من اسم القائمة: في الكنترولر أسميناها allFlatsList
      if (controller.allFlatsList.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("لا توجد شقق معروضة حالياً"),
          ),
        );
      }

      return Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 300,
            childAspectRatio: 0.75,
            crossAxisSpacing: 10,
          ),
          itemCount: controller.allFlatsList.length,
          itemBuilder: (context, i) {
            final flat = controller.allFlatsList[i];
            return MaterialButton(
              onPressed: () {
                openFlatDetails(flat); // بدل تمرير flat مباشرة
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
                                height: double.infinity,
                                child: Image.asset(
                                "${items[i]["imageName"]}",
                                  fit: BoxFit.fill,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image,
                                          size: 50, color: Colors.grey),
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
                                            "${flat.city ?? ''} - ${flat.area ?? ''}",
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey),
                                            overflow: TextOverflow.ellipsis,
                                          ),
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
                                            color: Colors.grey.shade200,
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
                        // السعر
                        Positioned(
                          top: 5,
                          right: 5,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              // ignore: deprecated_member_use
                              color: Colors.black.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text("${flat.pricePerDay ?? 0} \$",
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
