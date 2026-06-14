import 'package:flutter/material.dart';
import 'package:flutter_application_project/core/localization/Localization_binding.dart';
import 'package:flutter_application_project/core/localization/localization_controller.dart';
import 'package:flutter_application_project/core/localization/translation.dart';
import 'package:flutter_application_project/core/middlware.dart';
import 'package:flutter_application_project/core/services.dart';
import 'package:flutter_application_project/view/screen/main_page.dart';
import 'package:flutter_application_project/view/screen/welcome.dart';
import 'package:get/get.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();
    await initialServices();
    runApp(MyApp());
}

initialServices() async {
  await Get.putAsync(() => Services().init());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    LocalizationController controller = Get.put(LocalizationController());
    return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        locale: controller.initialLang,
        initialBinding:
            LocalizationBinding(), // هنا يتم استدعاء ملف البايندنق الخاص بك
        translations: TranslationCore(),
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.light,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF3465AE),
            brightness: Brightness.light,
            primary: const Color(0xFF3465AE),
            onPrimary: Colors.white, // لون النص فوق اللون الأساسي
            surface: const Color(0xFFF8F9FA), // لون الواجهات والخلفيات
            onSurface: Colors.black87, // لون النصوص فوق الواجهات (سيحل مشكلة اختفاء النص)
          ),
          scaffoldBackgroundColor: const Color(0xFFF8F9FA),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.black87),
            bodyMedium: TextStyle(color: Colors.black54),
          ),
        ),

        // --------- الثيم الداكن (Perfect Dark) ---------
        darkTheme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF3465AE),
            brightness: Brightness.dark,
            primary: const Color(0xFF90CAF9),
            onPrimary: Colors.black,
            surface: const Color(0xFF121212), // الخلفية الداكنة
            onSurface:
                Colors.blueGrey, // سيحول كل النصوص للأبيض تلقائياً في الداكن
          ),
          scaffoldBackgroundColor: const Color(0xFF121212),
          cardColor: const Color(0xFF1E1E1E),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.blueGrey),
            bodyMedium: TextStyle(color: Colors.grey),
          ),
        ),
        themeMode: ThemeMode.system,
      //  initialRoute: "/",
        getPages: [
          GetPage(name: "/", page: () => Welcome(), middlewares: [Middlware()]),
          GetPage(name: "/MainPage", page: () => MainPage()),
        ],
        home: Welcome()
        );
  }
}
