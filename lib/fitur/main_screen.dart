import 'package:app_abs/fitur/account_screen.dart';
import 'package:app_abs/fitur/home_screen.dart';
import 'package:app_abs/fitur/shopping_screen.dart';
import 'package:app_abs/fitur/widgets/custom_bottom_navbar.dart';
import 'package:app_abs/fitur/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:app_abs/controllers/navigation_controller.dart';
import 'package:app_abs/controllers/theme_controller.dart';
import 'package:get/get.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context){
    final NavigationController navigationController = Get.put(NavigationController());

    return GetBuilder<ThemeController>(
      builder: (ThemeController)=> Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: AnimatedSwitcher(
        duration: Duration(milliseconds: 200),
        child: Obx(
          () => IndexedStack(
            // key: ValueKey(navigationController.currentIndex.value),
            index: navigationController.currentIndex.value,
            children: [
              HomeScreen(),
              ShoppingScreen(),
              WishlistScreen(),
              AccountScreen(),
            ],
          )
          ),
        ),
        bottomNavigationBar: const CustomBottomNavbar(),
      )
    );
  }
}