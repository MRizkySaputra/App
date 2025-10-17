import 'package:app_abs/view/details_menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:app_abs/fitur/widgets/menu_card.dart'; 
import 'package:app_abs/models/menu.dart';


class MenuGrid extends StatelessWidget {
  const MenuGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: menulist.length,
      itemBuilder: (context, index){
        final menu = menulist[index];
        return GestureDetector(
          onTap: ()=> Navigator.push(
            context,
            MaterialPageRoute(builder: (context)=> DetailsMenuScreen(
              menu: menu,
            ),),
          ),
          child: MenuCard(menu: menu),
        );
      },
    );
  }
}