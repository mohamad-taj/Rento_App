import 'package:flutter_application_project/controller/favorite_controller.dart';
import 'package:get/get.dart';

class FavoriteBinding implements Bindings {
  @override
  void dependencies() {
    Get.put<FavoriteController>(FavoriteController(),permanent: true);
  }
}
