import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application_project/core/services.dart';
import 'package:get/get.dart';

Services service = Get.find();

class LocalizationController extends GetxController {
  Locale initialLang = service.sharedPref!.getString("lang") == "ar"
      ? Locale("ar")
      : Locale("en");

  changeLang(String codelang) {
    Locale local = Locale(codelang);
    service.sharedPref!.setString("lang", codelang);
    Get.updateLocale(
        local); 
  }void changeTheme() {
    Get.changeTheme(Get.isDarkMode ? ThemeData.light() : ThemeData.dark());
  }

  void setMode(ThemeMode mode) {
    Get.changeThemeMode(mode);
  }
}

