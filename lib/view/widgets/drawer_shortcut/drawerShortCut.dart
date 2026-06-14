import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/AuthController.dart';
import 'package:flutter_application_project/controller/main_page_controller.dart';
import 'package:flutter_application_project/core/binding/OrderRequestBinding.dart';
import 'package:flutter_application_project/core/binding/myOrdersPage_binding.dart';
import 'package:flutter_application_project/core/localization/localization_controller.dart';
import 'package:flutter_application_project/core/services.dart';
import 'package:flutter_application_project/view/screen/orderRequest.dart';
import 'package:flutter_application_project/view/widgets/drawer_shortcut/listTile.dart';
import 'package:flutter_application_project/view/screen/myOrdersPage.dart';
import 'package:get/get.dart';

class Drawershortcut extends StatefulWidget {
  const Drawershortcut({super.key});

  @override
  State<Drawershortcut> createState() => _DrawershortcutState();
}

class _DrawershortcutState extends State<Drawershortcut> {
  bool showLanguageOptions = false;
  bool showModeOptions = false;

  final Services services = Get.find();
  final AuthController authController = Get.put(AuthController());

  // نجيب MainPageController من GetX
  final MainPageController mainController = Get.find<MainPageController>();

  @override
  Widget build(BuildContext context) {
    final LocalizationController localizationController = Get.find();

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        // ---------------- DrawerHeader ----------------
        DrawerHeader(
          child: Obx(() {
            final user = mainController.userData.value;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: (user?.personalImage != null &&
                          user!.personalImage!.isNotEmpty)
                      ? NetworkImage(user.personalImage!)
                      : null,
                  child: (user?.personalImage == null ||
                          user!.personalImage!.isEmpty)
                      ? Icon(EvaIcons.personAdd, color: Colors.grey, size: 40)
                      : null,
                ),
                SizedBox(height: 8),
                Text(
                  "${user?.firstName ?? 'Loading...'} ${user?.lastName ?? ''}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  user?.phoneNumber ?? 'Loading...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            );
          }),
        ),

        // ---------------- Language ----------------
        Listtile(
          text: "17".tr,
          icon: const Icon(Icons.language),
          onTap: () {
            setState(() {
              showLanguageOptions = !showLanguageOptions;
              showModeOptions = false;
            });
          },
        ),
        if (showLanguageOptions) ...[
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: ListTile(
              title: Text("18".tr),
              onTap: () => localizationController.changeLang("ar"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: ListTile(
              title: Text("19".tr),
              onTap: () => localizationController.changeLang("en"),
            ),
          ),
        ],

        // ---------------- Mode ----------------
        Listtile(
          text: "20".tr,
          icon: const Icon(Icons.dark_mode),
          onTap: () {
            setState(() {
              showModeOptions = !showModeOptions;
              showLanguageOptions = false;
            });
          },
        ),
        if (showModeOptions) ...[
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: ListTile(
              leading: Icon(Icons.light_mode, color: Colors.amber[200]),
              title: Text("21".tr),
              onTap: () => Get.changeThemeMode(ThemeMode.light),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 50),
            child: ListTile(
              leading: const Icon(Icons.dark_mode, color: Colors.black),
              title: Text("22".tr),
              onTap: () => Get.changeThemeMode(ThemeMode.dark),
            ),
          ),
        ],

        const Divider(),

        // ---------------- My Orders ----------------
        Listtile(
          icon: const Icon(EvaIcons.archive),
          text: "23".tr,
          onTap: () => Get.to(
            () => const MyOrdersPage(),
            binding: MyOrdersBinding(),
          ),
        ),

        // ---------------- Order Requests ----------------
        Listtile(
          icon: const Icon(EvaIcons.archive),
          text: "102".tr,
          onTap: () => Get.to(
            () => const OrderRequestView(),
            binding: OrderRequestBinding(),
          ),
        ),

        // ---------------- Logout ----------------
        Listtile(
            icon: const Icon(EvaIcons.logOut),
            text: "24".tr,
            onTap: () {
              services.sharedPref!.clear();
              Get.offAllNamed("/");
              authController.logout();
            }),
        const SizedBox(height: 20),

        Center(
          child: Text(
            "version 1.0.0",
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }
}
