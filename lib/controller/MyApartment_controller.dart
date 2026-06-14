import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:get/get.dart';
import 'package:flutter_application_project/data/model/model_my_flats.dart';

class MyApartmentController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldState = GlobalKey<ScaffoldState>();

  var isLoading = true.obs;
  var myFlats = <model_my_flats>[].obs;

  late ApiCall _apiCall;

  @override
  void onInit() {
    super.onInit();
    _apiCall = ApiCall(whathappens());
    fetchMyApartments();
  }

  void openDrawer() {
    scaffoldState.currentState?.openEndDrawer();
  }

  Future<void> fetchMyApartments() async {
    try {
      isLoading(true);
      final response =
          await _apiCall.showMyFlat(); 
      myFlats.assignAll(response); 
    } catch (e) {
      print("Error fetching apartments: $e");
      Get.snackbar("Error", "Failed to fetch apartments");
    } finally {
      isLoading(false);
    }
  }

  // حذف شقة محددة
  Future<void> deleteApartment(int flatId) async {
    try {
      isLoading(true);
      await _apiCall.removeFlat(flatId);
      myFlats.removeWhere((flat) => flat.id == flatId); 
      Get.snackbar("Success", "Apartment deleted successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete apartment");
    } finally {
      isLoading(false);
    }
  }
}
