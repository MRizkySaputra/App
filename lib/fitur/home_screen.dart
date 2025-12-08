import 'package:app_abs/controllers/auth_controller.dart';
import 'package:app_abs/controllers/menu_controllers.dart';
import 'package:app_abs/controllers/theme_controller.dart';
import 'package:app_abs/fitur/allmenu_screen.dart';
import 'package:app_abs/fitur/cart_screen.dart';
import 'package:app_abs/fitur/notifikasi/view/notification_screen.dart';
import 'package:app_abs/fitur/widgets/banner_sale.dart';
import 'package:app_abs/fitur/widgets/widget_category.dart';
import 'package:app_abs/fitur/widgets/custom_searchbar.dart';
import 'package:app_abs/fitur/widgets/menu_grid.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<MenuControllers>()) {
      Get.put(MenuControllers());
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/images/avatar.jpg'),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: GetX<AuthController>(
                      builder: (authController) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hallo ${authController.userName?.split(' ').first ?? 'User'}',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          const Text(
                            'Good Morning',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () => Get.to(() => NotificationScreen()),
                    icon: const Icon(Icons.notification_add_outlined),
                  ),

                  IconButton(
                    onPressed: () => Get.to(() => CartScreen()),
                    icon: const Icon(Icons.shopping_cart_outlined),
                  ),
                  GetBuilder<ThemeController>(
                    builder: (controller) => IconButton(
                      onPressed: () => controller.toggleTheme(),
                      icon: Icon(
                        controller.isDarkMode
                            ? Icons.light_mode
                            : Icons.dark_mode,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const CustomSearchbar(),
            const Category(),
            const BannerSale(),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Menu Populer',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => const AllMenuScreen()),
                    child: Text(
                      'Lihat Semua',
                      style: TextStyle(color: isDark? Colors.white : Theme.of(context).primaryColor),
                    ),
                  ),
                ],
              ),
            ),

            const Expanded(child: MenuGrid()),
          ],
        ),
      ),
    );
  }
}
