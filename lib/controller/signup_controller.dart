import 'dart:io';
import 'package:dio/dio.dart' as dio_package;
import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/date_source/api_call.dart';
import 'package:flutter_application_project/view/screen/login_page.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SignUpController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController birthday = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController image1Controller = TextEditingController();
  final TextEditingController image2Controller = TextEditingController();

  File? selectedImage1;
  File? selectedImage2;
  bool isLoading = false;

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(int imageNumber) async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;
    if (imageNumber == 1) {
      selectedImage1 = File(image.path);
      image1Controller.text = image.name;
    } else {
      selectedImage2 = File(image.path);
      image2Controller.text = image.name;
    }
    update(); 
  }

  Future<void> submitSignUp() async {
    if (!formKey.currentState!.validate()) return;

    if (selectedImage1 == null || selectedImage2 == null) {
      Get.snackbar("تنبيه", "يرجى اختيار صور الهوية والصورة الشخصية",
          // ignore: deprecated_member_use
          backgroundColor: Colors.orange.withOpacity(0.5),
          colorText: Colors.white);
      return;
    }

    try {
      isLoading = true;
      update(); 
      dio_package.FormData formData = dio_package.FormData.fromMap({
        "first_name": firstName.text,
        "last_name": lastName.text,
        "phone_number": phone.text,
        "date_of_birth": birthday.text,
        "password": password.text,
        "password_confirmation": password.text,
        "id_image": await dio_package.MultipartFile.fromFile(
          selectedImage1!.path,
          filename: image1Controller.text,
        ),
        "personal_image": await dio_package.MultipartFile.fromFile(
          selectedImage2!.path,
          filename: image2Controller.text,
        ),
      });

      final api = ApiCall(whathappens());
      await api.createNewUser(formData);

      Get.offAll(() => const WaitingApprovalPage());
    } catch (e) {
      print("Error during sign up: $e");
      Get.snackbar("فشل التسجيل", "تأكد من البيانات أو حاول مجدداً",
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading = false;
      update(); 
    }
  }

  @override
  void onClose() {
    firstName.dispose();
    lastName.dispose();
    phone.dispose();
    birthday.dispose();
    password.dispose();
    image1Controller.dispose();
    image2Controller.dispose();
    super.onClose();
  }
}

class WaitingApprovalPage extends StatelessWidget {
  const WaitingApprovalPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.timer_outlined, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text("حسابك قيد المراجعة",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: Text(
                  "سيتم تفعيل حسابك من قبل المسؤول قريباً، يرجى المحاولة لاحقاً.",
                  textAlign: TextAlign.center),
            ),
            ElevatedButton(
                onPressed: () => Get.to(LoginView()),
                child: const Text("العودة"))
          ],
        ),
      ),
    );
  }
}
