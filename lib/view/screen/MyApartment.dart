import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/MyApartment_controller.dart';
import 'package:flutter_application_project/controller/main_page_controller.dart';
import 'package:get/get.dart';
import 'package:flutter_application_project/view/widgets/main_page_shortcut/appbarcustom.dart';
import 'package:flutter_application_project/view/widgets/drawer_shortcut/drawerShortCut.dart';
import 'package:flutter_application_project/view/widgets/my_apartment_shortcut/showMyApartments.dart';

class MyApartmentScreen extends  StatelessWidget{
  MyApartmentScreen({super.key});
  final controllers = Get.find<MainPageController>();
final controller = Get.find<MyApartmentController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldState, // استخدام المفتاح من الـ Controller
      //  backgroundColor: Colors.white,
      endDrawer: Drawer(
          //  backgroundColor: Colors.white,
          child: Drawershortcut()),
      body: ListView(
        children: [
          // الـ Appbar ممرر له وظيفة فتح الـ Drawer من الـ Controller
          Appbarcustom(onpressed: () {
            controller.openDrawer();
          } , balance: controllers.userAccount,
),

          Row(
            children: [
              Expanded(child: Divider(thickness: 2)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  "28".tr,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(child: Divider(thickness: 2)),
            ],
          ),
          // ويدجت عرض الشقق
          Showmyapartments(),
        ],
      ),
    );
  }
}
