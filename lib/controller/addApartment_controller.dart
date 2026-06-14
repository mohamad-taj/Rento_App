import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as d;

class AddApartmentController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late ApiCall apiCall;
  var isLoading = false.obs; 

  // Controllers
  final TextEditingController areaController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  // Observables
  var images = <XFile>[].obs;
  final ImagePicker picker = ImagePicker();
  var selectedGovernorate = Rxn<String>();
  var selectedCity = Rxn<String>();
  var beds = '1'.obs;
  var rooms = '1'.obs;
  var floor = "Ground".obs;
  var floorLabel = "46".tr.obs;
  var isFurnished = 'no'.obs; 
  var furnitureType = 'old'.obs;
  var finishing = 'old'.obs;
  var hasBalcony = 'no'.obs; 
  var hasAC = 'no'.obs; 
  var hasParking = 'no'.obs;
  var hasGarden = 'no'.obs;
  var hasSolar = 'no'.obs;

  final Map<String, List<String>> locations = {
    "Damascus": ["Mazzeh", "Baramkeh", "Abu Rummaneh"],
    "Aleppo": ["Suleimaniyah", "Shahbaa", "Azamiyah"],
    "Homs": ["Hamidiya", "Khalidiya", "Zahouriya"],
    "Hama": ["Al-Sanneh", "Al-Baroudi", "Al-Hader"],
  };

  @override
  void onInit() {
    super.onInit();
    apiCall = ApiCall(whathappens());
  }

  void resetAllFields() {
    areaController.clear();
    priceController.clear();
    addressController.clear();
    descController.clear();
    images.clear();
    selectedGovernorate.value = null;
    selectedCity.value = null;
    beds.value = '1';
    rooms.value = '1';
    floor.value = "Ground";
    isFurnished.value = "no";
    hasBalcony.value = "no";
    hasAC.value = "no";
    hasParking.value = "no";
    hasGarden.value = "no";
    hasSolar.value = "no";
  }

  Future<void> submitData() async {
    if (formKey.currentState!.validate()) {
      try {
        isLoading.value = true;
        Map<String, dynamic> dataMap = {
          "price_per_day": priceController.text,
          "city": selectedGovernorate.value,
          "area": selectedCity.value,
          "floor": floor.value,
          "rooms": rooms.value,
          "is_furnished": isFurnished.value, 
          "furniture_condition": furnitureType.value,
          "address": addressController.text,
          "space_per_meters": areaController.text,
          "beds": beds.value,
          "flat_finishing": finishing.value,
          "balcony": hasBalcony.value, // yes | no
          "conditioning": hasAC.value, // yes | no
          "parking": hasParking.value, // yes | no
          "building_garden": hasGarden.value, // yes | no
          "solar_energy": hasSolar.value, // yes | no
          "your_flat_features": descController.text,
          "user_id": 1, // تأكدي أن هذا المستخدم موجود في قاعدة البيانات لديكِ
        };


        d.FormData formData = d.FormData.fromMap(dataMap);

        for (int i = 0; i < images.length; i++) {
          formData.files.add(MapEntry(
            "image${i + 1}",
            await d.MultipartFile.fromFile(images[i].path,
                filename: images[i].path.split('/').last),
          ));
        }

        // ignore: unused_local_variable
        final response = await apiCall.addapartmant(formData);
        _showSuccessDialog();
      } catch (e) {
        if (e is d.DioException) {
          // هذا هو الحل الجذري: طباعة رد السيرفر الفعلي
          print("--- SERVER ERROR DETAILS ---");
          print("Status Code: ${e.response?.statusCode}");
          print(
              "Response Data: ${e.response?.data}"); // هنا يظهر لكِ الحقل المفقود

          String serverMessage = "Unknown Server Error";
          if (e.response?.data is Map) {
            serverMessage = e.response?.data['message'] ??
                e.response?.data['error'] ??
                "Validation Error";
          }

          Get.snackbar(
              "Server Error (${e.response?.statusCode})", serverMessage,
              backgroundColor: Colors.red,
              colorText: Colors.white,
              duration: Duration(seconds: 5));
        } else {
          print("Unexpected Error: $e");
          Get.snackbar("Error", "Something went wrong localy",
              backgroundColor: Colors.red);
        }
      } finally {
        isLoading.value = false;
      }
    }
  }

  void _showSuccessDialog() {
    Get.defaultDialog(
      title: "",
      barrierDismissible: false,
      content: Column(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 60),
          const Text("Your order has been received",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const Text("The apartment request has been submitted successfully.",
              textAlign: TextAlign.center),
        ],
      ),
      confirm: ElevatedButton(
        onPressed: () {
          resetAllFields();
          Get.back();  
          Get.offAllNamed("/MainPage"); 
        },
        child: const Text("OK"),
      ),
    );
  }
}
