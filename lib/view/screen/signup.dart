import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_project/view/widgets/log_sign_shortcut/ImageFieldShortcut.dart';
import 'package:flutter_application_project/view/widgets/log_sign_shortcut/buttom.dart';
import 'package:flutter_application_project/view/widgets/log_sign_shortcut/field.dart';
import 'package:get/get.dart';
import '../../controller/signup_controller.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});
  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  late SignUpController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(SignUpController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Form(
        key: controller.formKey,
        child: Stack(
          children: [
            Positioned.fill(
                child: Image.asset(
                    "assets/images/photo_2025-11-30_15-21-01.jpg",
                    fit: BoxFit.cover)),
            Positioned.fill(
                child: Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
              Colors.black.withOpacity(0.6),
              Colors.black.withOpacity(0.7)
            ], begin: Alignment.topCenter, end: Alignment.bottomCenter)))),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom),
                    child: Container(
                      width: 320,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(30),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.3))),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("4".tr,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 20),
                          CustomField(
                              controller: controller.firstName,
                              type: TextInputType.name,
                              label: "12".tr,
                              hint: "12".tr,
                              icon: Icons.person,
                              validator: (value) =>
                                  value!.isEmpty ? "required" : null),
                          const SizedBox(height: 15),
                          CustomField(
                              controller: controller.lastName,
                              type: TextInputType.name,
                              label: "13".tr,
                              hint: "13".tr,
                              icon: Icons.person,
                              validator: (value) =>
                                  value!.isEmpty ? "required" : null),
                          const SizedBox(height: 15),
                          ImageField(
                              controller: controller.image1Controller,
                              label: "14".tr,
                              hint: "14".tr,
                              onTap: () => controller.pickImage(1)),
                          const SizedBox(height: 15),
                          ImageField(
                              controller: controller.image2Controller,
                              label: "15".tr,
                              hint: "15".tr,
                              onTap: () => controller.pickImage(2)),
                          const SizedBox(height: 15),
                          CustomField(
                              controller: controller.phone,
                              type: TextInputType.phone,
                              label: "5".tr,
                              hint: "5".tr,
                              icon: Icons.phone,
                              validator: (value) =>
                                  value!.isEmpty ? "required" : null),
                          const SizedBox(height: 15),
                          CustomField(
                              controller: controller.birthday,
                              type: TextInputType.datetime,
                              label: "16".tr,
                              hint: "101".tr,
                              icon: Icons.date_range,
                              validator: (value) =>
                                  value!.isEmpty ? "required" : null),
                          const SizedBox(height: 15),
                          CustomField(
                              controller: controller.password,
                              type: TextInputType.text,
                              label: "8".tr,
                              hint: "8".tr,
                              icon: Icons.lock,
                              isPassword: true,
                              validator: (value) =>
                                  value!.length < 6 ? "10".tr : null),
                          const SizedBox(height: 20),

                          // استخدام GetBuilder لضمان تحديث الزر فقط عند الضغط
                          GetBuilder<SignUpController>(
                            builder: (cont) {
                              return cont.isLoading
                                  ? const CircularProgressIndicator(
                                      color: Colors.white)
                                  : CustomButton(
                                      text: "4".tr,
                                      onPressed: () {
                                        cont.submitSignUp(); // استدعاء دالة الإرسال
                                      },
                                    );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
