import 'package:flutter/material.dart';
import 'package:app_abs/controllers/navigation_controller.dart';
import 'package:get/get.dart';

class CustomBottomNavbar extends StatelessWidget{
  const CustomBottomNavbar({super.key});

  @override
  Widget build(BuildContext context){
    final NavigationController navigationController = Get.find<NavigationController>();
    return Obx(
      () => BottomNavigationBar(
        currentIndex: navigationController.currentIndex.value,
        onTap: (index) => navigationController.changeIndex(index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Beranda', 
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Belanja', 
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outlined),
            label: 'Menu Favorit', 
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            label: 'Profile', 
          ),
        ],
      )
    );
  }
}