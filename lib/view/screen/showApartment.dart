import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/showApartment_controller.dart';
import 'package:get/get.dart';
import 'package:flutter_application_project/view/widgets/show_apartment_shortcut/bottomBookingBar.dart';
import 'package:flutter_application_project/view/widgets/show_apartment_shortcut/featureItem.dart';
import 'package:flutter_application_project/view/widgets/show_apartment_shortcut/featureTableRow.dart';

// ignore: must_be_immutable
class ShowApartmentView extends StatelessWidget {
  final String text;
  final Function(int flatId) onBook;
  final dynamic data;

  ShowApartmentView({
    super.key,
    required this.text,
    required this.onBook,
    required this.data,
  });
  List items = [
    {
      "imageName1": "assets/images/photo_2026-01-15_12-31-24.jpg",
      "imageName2": "assets/images/photo_2026-01-15_12-31-28.jpg",
      "imageName3": "assets/images/photo_2026-01-15_12-31-32.jpg",
    },
    {
      "imageName1": "assets/images/photo_2026-01-15_12-31-25.jpg",
      "imageName2": "assets/images/photo_2026-01-15_12-31-27.jpg",
      "imageName3": "assets/images/photo_2026-01-15_12-31-30.jpg",
    },
    {
      "imageName1": "assets/images/photo_2026-01-15_12-32-00.jpg",
      "imageName2": "assets/images/photo_2026-01-15_12-31-29.jpg",
      "imageName3": "assets/images/photo_2026-01-15_12-31-33.jpg",
    },
  ];

  final ShowApartmentController controller = Get.put(ShowApartmentController());

  @override
  Widget build(BuildContext context) {
    controller.setFlatData(data);

    return Scaffold(
      bottomNavigationBar: BookingBottomBar(
        text: text,
        priceText: "\$${data.pricePerDay ?? '0'}",
        onBook: () => onBook(data.id!),
      ),
      body: CustomScrollView(
        slivers: [
          // ================= SliverAppBar + PageView + Favorite Button =================
          SliverAppBar(
            expandedHeight: 430,
            elevation: 0,
            backgroundColor: Colors.white,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Obx(() => PageView.builder(
                        controller: controller.pageController,
                        itemCount: controller.images.length,
                        onPageChanged: controller.changeIndex,
                        itemBuilder: (context, index) {
                          return Image.network(
                            controller.images[index],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image, size: 100),
                          );
                        },
                      )),
                  Positioned(
                      top: 14,
                      right: 14,
                      child: Obx(() => CircleAvatar(
                            // ignore: deprecated_member_use
                            backgroundColor: Colors.black.withOpacity(0.7),
                            child: IconButton(
                              icon: Icon(
                                Icons.favorite,
                                color: controller.isFavorite.value
                                    ? const Color.fromARGB(255, 240, 94, 83) // أحمر إذا مضافة للمفضلة
                                    // ignore: deprecated_member_use
                                    : Colors.white.withOpacity(
                                        0.9), // أبيض إذا مش بالمفضلة
                              ),
                              onPressed: () async {
                                await controller
                                    .toggleFavoriteInAPI(); // تابع جديد للتبديل
                              },
                            ),
                          ))),
                  Positioned(
                    bottom: 16,
                    left: 0,
                    right: 0,
                    child: Obx(() {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            List.generate(controller.images.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width:
                                controller.currentIndex.value == index ? 12 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: controller.currentIndex.value == index
                                  ? Colors.white
                                  // ignore: deprecated_member_use
                                  : Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          );
                        }),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),

          // ================= SliverToBoxAdapter Content =================
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.zero,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Drag handle
                  Center(
                    child: Container(
                      width: 60,
                      height: 3,
                      padding: const EdgeInsets.all(45),
                      decoration: BoxDecoration(
                        color: Colors.grey[350],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Location & Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.red),
                          const SizedBox(width: 8),
                          Text(
                            "${data.city ?? 'Unknown'}, ${data.area ?? ''}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          Text(
                            "${data.rating ?? 0}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Feature Items (Beds, Rooms, Floor, Area)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FeatureItem(
                          icon: Icons.bed_outlined,
                          value: data.beds ?? "0",
                          label: "Beds",
                        ),
                        SizedBox(width: 6),
                        FeatureItem(
                          icon: Icons.meeting_room_outlined,
                          value: data.rooms ?? "0",
                          label: "Rooms",
                        ),
                        SizedBox(width: 6),
                        FeatureItem(
                          icon: Icons.layers_outlined,
                          value: data.floor ?? "0",
                          label: "Floor",
                        ),
                        SizedBox(width: 6),
                        FeatureItem(
                          icon: Icons.straighten_outlined,
                          value: "${data.spacePerMeters ?? 0}م²",
                          label: "Area",
                        ),
                        SizedBox(width: 6),
                        FeatureItem(
                          icon: Icons.home_filled,
                          value: "${data.furnitureCondition ?? 0}",
                          label: "Furnished",
                        ),
                        SizedBox(width: 6),
                        FeatureItem(
                          icon: Icons.home,
                          value: "${data.flatFinishing ?? 0}",
                          label: "Cladding",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Description
                  Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    data.address ?? "No description",
                    style: TextStyle(
                      color: Colors.grey[700],
                      height: 1.6,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= Feature Table Rows =================
                  FeatureTableRow(
                      feature: "Balcony", isAvailable: data.balcony == "yes"),
                  FeatureTableRow(
                      feature: "Conditioning",
                      isAvailable: data.conditioning == "yes"),
                  FeatureTableRow(
                      feature: "Parking", isAvailable: data.parking == "yes"),
                  FeatureTableRow(
                      feature: "Building Garden",
                      isAvailable: data.buildingGarden == "yes"),
                  FeatureTableRow(
                      feature: "Solar Energy",
                      isAvailable: data.solarEnergy == "yes"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
