import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_project/controller/login_page_controller.dart';
import 'package:flutter_application_project/controller/signup_controller.dart';
import 'package:flutter_application_project/view/screen/signup.dart';
import 'package:flutter_application_project/view/widgets/log_sign_shortcut/buttom.dart';
import 'package:flutter_application_project/view/widgets/log_sign_shortcut/field.dart';
import 'package:get/get.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // تعريف الكنترولر
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // تجنب تغطية الحقول عند ظهور لوحة المفاتيح
      resizeToAvoidBottomInset: true,
      body: Form(
        key: controller.formKey,
        child: Stack(
          children: [
            // الخلفية
            Positioned.fill(
              child: Image.asset(
                "assets/images/photo_2025-11-30_15-21-01.jpg",
                fit: BoxFit.cover,
              ),
            ),
            // الطبقة المظلمة فوق الخلفية
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.black.withOpacity(0.7),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            // محتوى تسجيل الدخول
            Center(
              child: SingleChildScrollView(
                // لضمان عدم حدوث Overflow عند ظهور الكيبورد
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      width: 320,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                        border:
                            Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "3".tr, // عنوان تسجيل الدخول
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 30),

                          // حقل رقم الهاتف
                          CustomField(
                            controller: controller.phone,
                            type: TextInputType.phone,
                            label: "5".tr,
                            hint: "6".tr,
                            icon: Icons.phone,
                            validator: (value) {
                              if (value == null || value.isEmpty)
                                return "required";
                              if (!RegExp(r'^[0-9]+$').hasMatch(value))
                                return "7".tr;
                              return null;
                            },
                          ),
                          const SizedBox(height: 15),

                          // حقل كلمة المرور
                          CustomField(
                            controller: controller.password,
                            type: TextInputType.text,
                            label: "8".tr,
                            hint: "9".tr,
                            icon: Icons.lock,
                            isPassword: true,
                            validator: (value) =>
                                (value == null || value.length < 6)
                                    ? "10".tr
                                    : null,
                          ),
                          const SizedBox(height: 30),

                          // زر تسجيل الدخول التفاعلي
                          Obx(
                            () => controller.isLoading.value
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : CustomButton(
                                    text: "3".tr,
                                    onPressed: () {
                                      controller.submit();
                                    },
                                  ),
                          ),

                          const SizedBox(height: 20),
                          Text(
                            "11".tr,
                            style: const TextStyle(color: Colors.white70),
                          ),

                          // زر الانتقال لإنشاء حساب
                          TextButton(
                            onPressed: () {
                              Get.to(() => const SignUpView(),
                                  binding: BindingsBuilder(() {
                                Get.put(SignUpController());
                              }));
                            },
                            child: Text(
                              "4".tr,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color.fromARGB(
                                    255, 180, 40, 30), // لون أوضح قليلاً
                              ),
                            ),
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
