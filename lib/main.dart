import 'package:app_abs/controllers/auth_controller.dart';
import 'package:app_abs/utils/app_themes.dart';
import 'package:app_abs/fitur/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:app_abs/controllers/theme_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  Get.put(ThemeController());
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeControllers = Get.find<ThemeController>();
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ayam Bakar Surabaya',
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeControllers.theme,
      defaultTransition: Transition.fade,
      home: SplashScreen(),
    );
  }
}