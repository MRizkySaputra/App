import 'package:app_abs/controllers/auth_controller.dart';
import 'package:app_abs/controllers/category_controller.dart';
import 'package:app_abs/controllers/menu_controllers.dart';
import 'package:app_abs/fitur/auth/signin_screen.dart';
import 'package:app_abs/fitur/onboarding_screen.dart';
import 'package:app_abs/utils/app_themes.dart';
import 'package:app_abs/fitur/splash_screen.dart';
import 'package:app_abs/utils/firestore_data_seeder.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:app_abs/controllers/theme_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';
import 'package:app_abs/fitur/main_screen.dart'; 

const String ONBOARDING_KEY = 'has_seen_onboarding'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GetStorage.init();
  
  Get.put(ThemeController());
  Get.put(AuthController());
  Get.put(CategoryController());
  Get.put(MenuControllers());

  await FirestoreDataSeeder.seedAllData(); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<void> _initializeApp() async {
    final authReady = FirebaseAuth.instance.authStateChanges().first;
    final delay = Future.delayed(const Duration(milliseconds: 1500)); 

    await Future.wait([
        authReady,
        delay,
    ]);
  }

  Widget _getInitialScreen(User? user) {
    final box = GetStorage();
    final hasSeenOnboarding = box.read(ONBOARDING_KEY) ?? false;

    if (!hasSeenOnboarding) {
      return const OnboardingScreen(); 
    }
    if (user != null) {
      return const MainScreen();
    } else {
      return SignInScreen();
    }
  }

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
      
      home: FutureBuilder(
        future: _initializeApp(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return SplashScreen();
          }
          return StreamBuilder<User?>(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, authSnapshot) {
              if (authSnapshot.connectionState == ConnectionState.waiting) {
                  return SplashScreen(); 
              }
              return _getInitialScreen(authSnapshot.data);
            },
          );
        },
      ),
    );
  }
}