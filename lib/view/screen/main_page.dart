// ... الإضافات (Imports) كما هي ...

import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/main_page_controller.dart';
import 'package:flutter_application_project/view/screen/MyApartment.dart';
import 'package:flutter_application_project/view/screen/addApartment.dart';
import 'package:flutter_application_project/view/screen/favorite.dart';
import 'package:flutter_application_project/view/widgets/drawer_shortcut/drawerShortCut.dart';
import 'package:flutter_application_project/view/widgets/main_page_shortcut/apartments.dart';
import 'package:flutter_application_project/view/widgets/main_page_shortcut/appbarcustom.dart';
import 'package:flutter_application_project/view/widgets/main_page_shortcut/buildFilter.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MainPageController());
// ignore: unused_local_variable
final controllers = Get.find<MainPageController>();

    return Scaffold(
     // backgroundColor: Colors.white,
      // تأكد أن الاسم هنا endDrawer ليفتح من اليمين كما في كودك
      endDrawer: Drawer(//backgroundColor: Colors.white, 
      child: Drawershortcut()),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
        color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Obx(() => GNav(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              tabActiveBorder: Border.all(color: Colors.grey),
              curve: Curves.decelerate,
              gap: 5,
              onTabChange: controller.changePageIndex,
              activeColor: Colors.white,
              color: Colors.black,
              tabBackgroundColor: Colors.lightBlue,
              padding: const EdgeInsets.all(12),
              selectedIndex: controller.selectedIndex.value,
              tabs: [
                GButton(icon: Icons.home, text: "25".tr),
                GButton(icon: Icons.favorite, text: "26".tr),
                GButton(icon: Icons.add_circle_outline, text: "27".tr),
                GButton(icon: Icons.apartment_outlined, text: "28".tr),
              ],
            )),
      ),
      body: Obx(() => IndexedStack(
            index: controller.selectedIndex.value,
            children: [
              _buildHomeContent(controller), // أزلنا context من هنا
              Favorite(),
              const AddApartmentScreen(),
              MyApartmentScreen(),
            ],
          )),
    );
  }

  Widget _buildHomeContent(MainPageController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ListView(
        children: [
          // هنا التعديل الجوهري: استخدام Builder
          Builder(
            builder: (context) => Appbarcustom(
              onpressed: () => Scaffold.of(context).openEndDrawer(),
                balance: controller.userAccount,

            ),
          ),
          const Divider(),
          SizedBox(
            height: 50,
            child: Obx(() => ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Buildfilter(
                      items: controller.governorate,
                      value: controller.selectedGovernorate.value,
                      title: "29".tr,
                      onchanged: controller.changeGovernorate,
                    ),
                    Buildfilter(
                      items: controller.currentAreas.toList(),
                      value: controller.selectedArea.value,
                      title: "30".tr,
                      onchanged: controller.changeArea,
                    ),
                    Buildfilter(
                      items: controller.roomUI,
                      value: controller.selectedRoom.value,
                      title:  "31".tr,
                      onchanged: controller.changeRoom,
                    ),
                    Buildfilter(
                      items: controller.prices,
                      value: controller.selectedPrice.value,
                      title:  "32".tr,
                      onchanged: controller.changePrice,
                    ),
                    Buildfilter(
                      items: controller.floorUI,
                      value: controller.selectedFloor.value,
                      title:  "33".tr,
                      onchanged: controller.changeFloor,
                    ),
                  ],
                )),
          ),
          const SizedBox(height: 10),
          const Divider(),
          Apartments(),
        ],
      ),
    );
  }
}
