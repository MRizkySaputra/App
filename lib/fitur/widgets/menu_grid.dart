import 'package:app_abs/controllers/menu_controllers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_abs/fitur/details_menu_screen.dart';
import 'package:app_abs/fitur/widgets/menu_card.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MenuControllers>(
      builder: (menuController) {
        final menuList = menuController.filteredMenu;

        if (menuList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.restaurant_menu, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'Belum ada menu tersedia',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.75,
          ),
          itemCount: menuList.length,
          itemBuilder: (context, index) {
            final menu = menuList[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsMenuScreen(menu: menu),
                ),
              ),
              child: MenuCard(menu: menu),
            );
          },
        );
      },
    );
  }
}
