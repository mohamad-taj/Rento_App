import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/favorite_controller.dart';
import 'package:flutter_application_project/controller/main_page_controller.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_id_flat.dart';
import 'package:flutter_application_project/data/model/model_show_favorites.dart';
import 'package:flutter_application_project/view/screen/showApartment.dart';
import 'package:flutter_application_project/view/widgets/show_apartment_shortcut/apartmentdDialoges.dart';
import 'package:get/get.dart';
import 'package:flutter_application_project/view/widgets/main_page_shortcut/appbarcustom.dart';
import 'package:flutter_application_project/view/widgets/drawer_shortcut/drawerShortCut.dart';

class Favorite extends StatelessWidget {
  Favorite({super.key});

  final GlobalKey<ScaffoldState> scaffoldState = GlobalKey<ScaffoldState>();
  final FavoriteController controller = Get.put(FavoriteController());
final controllers = Get.find<MainPageController>();

  // فتح تفاصيل الشقة
  void openFlatDetails(model_show_favorites flat) async {
    try {
      print("Opening flat ID: ${flat.id}"); // تأكد من ID

      final api = ApiCall(whathappens());
      model_id_flat fullFlat = await api.showSpecificFlat(flat.id!);

      print("Received full flat data: ${fullFlat.id}");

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
    } catch (e, st) {
      print("Error opening flat details: $e");
      print(st);
      Get.snackbar("Error", "Failed to load apartment details");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldState,
      endDrawer: Drawer(child: Drawershortcut()),
      body: ListView(
        children: [
          Appbarcustom(onpressed: () {
            scaffoldState.currentState?.openEndDrawer();
          },
            balance: controllers.userAccount,
),
          Row(
            children: [
              const Expanded(child: Divider(thickness: 2)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  "26".tr,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const Expanded(child: Divider(thickness: 2)),
            ],
          ),
          const SizedBox(height: 10),
          Obx(() {
            if (controller.isLoading.value) {
              return const SizedBox(
                height: 300,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (controller.favoriteItems.isEmpty) {
              return SizedBox(
                height: 300,
                child: Center(
                  child: Text(
                    "لا توجد شقق في المفضلة حالياً",
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ),
              );
            }

            return GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: const EdgeInsets.all(8),
              itemCount: controller.favoriteItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 310,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, i) {
                final item = controller.favoriteItems[i];
                return MaterialButton(
                  onPressed: () {
                    openFlatDetails(item);
                  },
                  padding: EdgeInsets.zero,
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
                                flex: 8,
                                child: Image.network(
                                  "http://172.20.10.3:8000/storage/${item.image1}",
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image, size: 50),
                                ),
                              ),
                              Expanded(
                                flex: 4,
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  color: Colors.grey[200],
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.location_on,
                                              size: 14, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              "${item.city} - ${item.area}",
                                              style: const TextStyle(
                                                  fontSize: 11,
                                                  color: Colors.grey),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          )
                                        ],
                                      ),
                                      const Spacer(),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(Icons.star,
                                                    size: 14,
                                                    color: Colors.amber),
                                                const SizedBox(width: 3),
                                                Text(
                                                  "${item.rating ?? 0}",
                                                  style: const TextStyle(
                                                      fontSize: 11),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Text(
                                            "${item.pricePerDay}\$",
                                            style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.blueAccent),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          // زر القلب مع تحديث مباشر للقائمة
                          Positioned(
                            top: 8,
                            left: 8,
                            child: GestureDetector(
                              onTap: () async {
                                controller.toggleFavorite(item.id!);

                                // إذا تم حذف من المفضلة، نزيله من القائمة مباشرة
                                if (!controller.favoriteItems
                                    .any((f) => f.id == item.id)) {
                                  controller.favoriteItems
                                      .removeWhere((f) => f.id == item.id);
                                }
                              },
                              child: Obx(() => Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.red[400],
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.favorite,
                                      color: controller.favoriteItems
                                              .any((f) => f.id == item.id)
                                          ? Colors.white
                                          : Colors.grey[300],
                                      size: 18,
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
