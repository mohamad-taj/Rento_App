import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_id_flat.dart';
import 'package:flutter_application_project/data/model/model_add_to_favorites.dart';
import 'package:flutter_application_project/data/model/model_delete_from_favorites.dart';
import 'package:flutter_application_project/data/model/model_show_favorites.dart';
import 'package:get/get.dart';

class ShowApartmentController extends GetxController {
  
  var images = <String>[].obs;

  var currentIndex = 0.obs;

  var isFavorite = false.obs;

  final PageController pageController = PageController();

  Rx<model_id_flat?> flatData = Rx<model_id_flat?>(null);

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  void toggleFavorite() async {
    if (flatData.value == null) return;

    final api = ApiCall(whathappens());
    final flatId = flatData.value!.id!;

    try {
      if (isFavorite.value) {
        model_delete_from_favorites response = await api.removeFavorite(flatId);
        print("Removed from favorites: ${response.message}");
        isFavorite.value = false;
      } else {
        model_add_to_favorites response = await api.addFavorite(flatId);
        print("Added to favorites: ${response.message}");
        isFavorite.value = true;
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update favorite");
      print("Favorite toggle error: $e");
    }
  }


  void setFlatData(model_id_flat data,
      {List<model_show_favorites>? favoriteList}) {
    flatData.value = data;
    images.value = [
      data.image1,
      data.image2,
      data.image3,
    ].where((e) => e != null).map((e) => e!).toList();

    if (favoriteList != null) {
      isFavorite.value = favoriteList.any((item) => item.id == data.id);
    } else {
      isFavorite.value = false;
    }
  }

  Future<void> toggleFavoriteInAPI() async {
    if (flatData.value == null) return;

    try {
      if (isFavorite.value) {
        await ApiCall(whathappens()).removeFavorite(flatData.value!.id!);
        isFavorite.value = false;
      } else {
        await ApiCall(whathappens()).addFavorite(flatData.value!.id!);
        isFavorite.value = true;
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update favorite");
    }
  }
}
