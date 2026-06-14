import 'package:flutter/material.dart';
import 'package:flutter_application_project/core/services.dart';
import 'package:get/get.dart';

class Middlware extends GetMiddleware {
  Services servic = Get.find();
  @override
  int? get priority => 0;

  @override
  RouteSettings? redirect(String? route) {
  if (servic.sharedPref!.getString("Step")=="1") return RouteSettings(name: "/MainPage");
    return null;
  }
}
