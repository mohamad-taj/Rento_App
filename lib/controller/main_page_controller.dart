import 'package:flutter_application_project/controller/MyApartment_controller.dart';
import 'package:flutter_application_project/controller/addApartment_controller.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/data/model/model_all_flats.dart';
import 'package:flutter_application_project/data/model/model_user.dart';
import 'package:get/get.dart';

class MainPageController extends GetxController {
  

  final List<String> governorate = ["Damascus", "Aleppo", "Homs", "Hama"];

  final Map<String, List<String>> area = {
    "Damascus": ['Mazzeh', 'Baramkeh', 'Abu Rummaneh'],
    "Aleppo": ['Suleimaniyah', 'Shahbaa', 'Azamiyah'],
    "Homs": ['Hamidiya', 'Khalidiya', 'Zahouriya'],
    "Hama": ['Al-Sanneh', 'Al-Baroudi', 'Al-Hader'],
  };

  final List<String> roomUI = [
    "1",
    "2",
    "3",
    "4 or more",
  ];

  final List<String> floorUI = [
    "Ground",
    "1",
    "2",
    "3",
    "4",
  ];

  final List<String> prices = ["less to more", "more to less"];

  

  var selectedGovernorate = RxnString();
  var selectedArea = RxnString();
  var selectedRoom = RxnString();
  var selectedFloor = RxnString();
  var selectedPrice = RxnString();

  

  var currentAreas = <String>[].obs;
  var selectedIndex = 0.obs;


  var userAccount = 0.obs; 
  var userData = Rxn<model_user>();
  Future<void> fetchUser() async {
    try {
      final response =
          await _apiService.user(); 
      userData.value = response;
      userAccount.value = response.account ?? 0;
      print("User account: ${userAccount.value}");
    } catch (e) {
      print("Fetch user error: $e");
    }
  }


  var isLoading = false.obs;
  var allFlatsList = <model_all_flats>[].obs;
  late ApiCall _apiService;


  @override
  void onInit() {
    super.onInit();

    _apiService = ApiCall(whathappens());

    fetchAllFlats();
    fetchUser();

    currentAreas.assignAll(governorate);

    Get.lazyPut(() => AddApartmentController());
    Get.lazyPut(() => MyApartmentController());
  }


  Future<void> fetchAllFlats() async {
    try {
      isLoading(true);
      final response = await _apiService.showAllFlat();
      allFlatsList.assignAll(response);
    } catch (e) {
      print("Fetch error: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> applyFilters() async {
    try {
      isLoading(true);

      final Map<String, dynamic> queries = {
        if (selectedGovernorate.value != null)
          "city": selectedGovernorate.value,
        if (selectedArea.value != null) "area": selectedArea.value,
        if (selectedRoom.value != null) "rooms": mapRooms(selectedRoom.value!),
        if (selectedFloor.value != null) "floor": selectedFloor.value,
      };

      final response = await _apiService.filterFlats(queries);
      allFlatsList.assignAll(response);
    } catch (e) {
      print("Filter error: $e");
    } finally {
      isLoading(false);
    }
  }


  void changeGovernorate(String? value) {
    selectedGovernorate.value = value;
    currentAreas.assignAll(area[value] ?? []);
    selectedArea.value = null;
    applyFilters();
  }

  void changeArea(String? value) {
    selectedArea.value = value;
    applyFilters();
  }

  void changeRoom(String? value) {
    selectedRoom.value = value;
    applyFilters();
  }

  void changeFloor(String? value) {
    selectedFloor.value = value;
    applyFilters();
  }

  void changePrice(String? value) {
    selectedPrice.value = value;

    if (value == "less to more") {
      allFlatsList.sort((a, b) => a.pricePerDay!.compareTo(b.pricePerDay!));
    } else if (value == "more to less") {
      allFlatsList.sort((a, b) => b.pricePerDay!.compareTo(a.pricePerDay!));
    }
  }

  void changePageIndex(int index) {
    selectedIndex.value = index;
  }


  String mapRooms(String value) {
    switch (value) {
      case "1":
        return "1";
      case "2":
        return "2";
      case "3":
        return "3";
      case "4 or more":
        return "4_or_more";
      default:
        return "";
    }
  }
}
